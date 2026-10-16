// tb_sdcard_wrap -- standalone tests of sdcard_wrap (verif/sdcard/VERIFICATION_PLAN.md).
// DUT: sdcard_wrap + dma_lite_bridge + litesdcard_core, connected to the SD card model
// (verif/sdcard/model, LiteSDCard's emulator; every block it sends holds the 32-bit words
// 0..127, most significant byte first). The TB drives the AXI4 slave port as the crossbar
// does: single 64-bit beats, 32-bit registers lane-steered by addr[2]. The slave treats all
// masters alike: a read of RX_DATA from any ID (master index = ID[5:4]) pops 8 bytes.
// Each test prints "RESULT <id> PASS|FAIL"; the run ends with "TB PASS errors=0" or "TB FAIL".
// An AXI protocol checker on the slave's outputs runs during every test (P05).
`timescale 1ns/1ps
module tb_sdcard_wrap;
    logic clk = 0, rst_n = 0;
    always #5 clk = ~clk;                         // 100 MHz = gen_axi.py --clk-freq

    // ---- address map (window offsets) ----
    localparam logic [31:0] B = 32'h20003000;
    localparam int RX_DATA = 'hC00, RX_LEVEL = 'hC08, STATUS = 'hC10, IRQ_EN = 'hC18,
                   RX_THRESH = 'hC20, RX_FLUSH = 'hC28;
    localparam int SCRATCH = 'h004, DIV = 'h804, INIT = 'h808, CMDTO = 'h80C, DATATO = 'h814,
                   SETTINGS = 'h818, ARG = 'h81C, CMD = 'h820, SEND = 'h824,
                   RESP_LO = 'h834,                // response bits [31:0]
                   CMDEVT = 'h838, DATAEVT = 'h83C, BLKLEN = 'h840, BLKCNT = 'h844,
                   EV_PENDING = 'h84C, EV_ENABLE = 'h850;
    localparam logic [5:0] ID_CPU = 6'h00, ID_DMA = 6'h30;
    localparam logic [1:0] OKAY = 2'b00, SLVERR = 2'b10;
    // core command encodings (liblitesdcard/sdcard.h)
    localparam int R_NONE = 0, R_SHORT = 1, R_LONG = 2, R_BUSY = 3, CRC = 4, RD = (1 << 5);

    // ---- AXI ----
    logic        awvalid=0, awready, wvalid=0, wready, bvalid, bready=0;
    logic        arvalid=0, arready, rvalid, rready=0, wlast=1, rlast;
    logic [31:0] awaddr=0, araddr=0;
    logic [5:0]  awid=0, arid=0, bid, rid;
    logic [7:0]  awlen=0, arlen=0, wstrb=0;
    logic [63:0] wdata=0, rdata;
    logic [1:0]  bresp, rresp;

    // ---- pads, with data-line error injection (P12) ----
    logic sd_clk, cmd_o, cmd_oe, dat_oe, irq;
    logic [3:0] dat_o, dat_flip = 4'h0;
    logic emu_cmd_o, emu_cmd_t;
    logic [3:0] emu_dat_o, emu_dat_t;
    wire  host_cmd = cmd_oe ? cmd_o : 1'b1;      // pull-ups
    wire [3:0] host_dat = dat_oe ? dat_o : 4'hF;
    wire  cmd_line = emu_cmd_t ? host_cmd : emu_cmd_o;
    wire [3:0] dat_line;
    for (genvar i = 0; i < 4; i++) assign dat_line[i] = emu_dat_t[i] ? host_dat[i] : emu_dat_o[i];

    sdcard_wrap dut (
        .clk, .rst_n,
        .s_awvalid(awvalid), .s_awready(awready), .s_awaddr(awaddr), .s_awid(awid), .s_awlen(awlen),
        .s_wvalid(wvalid), .s_wready(wready), .s_wdata(wdata), .s_wstrb(wstrb), .s_wlast(wlast),
        .s_bvalid(bvalid), .s_bready(bready), .s_bresp(bresp), .s_bid(bid),
        .s_arvalid(arvalid), .s_arready(arready), .s_araddr(araddr), .s_arid(arid), .s_arlen(arlen),
        .s_rvalid(rvalid), .s_rready(rready), .s_rdata(rdata), .s_rid(rid), .s_rlast(rlast), .s_rresp(rresp),
        .sd_clk, .sd_cmd_i(cmd_line), .sd_cmd_o(cmd_o), .sd_cmd_oe(cmd_oe),
        .sd_dat_i(dat_line ^ dat_flip), .sd_dat_o(dat_o), .sd_dat_oe(dat_oe), .sd_cd(1'b0), .irq
    );

    sd_emulator emu (
        .pads_clk(sd_clk), .pads_cmd_i(cmd_line), .pads_cmd_o(emu_cmd_o), .pads_cmd_t(emu_cmd_t),
        .pads_dat_i(dat_line), .pads_dat_o(emu_dat_o), .pads_dat_t(emu_dat_t),
        .sys_clk(clk), .sys_rst(~rst_n)
    );

    // =========================================================================
    // Bookkeeping
    // =========================================================================
    string cur = "";
    int    terr = 0, nfail = 0, npass = 0, errors = 0;
    int    proto_err = 0, proto_at_start = 0;
    task automatic begin_test(input string id, input string name);
        cur = id; terr = 0; proto_at_start = proto_err;
        $display("---- %s %s", id, name); $fflush;
    endtask
    task automatic end_test();
        terr += proto_err - proto_at_start;
        if (terr == 0) begin npass++; $display("RESULT %s PASS", cur); $fflush; end
        else begin nfail++; $display("RESULT %s FAIL (%0d errors)", cur, terr); end
    endtask
    task automatic check(input string what, input logic [63:0] got, input logic [63:0] exp);
        if (got !== exp) begin
            terr++; errors++;
            $display("ERROR [%s] %s: got %h exp %h  (t=%0t)", cur, what, got, exp, $time);
        end
    endtask

    // =========================================================================
    // AXI protocol checker (P05): rules for the channels the slave drives
    // =========================================================================
    logic        rv_q = 0, rr_q = 0, bv_q = 0, br_q = 0;
    logic [63:0] rd_q;  logic [1:0] rr_resp_q, b_resp_q;  logic [5:0] rid_q, bid_q;  logic rl_q;
    int          r_left = 0, aw_acc = 0, w_last_acc = 0, b_done = 0, nhs = 0;
    logic [5:0]  ar_id_acc, aw_id_acc;
    task automatic perr(input string m);
        proto_err++; errors++;
        $display("PROTOCOL [%s] %s (t=%0t)", cur, m, $time);
    endtask
    always @(posedge clk) begin
        if (!rst_n) begin
            rv_q <= 0; bv_q <= 0; r_left = 0; aw_acc = 0; w_last_acc = 0; b_done = 0;
        end else begin
            // valid, once raised, stays until the handshake; payload stable meanwhile
            if (rv_q && !rr_q) begin
                if (!rvalid) perr("rvalid dropped before rready");
                else if (rdata !== rd_q || rresp !== rr_resp_q || rid !== rid_q || rlast !== rl_q)
                    perr("R payload changed while waiting");
            end
            if (bv_q && !br_q) begin
                if (!bvalid) perr("bvalid dropped before bready");
                else if (bresp !== b_resp_q || bid !== bid_q) perr("B payload changed while waiting");
            end
            // read: beats only for an accepted AR, right ID, rlast on the last beat only
            if (arvalid && arready) begin
                if (r_left != 0) perr("AR accepted with a read still in progress");
                r_left = arlen + 1; ar_id_acc = arid; nhs++;
            end
            if (rvalid && rready) begin
                if (r_left == 0) perr("R beat without an accepted AR");
                else begin
                    if (rid !== ar_id_acc) perr("RID differs from ARID");
                    if (rlast !== (r_left == 1)) perr("RLAST on the wrong beat");
                    r_left--;
                end
                nhs++;
            end
            // write: B only after AW and the last W beat, right ID
            if (awvalid && awready) begin aw_acc++; aw_id_acc = awid; nhs++; end
            if (wvalid && wready && wlast) w_last_acc++;
            if (bvalid && bready) begin
                if (aw_acc == b_done || w_last_acc == b_done) perr("B before AW and last W");
                if (bid !== aw_id_acc) perr("BID differs from AWID");
                b_done++; nhs++;
            end
            rv_q <= rvalid; rr_q <= rready; rd_q <= rdata; rr_resp_q <= rresp; rid_q <= rid; rl_q <= rlast;
            bv_q <= bvalid; br_q <= bready; b_resp_q <= bresp; bid_q <= bid;
        end
    end

    // =========================================================================
    // Monitors
    // =========================================================================
    byte unsigned stream_q[$];                     // every byte the core hands to the packer
    always @(posedge clk) if (rst_n && dut.rx_valid && dut.rx_ready) stream_q.push_back(dut.rx_data);
    int popb = 0;                                  // next byte of stream_q a DMA pop must return
    logic [63:0] rbeats[$];                        // R data of every handshake (P02)
    logic [1:0]  bresps[$];                        // B response of every handshake (P02)
    always @(posedge clk) if (rst_n) begin
        if (rvalid && rready) rbeats.push_back(rdata);
        if (bvalid && bready) bresps.push_back(bresp);
    end
    // byte k of the card stream: word (k%512)/4 of a block, most significant byte first.
    // card_base = stream_q index where card data restarts block-aligned (bytes forced by P09
    // into the monitor are not card data).
    int card_base = 0;
    function automatic byte unsigned card_byte(input int k);
        int j;
        j = k - card_base;
        return ((j % 4) == 3) ? byte'((j % 512) / 4) : 8'h00;
    endfunction

    // =========================================================================
    // AXI master tasks. Signals change at negedge; a handshake happens at the next posedge
    // when, 1 ns after the negedge, valid and ready are both high. max_stall > 0 delays
    // rready/bready by a random 0..max_stall cycles once the slave's valid is up (P03).
    // =========================================================================
    int max_stall = 0;
    task automatic stall();
        if (max_stall > 0) repeat ($urandom_range(max_stall)) @(negedge clk);
    endtask
    task automatic axi_write(input int off, input logic [63:0] d, input logic [7:0] strb,
                             input logic [5:0] id, input logic [7:0] len, output logic [1:0] resp);
        @(negedge clk);
        awaddr = B + off; awid = id; awlen = len; awvalid = 1;
        wdata = d; wstrb = strb; wlast = (len == 0); wvalid = 1;
        forever begin #1; if (awready) break; @(negedge clk); end
        @(negedge clk); awvalid = 0;
        for (int i = 0; i <= len; i++) begin
            wlast = (i == len);
            forever begin #1; if (wready) break; @(negedge clk); end
            @(negedge clk);
        end
        wvalid = 0;
        forever begin #1; if (bvalid) break; @(negedge clk); end
        stall();
        bready = 1; #1; resp = bresp;
        @(negedge clk); bready = 0;
    endtask
    task automatic axi_read(input int off, input logic [5:0] id, input logic [7:0] len,
                            output logic [63:0] d, output logic [1:0] resp);
        logic [1:0] worst; worst = OKAY;
        @(negedge clk);
        araddr = B + off; arid = id; arlen = len; arvalid = 1;
        forever begin #1; if (arready) break; @(negedge clk); end
        @(negedge clk); arvalid = 0;
        for (int i = 0; i <= len; i++) begin
            forever begin #1; if (rvalid) break; @(negedge clk); end
            stall();
            rready = 1; #1;
            if (i == 0) d = rdata;
            if (rresp != OKAY) worst = rresp;
            @(negedge clk); rready = 0;
        end
        resp = worst;
    endtask
    function automatic logic [31:0] lane(input int off, input logic [63:0] d);
        return off[2] ? d[63:32] : d[31:0];
    endfunction
    function automatic logic [7:0] lane_strb(input int off);
        return off[2] ? 8'hF0 : 8'h0F;
    endfunction
    // CPU 32-bit store / load (sw / lw through the uncached path)
    task automatic wr(input int off, input logic [31:0] v);
        logic [1:0] r; axi_write(off, {v, v}, lane_strb(off), ID_CPU, 0, r);
        check($sformatf("sw %h resp", off), r, OKAY);
    endtask
    task automatic rd(input int off, output logic [31:0] v);
        logic [63:0] d; logic [1:0] r; axi_read(off, ID_CPU, 0, d, r);
        check($sformatf("lw %h resp", off), r, OKAY); v = lane(off, d);
    endtask
    task automatic expect_rd(input string what, input int off, input logic [31:0] exp);
        logic [31:0] v; rd(off, v); check(what, v, exp);
    endtask
    // one pop of RX_DATA by master m (0..3; -1 = random): must return the next 8 monitored
    // bytes (and card_byte if check_card)
    task automatic pop(input bit check_card, input int m = -1);
        logic [63:0] d, exp; logic [1:0] r;
        logic [5:0] id;
        id = 6'((m < 0) ? $urandom_range(3) : m) << 4 | 6'($urandom_range(15));
        axi_read(RX_DATA, id, 0, d, r);
        check("pop resp", r, OKAY);
        for (int b = 0; b < 8; b++) exp[b*8 +: 8] = stream_q[popb + b];
        check($sformatf("pop @byte %0d", popb), d, exp);
        if (check_card)
            for (int b = 0; b < 8; b++) check($sformatf("card byte %0d", popb + b), d[b*8 +: 8], card_byte(popb + b));
        popb += 8;
    endtask
    task automatic drain(input int words, input bit check_card = 1);
        repeat (words) pop(check_card);
    endtask
    task automatic flush();
        wr(RX_FLUSH, 1);
        popb = stream_q.size();
    endtask

    // =========================================================================
    // SD card driver (liblitesdcard/sdcard.c)
    // =========================================================================
    logic [31:0] rca;
    task automatic send_cmd(input logic [31:0] arg, input int cmd, input int rsp, output logic [31:0] evt);
        wr(ARG, arg); wr(CMD, (cmd << 8) | rsp); wr(SEND, 1);
        do rd(CMDEVT, evt); while (!evt[0]);
    endtask
    task automatic cmd_ok(input string name, input logic [31:0] arg, input int cmd, input int rsp);
        logic [31:0] e; send_cmd(arg, cmd, rsp, e);
        check({name, " cmd_event"}, e & 32'hE, 0);
    endtask
    task automatic wait_data(input string name, output logic [31:0] e);
        do rd(DATAEVT, e); while (!e[0]);
    endtask
    task automatic data_ok(input string name);
        logic [31:0] e; wait_data(name, e); check({name, " data_event"}, e & 32'hE, 0);
    endtask
    task automatic card_init();
        logic [31:0] v, e;
        wr(SETTINGS, 0); wr(DIV, 4);                  // 1-bit, 25 MHz (sim)
        wr(INIT, 1); repeat (2000) @(posedge clk);
        send_cmd(0, 0, R_NONE, e);
        cmd_ok("CMD8", 32'h1AA, 8, R_SHORT | CRC);
        for (int t = 0; t < 100; t++) begin
            cmd_ok("CMD55", 0, 55, R_SHORT | CRC);
            cmd_ok("ACMD41", 32'h70FF8000, 41, R_SHORT);
            rd(RESP_LO, v); if (v[31]) break;
        end
        check("ACMD41 ready", v[31], 1);
        cmd_ok("CMD2", 0, 2, R_LONG | CRC);
        cmd_ok("CMD3", 0, 3, R_SHORT | CRC);
        rd(RESP_LO, v); rca = (v >> 16) & 32'hFFFF;
        cmd_ok("CMD7", rca << 16, 7, R_BUSY | CRC);
        set_width(4);
        cmd_ok("CMD16", 512, 16, R_SHORT | CRC);
    endtask
    task automatic set_width(input int w);
        cmd_ok("CMD55", rca << 16, 55, R_SHORT | CRC);
        cmd_ok("ACMD6", (w == 4) ? 2 : 0, 6, R_SHORT | CRC);
        wr(SETTINGS, (w == 4) ? 1 : 0);
    endtask
    task automatic start_read(input int blocks);
        wr(BLKLEN, 512); wr(BLKCNT, blocks);
        cmd_ok(blocks == 1 ? "CMD17" : "CMD18", 0, blocks == 1 ? 17 : 18, R_SHORT | CRC | RD);
    endtask
    task automatic read_block_and_drain(input string name);
        start_read(1); data_ok(name); expect_rd({name, " level"}, RX_LEVEL, 512); drain(64);
        expect_rd({name, " level drained"}, RX_LEVEL, 0);
    endtask

    // =========================================================================
    // Tests
    // =========================================================================
    logic [31:0] v;
    logic [63:0] d;
    logic [1:0]  resp, resp2;

    initial begin
        repeat (20) @(posedge clk); rst_n = 1; repeat (20) @(posedge clk);

        begin_test("T01", "core registers through the bridge");
        expect_rd("scratch reset", SCRATCH, 32'h12345678);
        wr(SCRATCH, 32'hCAFE0123); expect_rd("scratch rw", SCRATCH, 32'hCAFE0123);
        end_test();

        begin_test("T02", "RX register reset values");
        expect_rd("level", RX_LEVEL, 0);
        expect_rd("thresh", RX_THRESH, 512);
        expect_rd("irq_en", IRQ_EN, 0);
        expect_rd("status", STATUS, 0);
        end_test();

        begin_test("T03", "underflow");
        axi_read(RX_DATA, ID_DMA, 0, d, resp); check("resp", resp, SLVERR);
        expect_rd("underflow set", STATUS, 1);
        wr(STATUS, 1); expect_rd("W1C", STATUS, 0);
        end_test();

        begin_test("T04", "read burst rejected");
        axi_read(RX_DATA, ID_DMA, 3, d, resp); check("resp", resp, SLVERR);
        expect_rd("no pop / no underflow", STATUS, 0);
        end_test();

        begin_test("T05", "card bring-up to 4-bit mode");
        card_init();
        $display("     rca=%h", rca);
        end_test();

        begin_test("T06", "single block read, level, status, irq");
        wr(IRQ_EN, 1); check("irq idle", irq, 0);
        start_read(1); data_ok("CMD17");
        expect_rd("level", RX_LEVEL, 512);
        expect_rd("status level hit", STATUS, 2);
        check("irq level", irq, 1);
        check("stream bytes", stream_q.size(), 512);
        end_test();

        begin_test("T07", "every master pops, in order");
        for (int m = 0; m < 4; m++) begin            // 16 pops from each master 0..3
            repeat (16) pop(1, m);
            expect_rd($sformatf("level after master %0d", m), RX_LEVEL, 512 - 128 * (m + 1));
        end
        end_test();

        begin_test("T08", "empty after the block is read");
        expect_rd("level drained", RX_LEVEL, 0);
        expect_rd("no underflow", STATUS, 0);
        check("irq after drain", irq, 0);
        wr(IRQ_EN, 0);
        end_test();

        begin_test("T09", "FIFO full pauses the card");
        start_read(3);
        do rd(RX_LEVEL, v); while (v < 1024);
        repeat (20000) @(posedge clk);
        expect_rd("level full", RX_LEVEL, 1024);
        check("stream paused", stream_q.size() - popb, 1024);
        rd(DATAEVT, v); check("not done while full", v[0], 0);
        drain(128);
        do rd(RX_LEVEL, v); while (v < 512);
        data_ok("CMD18"); drain(64);
        cmd_ok("CMD12", 0, 12, R_BUSY | CRC);
        expect_rd("level drained", RX_LEVEL, 0);
        end_test();

        begin_test("T10", "flush");
        start_read(1); data_ok("CMD17");
        flush();
        expect_rd("level", RX_LEVEL, 0);
        read_block_and_drain("after flush");
        end_test();

        // ---------------------------------------------------------------- P01
        begin_test("P01", "read and write in the same cycle");
        // local write + bridge read, bridge write + local read, bridge + bridge, local + local
        fork
            begin axi_write(RX_THRESH, {32'd0, 32'd256}, 8'h0F, ID_CPU, 0, resp); end
            begin axi_read(SCRATCH, 6'h11, 0, d, resp2); end
        join
        check("w resp", resp, OKAY); check("r resp", resp2, OKAY); check("r data", lane(SCRATCH, d), 32'hCAFE0123);
        fork
            begin axi_write(SCRATCH, {32'h11112222, 32'h11112222}, 8'hF0, ID_CPU, 0, resp); end
            begin axi_read(RX_THRESH, 6'h21, 0, d, resp2); end
        join
        check("w resp", resp, OKAY); check("r resp", resp2, OKAY); check("r data", lane(RX_THRESH, d), 256);
        fork
            begin axi_write(ARG, {32'h33334444, 32'h33334444}, 8'hF0, ID_CPU, 0, resp); end
            begin axi_read(SCRATCH, 6'h01, 0, d, resp2); end
        join
        check("r data", lane(SCRATCH, d), 32'h11112222);
        fork
            begin axi_write(IRQ_EN, {32'd0, 32'd0}, 8'h0F, ID_CPU, 0, resp); end
            begin axi_read(RX_LEVEL, 6'h02, 0, d, resp2); end
        join
        check("w resp", resp, OKAY); check("r data", lane(RX_LEVEL, d), 0);
        expect_rd("arg after", ARG, 32'h33334444);
        expect_rd("thresh after", RX_THRESH, 256);
        wr(RX_THRESH, 512);
        end_test();

        // ---------------------------------------------------------------- P02
        begin_test("P02", "back-to-back transactions");
        rbeats.delete(); bresps.delete();
        @(negedge clk); rready = 1; bready = 1;
        for (int i = 0; i < 16; i++) begin              // AR held high for 16 reads
            araddr = B + ((i % 2) ? RX_THRESH : SCRATCH); arid = 6'(i % 3) << 4; arlen = 0; arvalid = 1;
            forever begin #1; if (arready) break; @(negedge clk); end
            @(negedge clk);
        end
        arvalid = 0;
        while (rbeats.size() < 16) @(negedge clk);
        for (int i = 0; i < 16; i++)
            check($sformatf("b2b read %0d", i), (i % 2) ? lane(RX_THRESH, rbeats[i]) : lane(SCRATCH, rbeats[i]),
                  (i % 2) ? 32'd512 : 32'h11112222);
        for (int i = 0; i < 8; i++) begin               // AW and W held high for 8 writes
            awaddr = B + ((i % 2) ? RX_THRESH : SCRATCH); awid = 0; awlen = 0; awvalid = 1;
            wdata = {2{32'(100 + i)}}; wstrb = (i % 2) ? 8'h0F : 8'hF0; wlast = 1; wvalid = 1;
            forever begin #1; if (awready) break; @(negedge clk); end
            @(negedge clk); awvalid = (i < 7);
            forever begin #1; if (wready) break; @(negedge clk); end
            @(negedge clk);
        end
        awvalid = 0; wvalid = 0;
        while (bresps.size() < 8) @(negedge clk);
        rready = 0; bready = 0;
        foreach (bresps[i]) check($sformatf("b2b write %0d resp", i), bresps[i], OKAY);
        expect_rd("last scratch", SCRATCH, 106);
        expect_rd("last thresh", RX_THRESH, 107);
        wr(RX_THRESH, 512);
        end_test();

        // ---------------------------------------------------------------- P03
        begin_test("P03", "slow master (rready/bready held off)");
        max_stall = 12;
        repeat (10) begin wr(SCRATCH, 32'h5A5A0000 | $urandom_range(255)); end
        expect_rd("thresh", RX_THRESH, 512);
        read_block_and_drain("stalled");
        max_stall = 0;
        end_test();

        // ---------------------------------------------------------------- P04
        begin_test("P04", "write burst rejected");
        axi_write(RX_THRESH, {2{32'd64}}, 8'h0F, ID_CPU, 3, resp); check("local burst resp", resp, SLVERR);
        expect_rd("thresh unchanged", RX_THRESH, 512);
        axi_write(SCRATCH, {2{32'd64}}, 8'hF0, ID_CPU, 2, resp); check("bridge burst resp", resp, SLVERR);
        rd(SCRATCH, v); check("scratch unchanged", v == 32'd64, 0);
        end_test();

        // ---------------------------------------------------------------- P06
        begin_test("P06", "store sizes");
        axi_write(RX_THRESH, {32'h0, 32'h000000AB}, 8'h01, ID_CPU, 0, resp); check("sb resp", resp, OKAY);
        expect_rd("sb byte0", RX_THRESH, 32'h2AB);       // 0x200 | 0xAB
        axi_write(RX_THRESH, {32'h0, 32'h00000500}, 8'h02, ID_CPU, 0, resp);
        expect_rd("sb byte1", RX_THRESH, 32'h5AB);
        axi_write(RX_THRESH, {32'h0, 32'hFFFF0000}, 8'h0C, ID_CPU, 0, resp);
        expect_rd("sh upper half (no bits there)", RX_THRESH, 32'h5AB);
        axi_write(RX_THRESH + 4, {32'h00000123, 32'h0}, 8'h30, ID_CPU, 0, resp);
        expect_rd("sh at +4", RX_THRESH, 32'h123);
        axi_write(RX_THRESH, {32'h0, 32'h00000040}, 8'hFF, ID_CPU, 0, resp); check("sd resp", resp, SLVERR);
        expect_rd("sd no write", RX_THRESH, 32'h123);
        axi_read(RX_DATA, ID_DMA, 0, d, resp);            // set underflow
        axi_write(STATUS, {32'h0, 32'h00000100}, 8'h02, ID_CPU, 0, resp);
        expect_rd("W1C via byte1: no effect", STATUS, 1);
        axi_write(STATUS, {32'h0, 32'h00000001}, 8'h01, ID_CPU, 0, resp);
        expect_rd("W1C via byte0", STATUS, 0);
        wr(RX_THRESH, 512);
        end_test();

        // ---------------------------------------------------------------- P07
        begin_test("P07", "read-only and unused offsets");
        axi_write(RX_DATA, {2{32'hDEADBEEF}}, 8'h0F, ID_CPU, 0, resp); check("RX_DATA write resp", resp, OKAY);
        axi_write(RX_LEVEL, {2{32'h00000100}}, 8'h0F, ID_CPU, 0, resp); check("RX_LEVEL write resp", resp, OKAY);
        expect_rd("level still 0", RX_LEVEL, 0);
        check("no push", stream_q.size() - popb, 0);
        for (int o = 'hC30; o < 'h1000; o += 'h68) begin
            wr(o & ~3, 32'hFFFFFFFF);
            expect_rd($sformatf("unused %h", o & ~3), o & ~3, 0);
        end
        expect_rd("thresh unchanged", RX_THRESH, 512);
        expect_rd("irq_en unchanged", IRQ_EN, 0);
        expect_rd("status unchanged", STATUS, 0);
        end_test();

        // ---------------------------------------------------------------- P08
        begin_test("P08", "all masters interleaved during a read");
        start_read(1);
        for (int n = 0; n < 64; ) begin               // random master per pop, while the card sends
            rd(RX_LEVEL, v);
            if (v >= 8) begin pop(1); n++; end
            else rd(STATUS, v);
        end
        data_ok("CMD17");
        expect_rd("level", RX_LEVEL, 0);
        end_test();

        // ---------------------------------------------------------------- P09
        begin_test("P09", "partial last word");
        // drive the packer's byte input directly (the card model only sends multiples of 8)
        begin
            int lens[3] = '{12, 3, 8};
            logic [63:0] exp;
            int k = 0;
            for (int t = 0; t < 3; t++) begin
                for (int i = 0; i < lens[t]; i++) begin
                    @(negedge clk);
                    force dut.rx_valid = 1; force dut.rx_data = 8'(8'h40 + k); force dut.rx_last = (i == lens[t] - 1);
                    k++;
                end
                @(negedge clk); release dut.rx_valid; release dut.rx_data; release dut.rx_last;
            end
            expect_rd("level: 2 + 1 + 1 words", RX_LEVEL, 32);
            // expected words (zero-padded): bytes 0-7, 8-11, 12-14, 15-22
            k = 0;
            for (int w = 0; w < 4; w++) begin
                int nb = (w == 0) ? 8 : (w == 1) ? 4 : (w == 2) ? 3 : 8;
                exp = 0;
                for (int b = 0; b < nb; b++) exp[b*8 +: 8] = 8'(8'h40 + k + b);
                k += nb;
                axi_read(RX_DATA, ID_DMA, 0, d, resp);
                check($sformatf("word %0d", w), d, exp);
            end
            popb = stream_q.size(); card_base = stream_q.size();
        end
        expect_rd("level", RX_LEVEL, 0);
        end_test();

        // ---------------------------------------------------------------- P10
        begin_test("P10", "flush while the card is sending");
        start_read(3);
        do rd(RX_LEVEL, v); while (v < 256);
        flush();
        // everything after the flush must still arrive, in order
        begin
            logic [31:0] e;
            forever begin
                rd(RX_LEVEL, v);
                if (v >= 8) pop(0);
                else begin rd(DATAEVT, e); if (e[0] && stream_q.size() == popb) break; end
            end
            check("data_event", e & 32'hE, 0);
        end
        cmd_ok("CMD12", 0, 12, R_BUSY | CRC);
        check("all 1536 bytes left the card", (stream_q.size() - card_base) % 512, 0);
        read_block_and_drain("after mid-transfer flush");
        end_test();

        // ---------------------------------------------------------------- P11
        begin_test("P11", "underflow and core interrupt sources");
        wr(IRQ_EN, 2);
        check("irq off", irq, 0);
        axi_read(RX_DATA, ID_DMA, 0, d, resp);
        check("underflow irq", irq, 1);
        wr(STATUS, 1); check("underflow irq cleared", irq, 0);
        wr(IRQ_EN, 4);
        wr(EV_ENABLE, 4);                               // cmd_done (level event)
        cmd_ok("CMD13", rca << 16, 13, R_SHORT | CRC);
        expect_rd("status core irq", STATUS, 4);
        check("core irq (cmd_done)", irq, 1);
        wr(EV_ENABLE, 2);                               // data_done
        check("core irq (data_done)", irq, 1);
        wr(EV_ENABLE, 0); check("core irq off", irq, 0);
        wr(IRQ_EN, 1); check("level irq gated by level", irq, 0);
        wr(IRQ_EN, 0);
        end_test();

        // ---------------------------------------------------------------- P12
        begin_test("P12", "card errors: CRC, data timeout, command timeout");
        begin
            logic [31:0] e;
            // CRC error: flip DAT0 for one SD clock in the middle of a block
            start_read(1);
            wait (stream_q.size() >= popb + 100);
            @(negedge sd_clk); dat_flip = 4'h1; @(negedge sd_clk); dat_flip = 4'h0;
            wait_data("crc", e);
            check("data_event crc bit", e[3], 1);
            flush();
            // command timeout: CMD60 is not answered
            wr(CMDTO, 5000);
            send_cmd(0, 60, R_SHORT, e);
            check("cmd_event timeout bit", e[2], 1);
            wr(CMDTO, 100000000);
            // data timeout: CMD13 answers but sends no data
            wr(DATATO, 5000); wr(BLKLEN, 512); wr(BLKCNT, 1);
            send_cmd(rca << 16, 13, R_SHORT | CRC | RD, e);
            wait_data("timeout", e);
            check("data_event timeout bit", e[2], 1);
            wr(DATATO, 100000000);
            flush();
            read_block_and_drain("after errors");
        end
        end_test();

        // ---------------------------------------------------------------- P13
        begin_test("P13", "1-bit data bus");
        set_width(1);
        read_block_and_drain("1-bit");
        set_width(4);
        end_test();

        // ---------------------------------------------------------------- P14
        begin_test("P14", "fastest SD clock (divider 2)");
        wr(DIV, 2);
        read_block_and_drain("div2");
        wr(DIV, 4);
        end_test();

        // ---------------------------------------------------------------- P15
        begin_test("P15", "reset in the middle of a transaction");
        start_read(3);
        do rd(RX_LEVEL, v); while (v < 512);
        @(negedge clk);                                  // a read left without its R handshake
        araddr = B + SCRATCH; arid = 0; arlen = 0; arvalid = 1;
        forever begin #1; if (arready) break; @(negedge clk); end
        @(negedge clk); arvalid = 0;
        repeat (3) @(negedge clk);
        rst_n = 0; repeat (10) @(negedge clk);
        awvalid = 0; wvalid = 0; arvalid = 0; rready = 0; bready = 0;
        rst_n = 1; repeat (20) @(negedge clk);
        popb = stream_q.size();
        check("no stale R", rvalid, 0);
        expect_rd("scratch reset", SCRATCH, 32'h12345678);
        expect_rd("level reset", RX_LEVEL, 0);
        expect_rd("thresh reset", RX_THRESH, 512);
        expect_rd("status reset", STATUS, 0);
        card_init();
        read_block_and_drain("after reset");
        end_test();

        // ---------------------------------------------------------------- P17
        begin_test("P17", "random traffic (2000 operations)");
        random_traffic(2000);
        end_test();

        // ---------------------------------------------------------------- P05
        begin_test("P05", "AXI protocol checker over the whole run");
        $display("     handshakes checked: %0d, violations: %0d", nhs, proto_err);
        check("violations", proto_err, 0);
        check("checker saw traffic", nhs > 1000, 1);
        end_test();

        $display("SUMMARY %0d PASS, %0d FAIL", npass, nfail);
        $display("TB %s errors=%0d", (nfail == 0 && errors == 0) ? "PASS" : "FAIL", errors);
        $finish;
    end

    // Write to SCRATCH and read of RX_THRESH presented in the same cycle, without fork
    // (Verilator 5.028 crashes on fork under this stimulus). Results in resp (B), resp2 and d (R).
    logic [31:0] conc_x;
    logic [5:0]  conc_id;
    task conc_scratch_thresh();
        bit aw_hs, w_hs, ar_hs, r_got, b_got;
        aw_hs = 0; w_hs = 0; ar_hs = 0; r_got = 0; b_got = 0;
        @(negedge clk);
        awaddr = B + SCRATCH; awid = conc_id; awlen = 0; awvalid = 1;
        wdata = {conc_x, conc_x}; wstrb = 8'hF0; wlast = 1; wvalid = 1;
        araddr = B + RX_THRESH; arid = conc_id; arlen = 0; arvalid = 1;
        rready = 1; bready = 1;
        while (!(r_got && b_got)) begin
            #1;
            if (awvalid && awready) aw_hs = 1;
            if (wvalid && wready)   w_hs  = 1;
            if (arvalid && arready) ar_hs = 1;
            if (rvalid && rready && !r_got) begin d = rdata; resp2 = rresp; r_got = 1; end
            if (bvalid && bready && !b_got) begin resp = bresp; b_got = 1; end
            @(negedge clk);
            if (aw_hs) awvalid = 0;
            if (w_hs)  wvalid  = 0;
            if (ar_hs) arvalid = 0;
            if (r_got) rready  = 0;
            if (b_got) bready  = 0;
        end
    endtask

    // =========================================================================
    // P17: random operations against a model of the registers
    // =========================================================================
    task automatic random_traffic(input int n);
        // core registers that are plain storage (no side effect while idle): offset, width mask
        int          core_off[5]  = '{SCRATCH, ARG, BLKCNT, BLKLEN, DATATO};
        logic [31:0] core_mask[5] = '{32'hFFFFFFFF, 32'hFFFFFFFF, 32'hFFFFFFFF, 32'h3FF, 32'hFFFFFFFF};
        logic [31:0] core_m[5];
        logic [31:0] m_thresh, m_irqen;
        logic        m_under;
        logic [31:0] x, y;
        logic [7:0]  be;
        for (int i = 0; i < 5; i++) begin rd(core_off[i], x); core_m[i] = x; end
        rd(RX_THRESH, m_thresh); rd(IRQ_EN, m_irqen); rd(STATUS, x); m_under = x[0];
        max_stall = 4;
        for (int it = 0; it < n; it++) begin
            int op = $urandom_range(9);
            int i  = $urandom_range(4);
            int hi = $urandom_range(1) * 4;
            logic [5:0] cpu_id = 6'($urandom_range(2)) << 4 | 6'($urandom_range(15));
            case (op)
                0: begin                                   // core register write
                    x = $urandom; wr(core_off[i], x); core_m[i] = x & core_mask[i];
                end
                1: begin                                   // core register read, either half
                    axi_read(core_off[i], cpu_id, 0, d, resp);
                    check($sformatf("it %0d core %h", it, core_off[i]), lane(core_off[i], d), core_m[i]);
                end
                2: begin                                   // local write, random byte strobes, one half
                    x = $urandom; be = 8'($urandom_range(15)) << hi;
                    axi_write((i % 2) ? IRQ_EN : RX_THRESH, {x, x}, be, cpu_id, 0, resp);
                    check("local write resp", resp, OKAY);
                    for (int b = 0; b < 4; b++) if (be[hi + b]) begin
                        if (i % 2) m_irqen[b*8 +: 8]  = x[b*8 +: 8];
                        else       m_thresh[b*8 +: 8] = x[b*8 +: 8];
                    end
                    m_irqen &= 32'h7; m_thresh &= 32'h7FF;
                end
                3: begin                                   // local read, either half
                    axi_read(((i % 2) ? IRQ_EN : RX_THRESH) + hi, cpu_id, 0, d, resp);
                    check($sformatf("it %0d local", it), lane(hi, d), (i % 2) ? m_irqen : m_thresh);
                    check("halves equal", d[63:32], d[31:0]);
                end
                4: begin                                   // 8-byte store: rejected
                    axi_write(RX_THRESH, {2{32'($urandom)}}, 8'hFF, cpu_id, 0, resp);
                    check("sd resp", resp, SLVERR);
                end
                5: begin                                   // burst: rejected
                    if (i % 2) begin axi_read(RX_THRESH, cpu_id, 8'($urandom_range(1, 3)), d, resp); end
                    else       begin axi_write(IRQ_EN, {2{32'($urandom)}}, 8'h0F, cpu_id, 8'($urandom_range(1, 3)), resp); end
                    check("burst resp", resp, SLVERR);
                end
                6: begin                                   // pop on an empty FIFO, any master
                    axi_read(RX_DATA, 6'($urandom), 0, d, resp);
                    check("empty pop resp", resp, SLVERR); m_under = 1;
                end
                7: begin                                   // STATUS: W1C (byte 0) and read
                    be = 8'($urandom_range(15)) << hi; x = $urandom;
                    axi_write(STATUS, {x, x}, be, cpu_id, 0, resp);
                    if (be[hi] && x[0]) m_under = 0;
                    expect_rd($sformatf("it %0d status", it), STATUS, {31'd0, m_under});
                end
                8: begin                                   // unused offset
                    int o = ('hC30 + 8 * $urandom_range(((('h1000 - 'hC30) / 8) - 1))) + hi;
                    axi_write(o, {2{32'($urandom)}}, lane_strb(o), cpu_id, 0, resp);
                    check("unused write resp", resp, OKAY);
                    expect_rd("unused read", o, 0);
                end
                9: begin                                   // concurrent write + read
                    x = $urandom;
                    conc_x = x; conc_id = cpu_id;
                    conc_scratch_thresh();
                    core_m[0] = x;
                    check("conc read", lane(RX_THRESH, d), m_thresh);
                end
            endcase
            check("level stays 0", stream_q.size() - popb, 0);
        end
        max_stall = 0;
        wr(RX_THRESH, 512); wr(IRQ_EN, 0); wr(STATUS, 1);
        wr(DATATO, 100000000); wr(BLKLEN, 512);
    endtask

    initial begin #200ms; $display("TB TIMEOUT in %s", cur); $display("TB FAIL"); $finish; end
endmodule
