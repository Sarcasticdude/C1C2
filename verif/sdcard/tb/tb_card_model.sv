// tb_card_model -- proves verif/sdcard/model/sd_card_native_model.sv before the boot loaders
// rely on it. sdcard_wrap + the disk-image card model, driven over AXI like a CPU.
// +sd_disk=<image> must be given (stage1/mkdisk.py output). Cases (selected by +case=<name>):
//   read    : bring-up at 390 kHz, 4-bit, read LBA 0, 1 and 64; every byte against the image
//   busy    : as read, with +sd_acmd41_busy=5: the ACMD41 loop must run 6 times
//   inquiry : ACMD41 with an empty voltage window must NOT power the card up
//   crc     : with +sd_crc_flip_lba=1: the read of LBA 1 reports a CRC error, a re-read is clean
//   powerup : as read, with +sd_powerup_us=3000: CMD8 times out until the card is powered
//   fastid  : bring-up at 25 MHz: the model must stop the simulation (expected $fatal)
// Ends with "TBM PASS" or "TBM FAIL".
`timescale 1ns/1ps
module tb_card_model;
    logic clk = 0, rst_n = 0;
    always #5 clk = ~clk;                          // 100 MHz

    localparam logic [31:0] B = 32'h20003000;
    localparam int RX_DATA = 'hC00, RX_LEVEL = 'hC08, RX_FLUSH = 'hC28;
    localparam int DIV = 'h804, INIT = 'h808, CMDTO = 'h80C, SETTINGS = 'h818, ARG = 'h81C, CMD = 'h820,
                   SEND = 'h824, RESP_LO = 'h834, CMDEVT = 'h838, DATAEVT = 'h83C, BLKLEN = 'h840,
                   BLKCNT = 'h844;
    localparam int R_NONE = 0, R_SHORT = 1, R_LONG = 2, R_BUSY = 3, CRC = 4, RD = (1 << 5);

    logic        awvalid=0, awready, wvalid=0, wready, bvalid, bready=0, arvalid=0, arready, rvalid, rready=0, rlast;
    logic [31:0] awaddr=0, araddr=0;
    logic [5:0]  bid, rid;
    logic [63:0] wdata=0, rdata;
    logic [7:0]  wstrb=0;
    logic [1:0]  bresp, rresp;
    logic sd_clk, cmd_o, cmd_oe, dat_oe, irq;
    logic [3:0] dat_o;
    logic card_cmd_o, card_cmd_t;
    logic [3:0] card_dat_o, card_dat_t;
    wire  cmd_line = card_cmd_t ? (cmd_oe ? cmd_o : 1'b1) : card_cmd_o;
    wire [3:0] dat_line;
    for (genvar i = 0; i < 4; i++)
        assign dat_line[i] = card_dat_t[i] ? (dat_oe ? dat_o[i] : 1'b1) : card_dat_o[i];

    sdcard_wrap dut (
        .clk, .rst_n,
        .s_awvalid(awvalid), .s_awready(awready), .s_awaddr(awaddr), .s_awid(6'd0), .s_awlen(8'd0),
        .s_wvalid(wvalid), .s_wready(wready), .s_wdata(wdata), .s_wstrb(wstrb), .s_wlast(1'b1),
        .s_bvalid(bvalid), .s_bready(bready), .s_bresp(bresp), .s_bid(bid),
        .s_arvalid(arvalid), .s_arready(arready), .s_araddr(araddr), .s_arid(6'd0), .s_arlen(8'd0),
        .s_rvalid(rvalid), .s_rready(rready), .s_rdata(rdata), .s_rid(rid), .s_rlast(rlast), .s_rresp(rresp),
        .sd_clk, .sd_cmd_i(cmd_line), .sd_cmd_o(cmd_o), .sd_cmd_oe(cmd_oe),
        .sd_dat_i(dat_line), .sd_dat_o(dat_o), .sd_dat_oe(dat_oe), .sd_cd(1'b0), .irq
    );
    sd_card_native_model #(.DISK_BLOCKS(256)) card (
        .sys_clk(clk), .sys_rst(~rst_n), .sd_clk,
        .cmd_i(cmd_line), .cmd_o(card_cmd_o), .cmd_t(card_cmd_t),
        .dat_i(dat_line), .dat_o(card_dat_o), .dat_t(card_dat_t)
    );

    int errors = 0;
    task automatic check(input string what, input logic [63:0] got, input logic [63:0] exp);
        if (got !== exp) begin errors++; $display("ERROR %s: got %h exp %h", what, got, exp); end
    endtask
    task automatic wr(input int off, input logic [31:0] v);
        @(negedge clk);
        awaddr = B + off; awvalid = 1; wdata = {v, v}; wstrb = off[2] ? 8'hF0 : 8'h0F; wvalid = 1;
        forever begin #1; if (awready) break; @(negedge clk); end
        @(negedge clk); awvalid = 0;
        forever begin #1; if (wready) break; @(negedge clk); end
        @(negedge clk); wvalid = 0; bready = 1;
        forever begin #1; if (bvalid) break; @(negedge clk); end
        @(negedge clk); bready = 0;
    endtask
    task automatic rd64(input int off, output logic [63:0] d);
        @(negedge clk);
        araddr = B + off; arvalid = 1;
        forever begin #1; if (arready) break; @(negedge clk); end
        @(negedge clk); arvalid = 0; rready = 1;
        forever begin #1; if (rvalid) break; @(negedge clk); end
        d = rdata;
        @(negedge clk); rready = 0;
    endtask
    task automatic rd(input int off, output logic [31:0] v);
        logic [63:0] d; rd64(off, d); v = off[2] ? d[63:32] : d[31:0];
    endtask
    task automatic send(input logic [31:0] arg, input int c, input int rsp, output logic [31:0] e);
        wr(ARG, arg); wr(CMD, (c << 8) | rsp); wr(SEND, 1);
        do rd(CMDEVT, e); while (!e[0]);
    endtask

    logic [7:0] img [256*512];
    string fname, tcase;
    logic [31:0] e, v, rca;
    int acmd41_calls;

    task automatic bringup(input int init_div);
        wr(SETTINGS, 0); wr(DIV, init_div); wr(CMDTO, 100000);       // 1 ms command timeout
        wr(INIT, 1); repeat (40000) @(posedge clk);
        send(0, 0, R_NONE, e);
        forever begin                                                 // CMD8 until the card answers
            send(32'h1AA, 8, R_SHORT | CRC, e);
            if (!(e & 32'hE)) break;
        end
        acmd41_calls = 0;
        forever begin
            send(0, 55, R_SHORT | CRC, e);
            send(32'h40FF8000, 41, R_SHORT, e); acmd41_calls++;
            rd(RESP_LO, v); if (v[31]) break;
            if (acmd41_calls > 50) begin errors++; $display("ERROR ACMD41 never ready"); break; end
        end
        check("CCS (high capacity)", v[30], 1);
        send(0, 2, R_LONG | CRC, e);  check("CMD2", e & 32'hE, 0);
        send(0, 3, R_SHORT | CRC, e); check("CMD3", e & 32'hE, 0);
        rd(RESP_LO, v); rca = v >> 16;
        wr(DIV, 4);                                                    // 25 MHz after identification
        send(rca << 16, 7, R_BUSY | CRC, e);  check("CMD7", e & 32'hE, 0);
        send(rca << 16, 55, R_SHORT | CRC, e);
        send(2, 6, R_SHORT | CRC, e);         check("ACMD6", e & 32'hE, 0);
        wr(SETTINGS, 1);
    endtask
    // read one block and compare with the image; returns the data_event
    task automatic read_block(input int lba, input bit compare, output logic [31:0] de);
        logic [63:0] d;
        wr(BLKLEN, 512); wr(BLKCNT, 1);
        send(lba, 17, R_SHORT | CRC | RD, e); check($sformatf("CMD17 lba %0d", lba), e & 32'hE, 0);
        do rd(DATAEVT, de); while (!de[0]);
        for (int w = 0; w < 64; w++) begin
            do rd(RX_LEVEL, v); while (v < 8);
            rd64(RX_DATA, d);
            if (compare) for (int b = 0; b < 8; b++)
                check($sformatf("lba %0d byte %0d", lba, w*8+b), d[b*8 +: 8], img[lba*512 + w*8 + b]);
        end
    endtask

    initial begin
        if (!$value$plusargs("sd_disk=%s", fname)) $fatal(1, "need +sd_disk");
        if (!$value$plusargs("case=%s", tcase)) tcase = "read";
        $readmemh(fname, img);
        repeat (20) @(posedge clk); rst_n = 1; repeat (20) @(posedge clk);
        $display("case %s", tcase);
        case (tcase)
            "read", "busy", "powerup": begin
                bringup(256);
                for (int i = 0; i < 3; i++) begin
                    int lba = (i == 0) ? 0 : (i == 1) ? 1 : 64;
                    read_block(lba, 1, e); check($sformatf("data_event lba %0d", lba), e & 32'hE, 0);
                end
                if (tcase == "busy") check("ACMD41 calls", acmd41_calls, 6);
                if (tcase == "read") check("ACMD41 calls", acmd41_calls, 1);
            end
            "crc": begin
                bringup(256);
                read_block(0, 0, e);  check("block 1 clean", e & 32'hE, 0);
                read_block(1, 0, e);  check("block 2 CRC error reported", e[3], 1);
                wr(RX_FLUSH, 1);
                read_block(1, 1, e);  check("re-read clean", e & 32'hE, 0);
            end
            "inquiry": begin
                wr(SETTINGS, 0); wr(DIV, 256); wr(CMDTO, 100000);
                wr(INIT, 1); repeat (40000) @(posedge clk);
                send(0, 0, R_NONE, e);
                send(32'h1AA, 8, R_SHORT | CRC, e);
                for (int i = 0; i < 3; i++) begin
                    send(0, 55, R_SHORT | CRC, e);
                    send(32'h40000000, 41, R_SHORT, e);              // empty voltage window
                    rd(RESP_LO, v); check("inquiry stays busy", v[31], 0);
                end
            end
            "fastid": begin
                bringup(4);                                          // must hit the model's $fatal
                errors++; $display("ERROR fast identification clock not caught");
            end
        endcase
        $display("TBM %s errors=%0d", errors == 0 ? "PASS" : "FAIL", errors);
        $finish;
    end
    initial begin #500ms; $display("TBM TIMEOUT"); $display("TBM FAIL"); $finish; end
endmodule
