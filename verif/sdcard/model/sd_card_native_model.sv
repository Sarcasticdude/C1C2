// =============================================================================
// sd_card_native_model -- SD card (native 1/4-bit bus, high capacity) for simulation.
// =============================================================================
// Command and data protocol: LiteSDCard's emulator Verilog (sd_phy.v + sd_link.v, Project
// Vault ORP; sd_link.v carries the Concordia test patches from gen_emu.py). This file
// replaces the emulator's fixed 512-byte buffer with a disk:
//   +sd_disk=<file>   serve this image (one hex byte per line, stage1/mkdisk.py format).
//                     A named file that does not load is a fatal error.
//   (no plusarg)      every block holds the 32-bit words 0..127, most significant byte first.
// Test features (all off by default):
//   +sd_acmd41_busy=N    the card answers N ACMD41s busy before powering up (sd_link.v patch)
//   +sd_crc_flip_lba=N   flip one DAT0 bit the first time block N is sent (once): the host
//                        must see a CRC error. (By LBA, not by count: a CMD18 card keeps
//                        streaming until CMD12, so block counts are not deterministic.)
//   +sd_powerup_us=T     the card ignores everything for the first T microseconds
// Checks:
//   * +sd_id_clock_check: the SD clock must be <= 400 kHz until the card leaves identification
//     (CMD3 done); a faster clock is a fatal error (SD spec 4.2; real cards may not answer).
//     Opt-in: simulations that must finish quickly identify the card at a faster clock.
//   * a read past the end of the disk is a fatal error.
// Pins (as seen at the card; the testbench resolves the shared lines with pull-ups):
//   cmd_i / dat_i  line values,  cmd_o, cmd_t / dat_o, dat_t  card drive (t = 1: not driving)
// =============================================================================
`timescale 1ns/1ps
module sd_card_native_model #(
    parameter int unsigned DISK_BLOCKS = 256
) (
    input  logic       sys_clk,      // model logic clock (must be well above sd_clk)
    input  logic       sys_rst,
    input  logic       sd_clk,
    input  logic       cmd_i,
    output logic       cmd_o,
    output logic       cmd_t,
    input  logic [3:0] dat_i,
    output logic [3:0] dat_o,
    output logic [3:0] dat_t
);
    // ---- disk ----
    localparam int unsigned NBYTES = DISK_BLOCKS * 512;
    logic [7:0] disk [NBYTES];
    string      fname;
    int         crc_flip_lba = -1, powerup_us = 0;
    bit         id_clock_check = 0;
    initial begin
        if ($value$plusargs("sd_disk=%s", fname)) begin
            for (int k = 0; k < NBYTES; k++) disk[k] = 8'hxx;
            $readmemh(fname, disk);
            // $readmemh only warns on a missing file: insist the GPT signature at LBA 1 loaded
            if (disk[512] !== 8'h45 || disk[513] !== 8'h46)
                $fatal(1, "[SD_NATIVE] disk image %s did not load (no GPT at LBA 1)", fname);
            for (int k = 0; k < NBYTES; k++) if (disk[k] === 8'hxx) disk[k] = 8'h00;
            $display("[SD_NATIVE] serving %s (%0d blocks)", fname, DISK_BLOCKS);
        end else begin
            for (int k = 0; k < NBYTES; k++) disk[k] = ((k % 4) == 3) ? 8'((k % 512) / 4) : 8'h00;
            $display("[SD_NATIVE] serving the word pattern 0..127 in every block");
        end
        void'($value$plusargs("sd_crc_flip_lba=%d", crc_flip_lba));
        void'($value$plusargs("sd_powerup_us=%d", powerup_us));
        id_clock_check = $test$plusargs("sd_id_clock_check");
    end

    // ---- late power-up: hold the card in reset, lines released ----
    logic powered = 1'b0;
    initial begin
        if (powerup_us > 0) begin
            $display("[SD_NATIVE] card powers up at %0d us", powerup_us);
            #(powerup_us * 1us);
        end
        powered = 1'b1;
    end
    wire card_rst = sys_rst || !powered;

    // ---- emulator ----
    logic [3:0]   card_state;
    logic [47:0]  cmd_in;
    logic         cmd_in_crc_good, cmd_in_act, data_in_act, data_in_busy, data_in_another;
    logic         data_in_stop, data_in_done, data_in_crc_good;
    logic [135:0] resp_out;
    logic [3:0]   resp_type;
    logic         resp_busy, resp_act, resp_done, mode_4bit, mode_spi, mode_crc_disable, spi_sel;
    logic [511:0] data_out_reg;
    logic         data_out_src;
    logic [9:0]   data_out_len;
    logic         data_out_busy, data_out_act, data_out_stop, data_out_done;
    logic [6:0]   rd_adr, wr_adr;
    logic         wr_en;
    logic [31:0]  wr_data;
    logic         block_read_act, block_read_stop, block_write_act;
    logic [31:0]  block_read_addr, block_read_byteaddr, block_read_num;
    logic [31:0]  block_write_addr, block_write_byteaddr, block_write_num, block_preerase_num;
    logic [31:0]  block_erase_start, block_erase_end;
    logic         phy_cmd_o, phy_cmd_t;
    logic [3:0]   phy_dat_o, phy_dat_t;

    // read port: address registered on sd_clk (as the emulator's Migen memory port)
    logic [6:0]  rd_adr_q;
    logic [31:0] blk_base;                     // block being sent
    always_ff @(posedge sd_clk) rd_adr_q <= rd_adr;
    always_ff @(posedge sys_clk) if (block_read_act) begin
        if (block_read_addr >= DISK_BLOCKS)
            $fatal(1, "[SD_NATIVE] read of block %0d, disk has %0d", block_read_addr, DISK_BLOCKS);
        blk_base <= block_read_addr;
    end
    wire [31:0] widx = blk_base * 128 + rd_adr_q;
    wire [31:0] rd_q = {disk[widx*4], disk[widx*4+1], disk[widx*4+2], disk[widx*4+3]};

    sd_phy u_phy (
        .clk_50 (sys_clk), .reset_n (!card_rst),
        .sd_clk (sd_clk), .sd_cmd_i (cmd_i), .sd_cmd_o (phy_cmd_o), .sd_cmd_t (phy_cmd_t),
        .sd_dat_i (dat_i), .sd_dat_o (phy_dat_o), .sd_dat_t (phy_dat_t),
        .card_state (card_state),
        .cmd_in (cmd_in), .cmd_in_crc_good (cmd_in_crc_good), .cmd_in_act (cmd_in_act),
        .data_in_act (data_in_act), .data_in_busy (data_in_busy), .data_in_another (data_in_another),
        .data_in_stop (data_in_stop), .data_in_done (data_in_done), .data_in_crc_good (data_in_crc_good),
        .resp_out (resp_out), .resp_type (resp_type), .resp_busy (resp_busy), .resp_act (resp_act),
        .resp_done (resp_done), .mode_4bit (mode_4bit), .mode_spi (mode_spi),
        .mode_crc_disable (mode_crc_disable), .spi_sel (spi_sel),
        .data_out_reg (data_out_reg), .data_out_src (data_out_src), .data_out_len (data_out_len),
        .data_out_busy (data_out_busy), .data_out_act (data_out_act), .data_out_stop (data_out_stop),
        .data_out_done (data_out_done),
        .bram_rd_sd_clk (), .bram_rd_sd_addr (rd_adr), .bram_rd_sd_wren (), .bram_rd_sd_data (),
        .bram_rd_sd_q (rd_q),
        .bram_wr_sd_clk (), .bram_wr_sd_addr (wr_adr), .bram_wr_sd_wren (wr_en),
        .bram_wr_sd_data (wr_data), .bram_wr_sd_q (32'd0),
        .idc (), .odc (), .istate (), .ostate (), .spi_cnt ()
    );

    sd_link u_link (
        .clk_50 (sys_clk), .reset_n (!card_rst),
        .link_card_state (card_state),
        .phy_cmd_in (cmd_in), .phy_cmd_in_crc_good (cmd_in_crc_good), .phy_cmd_in_act (cmd_in_act),
        .phy_spi_sel (spi_sel),
        .phy_data_in_act (data_in_act), .phy_data_in_busy (data_in_busy), .phy_data_in_stop (data_in_stop),
        .phy_data_in_another (data_in_another), .phy_data_in_done (data_in_done),
        .phy_data_in_crc_good (data_in_crc_good),
        .phy_resp_out (resp_out), .phy_resp_type (resp_type), .phy_resp_busy (resp_busy),
        .phy_resp_act (resp_act), .phy_resp_done (resp_done),
        .phy_mode_4bit (mode_4bit), .phy_mode_spi (mode_spi), .phy_mode_crc_disable (mode_crc_disable),
        .phy_data_out_reg (data_out_reg), .phy_data_out_src (data_out_src), .phy_data_out_len (data_out_len),
        .phy_data_out_busy (data_out_busy), .phy_data_out_act (data_out_act),
        .phy_data_out_stop (data_out_stop), .phy_data_out_done (data_out_done),
        .block_read_act (block_read_act), .block_read_go (block_read_act),
        .block_read_addr (block_read_addr), .block_read_byteaddr (block_read_byteaddr),
        .block_read_num (block_read_num), .block_read_stop (block_read_stop),
        .block_write_act (block_write_act), .block_write_done (block_write_act),
        .block_write_addr (block_write_addr), .block_write_byteaddr (block_write_byteaddr),
        .block_write_num (block_write_num), .block_preerase_num (block_preerase_num),
        .block_erase_start (block_erase_start), .block_erase_end (block_erase_end),
        .opt_enable_hs (1'b1),
        .cmd_in_last (), .info_card_desel (), .err_unhandled_cmd (), .err_cmd_crc (), .cmd_in_cmd (),
        .host_hc_support (), .card_status (), .state (), .dc (), .ddc ()
    );

    // ---- CRC fault injection: one DAT0 bit flip, ~100 clocks into block crc_flip_lba ----
    int  blocks_sent = 0;                      // written on sys_clk only
    int  seen_blk = 0, flip_cnt = 0;           // written on negedge sd_clk only
    bit  act_q = 0, flip_done = 0;
    logic flip = 1'b0;
    logic [31:0] next_blk = 32'hFFFFFFFF;
    always_ff @(posedge sys_clk) begin
        act_q <= block_read_act;
        if (block_read_act && !act_q) begin
            blocks_sent <= blocks_sent + 1;
            // one line per read command (a block that does not follow the previous one)
            if (block_read_addr != next_blk)
                $display("[SD_NATIVE] read starts at block %0d (t=%0t)", block_read_addr, $time);
            next_blk <= block_read_addr + 1;
        end
    end
    always_ff @(negedge sd_clk) begin
        flip <= 1'b0;
        if (blocks_sent != seen_blk) begin seen_blk <= blocks_sent; flip_cnt <= 0; end
        else if (crc_flip_lba >= 0 && blk_base == crc_flip_lba && !flip_done && !phy_dat_t[0]) begin
            flip_cnt <= flip_cnt + 1;
            if (flip_cnt == 100) begin
                flip <= 1'b1; flip_done <= 1'b1;
                $display("[SD_NATIVE] injected a DAT0 bit flip in block %0d (t=%0t)", blk_base, $time);
            end
        end
    end

    assign cmd_o = phy_cmd_o;
    assign cmd_t = card_rst ? 1'b1 : phy_cmd_t;
    assign dat_o = phy_dat_o ^ {3'b000, flip};
    assign dat_t = card_rst ? 4'hF : phy_dat_t;

    // ---- identification clock check: <= 400 kHz until the card has left IDENT ----
    realtime last_edge = 0;
    always @(posedge sd_clk) begin
        if (id_clock_check && !card_rst && last_edge > 0 && card_state <= 4'd2 /* IDLE, READY, IDENT */
            && ($realtime - last_edge) < 2500.0)
            $fatal(1, "[SD_NATIVE] SD clock %0.0f kHz during identification (max 400 kHz)",
                   1.0e6 / ($realtime - last_edge));
        last_edge = $realtime;
    end
endmodule
