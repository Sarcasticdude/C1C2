// =============================================================================
// sd_card_spi_model.sv -- SIM ONLY. A crude SD card in SPI mode, enough to boot
// stage 0 AND stage 1 end to end without touching hardware.
//
// Serves a real disk image (stage1/mkdisk.py -> sim_disk.hex): GPT header at
// LBA 1, entries at LBA 2, stage1.bin at LBA 64, artifacts in partition 1. The
// image is small and the partition is at LBA 200 rather than 2048 -- a real 41 MB
// layout is hopeless to simulate (32 KB already costs ~500 s of wall time), so
// sizes shrink while the STRUCTURE stays real. Stage 1 reads the partition start
// from GPT, so it is indifferent to the move.
//
// CRC16 IS REAL (CRC-16/XMODEM, poly 0x1021, init 0) -- stage 1 checks it, so a
// fake value would make every block fail. Verified against the standard vector:
// "123456789" -> 0x31C3.
//
// ATTACH POINT: real ports only, no hierarchical forcing. io_mux.sv maps SPI2
// onto GPIO and i_gpio/o_gpio ARE soc_top ports:
//     o_gpio[0] = mosi   o_gpio[2] = sclk   o_gpio[3] = cs_n   i_gpio[1] = miso
// io_sel_reg resets to 15'h7fff, so the mux already selects SPI2 at t=0.
//
// SPI MODE 0, matching simple_spi.sv: master changes MOSI on the falling edge and
// samples MISO after the rising edge, so this slave samples MOSI on the RISING
// edge and updates MISO on the FALLING edge.
//
// NOT a compliance model: no CRC *checking*, no real capacity, no busy timing,
// no CMD9/CSD, no writes, no card detect.
// =============================================================================
`timescale 1ns/1ps

module sd_card_spi_model #(
    parameter              DISK_IMAGE  = "sim_disk.hex",
    parameter int unsigned DISK_BLOCKS = 256,
    // ACMD41 answers busy this many times before ready, so stage 0's retry loop
    // is actually taken rather than passing first time.
    parameter int unsigned ACMD41_BUSY = 3,
    // 1 = SDHC (CMD18 arg is a block number). 0 = SDSC (byte address), which
    // exercises stage 0's CMD58/CCS shift path.
    parameter bit          HIGH_CAP    = 1
)(
    input  wire sck,
    input  wire cs_n,
    input  wire mosi,
    output wire miso
);

    localparam int unsigned DISK_BYTES = DISK_BLOCKS * 512;

    logic [7:0] disk [0:DISK_BYTES-1];

    initial begin
        for (int i = 0; i < DISK_BYTES; i++) disk[i] = 8'h00;
        $readmemh(DISK_IMAGE, disk);
        // VALIDATE the load. $readmemh only WARNS when the file is missing, and
        // the array is pre-zeroed, so a dangling path produced a silent all-zero
        // card: stage 0 copied 32 KB of zeros, jumped, and died on an illegal
        // instruction that looked exactly like a cache-coherence bug. Cost an
        // hour. The GPT signature at LBA 1 is a cheap, specific check.
        if (!(disk[512] == 8'h45 && disk[513] == 8'h46 &&
              disk[514] == 8'h49 && disk[515] == 8'h20)) begin
            $display("[SD_MODEL] *** FATAL: %s did not load (no \"EFI PART\" at LBA 1).", DISK_IMAGE);
            $display("[SD_MODEL] ***        Regenerate it:  cd stage1 && make SIM=1 simdisk");
            $fatal(1, "SD model has no disk image");
        end
        $display("[SD_MODEL] loaded %s (%0d blocks), GPT signature OK", DISK_IMAGE, DISK_BLOCKS);
    end

    // ---- bit/byte assembly ----------------------------------------------------
    logic [7:0] rx_sh, tx_sh;
    logic [3:0] rx_cnt;
    logic       miso_q;

    assign miso = cs_n ? 1'b1 : miso_q;      // released high (board has a pull-up)

    // ---- command frame --------------------------------------------------------
    logic [7:0] cmd_buf [0:5];
    logic [3:0] cmd_idx;
    logic       in_frame;

    // ---- response queue -------------------------------------------------------
    logic [7:0] rsp_q [0:15];
    logic [4:0] rsp_head, rsp_tail;
    wire        rsp_empty = (rsp_head == rsp_tail);

    // ---- CMD18 stream state ---------------------------------------------------
    logic        streaming;
    logic [1:0]  st_phase;      // 0 gap, 1 token, 2 data, 3 crc
    logic [9:0]  st_byte;
    logic [31:0] st_lba;
    logic [1:0]  st_gap;
    logic [15:0] st_crc;

    logic [7:0]  acmd41_left;

    // CRC-16/XMODEM byte update. Same algorithm as stage1.c's crc16_up.
    function automatic logic [15:0] crc16_up(input logic [15:0] c, input logic [7:0] d);
        logic [15:0] t;
        t = {c[7:0], c[15:8]};
        t = t ^ {8'h00, d};
        t = t ^ {12'h000, t[7:4]};
        t = t ^ {t[3:0], 12'h000};
        t = t ^ {3'b000, t[7:0], 5'b00000};
        return t;
    endfunction

    task automatic push(input logic [7:0] b);
        rsp_q[rsp_tail[3:0]] = b;
        rsp_tail = rsp_tail + 1'b1;
    endtask

    // cmd_idx/in_frame use BLOCKING assignment here to match the tasks below;
    // rx_cnt stays non-blocking to match the sck sampler. Mixing the styles in one
    // block is legal; mixing them on ONE VARIABLE is not (Verilator BLKANDNBLK).
    always @(posedge cs_n) begin
        rx_cnt   <= '0;
        cmd_idx  = '0;
        in_frame = 1'b0;
    end

    initial begin
        rx_sh = '0; rx_cnt = '0; tx_sh = 8'hFF; miso_q = 1'b1;
        cmd_idx = '0; in_frame = 1'b0;
        rsp_head = '0; rsp_tail = '0;
        streaming = 1'b0; st_phase = '0; st_byte = '0; st_lba = '0;
        st_gap = '0; st_crc = '0;
        acmd41_left = ACMD41_BUSY[7:0];
    end

    // ---- sample MOSI on the rising edge ---------------------------------------
    always @(posedge sck) begin
        if (!cs_n) begin
            rx_sh  <= {rx_sh[6:0], mosi};
            rx_cnt <= rx_cnt + 1'b1;
            if (rx_cnt == 4'd7) begin
                automatic logic [7:0] b = {rx_sh[6:0], mosi};
                rx_cnt <= '0;
                handle_byte(b);
            end
        end
    end

    // ---- update MISO on the falling edge --------------------------------------
    always @(negedge sck) begin
        if (!cs_n) begin
            if (rx_cnt == 4'd0) begin
                if (!rsp_empty) begin
                    tx_sh    <= {rsp_q[rsp_head[3:0]][6:0], 1'b1};
                    miso_q   <= rsp_q[rsp_head[3:0]][7];
                    rsp_head <= rsp_head + 1'b1;
                end else if (streaming) begin
                    logic [7:0] sb;
                    sb = stream_byte();
                    tx_sh  <= {sb[6:0], 1'b1};
                    miso_q <= sb[7];
                end else begin
                    tx_sh  <= 8'hFF;
                    miso_q <= 1'b1;
                end
            end else begin
                miso_q <= tx_sh[7];
                tx_sh  <= {tx_sh[6:0], 1'b1};
            end
        end
    end

    // ---- next byte of a CMD18 stream: gap, 0xFE, 512 data, 2 CRC --------------
    function automatic logic [7:0] stream_byte();
        logic [7:0]  d;
        logic [31:0] idx;
        case (st_phase)
            2'd0: begin
                if (st_gap == 2'd1) begin st_phase = 2'd1; st_gap = '0; end
                else st_gap = st_gap + 1'b1;
                return 8'hFF;
            end
            2'd1: begin
                st_phase = 2'd2; st_byte = '0; st_crc = 16'h0000;
                return 8'hFE;
            end
            2'd2: begin
                idx = st_lba * 512 + {22'b0, st_byte};
                d   = (idx < DISK_BYTES) ? disk[idx] : 8'hEE;   // past the image
                st_crc = crc16_up(st_crc, d);
                if (st_byte == 10'd511) begin st_phase = 2'd3; st_byte = '0; end
                else st_byte = st_byte + 1'b1;
                return d;
            end
            default: begin
                if (st_byte == 10'd0) begin
                    st_byte = 10'd1;
                    return st_crc[15:8];
                end else begin
                    st_phase = 2'd0; st_byte = '0; st_lba = st_lba + 1'b1;
                    return st_crc[7:0];
                end
            end
        endcase
    endfunction

    // ---- command decode -------------------------------------------------------
    task automatic handle_byte(input logic [7:0] b);
        if (!in_frame) begin
            if (b[7:6] == 2'b01) begin               // start 0 + transmission 1
                in_frame   = 1'b1;
                cmd_buf[0] = b;
                cmd_idx    = 4'd1;
            end
        end else begin
            cmd_buf[cmd_idx[2:0]] = b;
            cmd_idx = cmd_idx + 1'b1;
            if (cmd_idx == 4'd6) begin
                in_frame = 1'b0;
                cmd_idx  = '0;
                respond(cmd_buf[0][5:0],
                        {cmd_buf[1], cmd_buf[2], cmd_buf[3], cmd_buf[4]});
            end
        end
    endtask

    task automatic respond(input logic [5:0] idx, input logic [31:0] arg);
        case (idx)
            6'd0:  push(8'h01);                                        // GO_IDLE
            6'd8:  begin push(8'h01);                                  // SEND_IF_COND R7
                         push(8'h00); push(8'h00); push(8'h01); push(8'hAA); end
            6'd55: push(8'h01);                                        // APP_CMD
            6'd41: begin                                               // ACMD41
                if (acmd41_left != 0) begin push(8'h01); acmd41_left = acmd41_left - 1'b1; end
                else push(8'h00);
            end
            6'd58: begin push(8'h00);                                  // READ_OCR
                         push(HIGH_CAP ? 8'hC0 : 8'h00);               // bit30 = CCS
                         push(8'hFF); push(8'h80); push(8'h00); end
            6'd18: begin                                               // READ_MULTIPLE
                push(8'h00);
                st_lba    = HIGH_CAP ? arg : (arg >> 9);               // byte addr on SDSC
                streaming = 1'b1;
                st_phase  = 2'd0; st_byte = '0; st_gap = '0;
                $display("[SD_MODEL] t=%0t CMD18 lba=%0d (arg=0x%08h, %s)",
                         $time, st_lba, arg, HIGH_CAP ? "SDHC/block" : "SDSC/byte");
            end
            6'd12: begin streaming = 1'b0; push(8'h00); push(8'h00);    // STOP
                         $display("[SD_MODEL] t=%0t CMD12, next lba would be %0d",
                                  $time, st_lba); end
            default: push(8'h04);                                      // illegal
        endcase
    endtask

endmodule
