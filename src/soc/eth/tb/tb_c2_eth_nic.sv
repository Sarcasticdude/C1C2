// =============================================================================
// tb_c2_eth_nic.sv -- gate Sim 1 / Sim 2 for c2_eth_nic (Verilator 5, --binary --timing)
//
// Loopback: TX ring -> axi_dma read -> MAC TX -> RGMII (wire looped back) -> MAC RX
//           -> axi_dma write -> RX ring.  Both DMA directions run at the same time,
//           so the throughput test is a full-duplex test of the NIC + AXI side.
//
// The AXI slave is a byte-accurate memory (2 MB at 0x8400_0000) with random stalls on
// every channel (stall_pct), honouring wstrb, checking wlast, returning IDs, and giving
// SLVERR outside the window. The "CPU" is a task-driven AXI-Lite master.
//
// Tests:
//   T0 registers, MDIO loop, reset values       T5 bad TX lengths (0, 3000) skipped
//   T1 one frame                                T6 RX disabled: drained, not counted
//   T2 length sweep 14..1514, both rings wrap   T7 IRQ raise + W1C clear
//   T3 tiny rings (N=2) + heavy AXI stalls      T8 AXI SLVERR -> axi_err, IRQ bit 3
//   T4 RX ring full: drops counted, recovery    T9 soft reset clears the indices
//   T10 full-duplex throughput, 1514-byte frames, 0 % and 50 % memory stalls
// =============================================================================
`timescale 1ns/1ps

module tb_c2_eth_nic;

    localparam int unsigned MEM_BASE  = 32'h8400_0000;
    localparam int unsigned MEM_BYTES = 2 * 1024 * 1024;
    localparam int unsigned RX_BASE   = 32'h8400_0000;
    localparam int unsigned TX_BASE   = 32'h8410_0000;
    localparam int          IDW       = 3;

    // ---------------------------------------------------------------- clocks/reset
    logic clk = 0, gtx_clk = 0, gtx_clk90 = 0;
    logic rst = 1, gtx_rst = 1;
    always #10 clk = ~clk;                       // core_clk 50 MHz
    always #4  gtx_clk = ~gtx_clk;               // 125 MHz
    initial begin #2; forever #4 gtx_clk90 = ~gtx_clk90; end   // +90 degrees

    // ---------------------------------------------------------------- DUT wiring
    wire       rgmii_tx_clk, rgmii_tx_ctl;  wire [3:0] rgmii_txd;
    wire       mdc, mdio_o, mdio_oe, phy_rst_n, irq;
    wire       mdio_i = mdio_oe ? mdio_o : 1'b1;            // pull-up when released

    logic [11:0] l_awaddr = 0, l_araddr = 0;
    logic        l_awvalid = 0, l_wvalid = 0, l_arvalid = 0;
    logic [31:0] l_wdata = 0;  logic [3:0] l_wstrb = 0;
    wire         l_awready, l_wready, l_bvalid, l_arready, l_rvalid;
    wire  [1:0]  l_bresp, l_rresp;  wire [31:0] l_rdata;

    wire [IDW-1:0] awid, arid;  wire [31:0] awaddr, araddr;  wire [7:0] awlen, arlen;
    wire [2:0]  awsize, arsize, awprot, arprot;  wire [1:0] awburst, arburst;
    wire        awlock, arlock;  wire [3:0] awcache, arcache;
    wire        awvalid, wvalid, wlast, bready, arvalid, rready;
    wire [63:0] wdata;  wire [7:0] wstrb;
    logic          awready = 0, wready = 0, bvalid = 0, arready = 0, rvalid = 0, rlast = 0;
    logic [IDW-1:0] bid = 0, rid = 0;
    logic [1:0]    bresp = 0, rresp = 0;
    logic [63:0]   rdata = 0;

    c2_eth_nic #(.AXI_ID_WIDTH(IDW), .MAC_TARGET("GENERIC")) dut (
        .clk(clk), .rst(rst),
        .gtx_clk(gtx_clk), .gtx_clk90(gtx_clk90), .gtx_rst(gtx_rst),
        // RGMII looped back: the PHY-side TX pins drive the RX pins
        .rgmii_rx_clk(rgmii_tx_clk), .rgmii_rxd(rgmii_txd), .rgmii_rx_ctl(rgmii_tx_ctl),
        .rgmii_tx_clk(rgmii_tx_clk), .rgmii_txd(rgmii_txd), .rgmii_tx_ctl(rgmii_tx_ctl),
        .mdc(mdc), .mdio_o(mdio_o), .mdio_oe(mdio_oe), .mdio_i(mdio_i), .phy_rst_n(phy_rst_n),
        .irq(irq),
        .perf_ddr_rv(1'b0), .perf_ddr_rr(1'b0), .perf_ddr_wv(1'b0), .perf_ddr_wr(1'b0), .perf_ddr_arv(1'b0), .perf_ddr_arr(1'b0),
        .s_axil_awaddr(l_awaddr), .s_axil_awvalid(l_awvalid), .s_axil_awready(l_awready),
        .s_axil_wdata(l_wdata), .s_axil_wstrb(l_wstrb), .s_axil_wvalid(l_wvalid), .s_axil_wready(l_wready),
        .s_axil_bresp(l_bresp), .s_axil_bvalid(l_bvalid), .s_axil_bready(1'b1),
        .s_axil_araddr(l_araddr), .s_axil_arvalid(l_arvalid), .s_axil_arready(l_arready),
        .s_axil_rdata(l_rdata), .s_axil_rresp(l_rresp), .s_axil_rvalid(l_rvalid), .s_axil_rready(1'b1),
        .m_axi_awid(awid), .m_axi_awaddr(awaddr), .m_axi_awlen(awlen), .m_axi_awsize(awsize),
        .m_axi_awburst(awburst), .m_axi_awlock(awlock), .m_axi_awcache(awcache), .m_axi_awprot(awprot),
        .m_axi_awvalid(awvalid), .m_axi_awready(awready),
        .m_axi_wdata(wdata), .m_axi_wstrb(wstrb), .m_axi_wlast(wlast), .m_axi_wvalid(wvalid), .m_axi_wready(wready),
        .m_axi_bid(bid), .m_axi_bresp(bresp), .m_axi_bvalid(bvalid), .m_axi_bready(bready),
        .m_axi_arid(arid), .m_axi_araddr(araddr), .m_axi_arlen(arlen), .m_axi_arsize(arsize),
        .m_axi_arburst(arburst), .m_axi_arlock(arlock), .m_axi_arcache(arcache), .m_axi_arprot(arprot),
        .m_axi_arvalid(arvalid), .m_axi_arready(arready),
        .m_axi_rid(rid), .m_axi_rdata(rdata), .m_axi_rresp(rresp), .m_axi_rlast(rlast),
        .m_axi_rvalid(rvalid), .m_axi_rready(rready)
    );

    // ---------------------------------------------------------------- bookkeeping
    int errors = 0;
    int stall_pct = 0;                          // % of cycles each AXI channel stalls
    int unsigned wr_lo = RX_BASE, wr_hi = RX_BASE + 256 * 2048;   // legal DMA-write window

    task automatic fail(input string msg);
        errors++;
        $display("[%0t] ** FAIL: %s", $time, msg);
    endtask

    // ---------------------------------------------------------------- AXI memory model
    logic [63:0] mem [0:MEM_BYTES/8-1];
    function automatic bit in_mem(input logic [31:0] a);
        return (a >= MEM_BASE) && (a < MEM_BASE + MEM_BYTES);
    endfunction
    function automatic int unsigned widx(input logic [31:0] a);
        return (a - MEM_BASE) >> 3;
    endfunction
    function automatic logic [7:0] mem_rb(input int unsigned a);
        return mem[widx(a)][8*(a & 7) +: 8];
    endfunction
    task automatic mem_wb(input int unsigned a, input logic [7:0] v);
        mem[widx(a)][8*(a & 7) +: 8] = v;
    endtask
    function automatic bit go();
        return $urandom_range(99) >= stall_pct;
    endfunction

    typedef struct packed { logic [IDW-1:0] id; logic [31:0] addr; logic [7:0] len; } burst_t;
    burst_t aw_q[$], ar_q[$];
    typedef struct packed { logic [IDW-1:0] id; logic err; } bresp_t;
    bresp_t b_q[$];
    int  w_beat = 0, r_beat = 0;
    bit  w_err = 0;
    longint unsigned beats_r = 0, beats_w = 0;  // data beats, for bus-occupancy figures

    always @(posedge clk) begin
        if (rst) begin
            awready <= 0; wready <= 0; bvalid <= 0; arready <= 0; rvalid <= 0;
            aw_q.delete(); ar_q.delete(); b_q.delete(); w_beat = 0; r_beat = 0; w_err = 0;
        end else begin
            // ---- AW
            if (awvalid && awready) begin
                if (awsize != 3'd3 || awburst != 2'b01) fail($sformatf("AW size %0d burst %0d", awsize, awburst));
                if (awaddr[2:0] != 0) fail($sformatf("AW addr %h not 8-byte aligned", awaddr));
                if ((awaddr & 32'hFFF) + (32'(awlen) + 1) * 8 > 32'h1000) fail($sformatf("AW burst %h crosses 4 KB", awaddr));
                begin burst_t t; t.id = awid; t.addr = awaddr; t.len = awlen; aw_q.push_back(t); end
            end
            // ---- W (only while a burst address is queued)
            if (wvalid && wready) begin
                logic [31:0] a;
                a = aw_q[0].addr + 32'(w_beat) * 8;
                beats_w++;
                if (wlast != (w_beat == int'(aw_q[0].len))) fail($sformatf("WLAST wrong at beat %0d of %0d", w_beat, aw_q[0].len));
                if (!in_mem(a)) w_err = 1;
                else if (wstrb != 0) begin
                    if (a < wr_lo || a >= wr_hi) fail($sformatf("DMA wrote %h outside the RX ring", a));
                    for (int i = 0; i < 8; i++) if (wstrb[i]) mem[widx(a)][8*i +: 8] = wdata[8*i +: 8];   // blocking: tb also writes mem
                end
                if (w_beat == int'(aw_q[0].len)) begin
                    begin bresp_t t; t.id = aw_q[0].id; t.err = w_err; b_q.push_back(t); end
                    void'(aw_q.pop_front());
                    w_beat = 0; w_err = 0;
                end else w_beat++;
            end
            awready <= go() && (aw_q.size() < 4);
            wready  <= go() && (aw_q.size() > 0);
            // ---- B
            if (!(bvalid && !bready)) begin
                if (b_q.size() > 0 && go()) begin
                    bresp_t b;
                    b = b_q.pop_front();
                    bvalid <= 1; bid <= b.id; bresp <= b.err ? 2'b10 : 2'b00;
                end else bvalid <= 0;
            end
            // ---- AR
            if (arvalid && arready) begin
                if (arsize != 3'd3 || arburst != 2'b01) fail($sformatf("AR size %0d burst %0d", arsize, arburst));
                if ((araddr & 32'hFFF) + (32'(arlen) + 1) * 8 > 32'h1000) fail($sformatf("AR burst %h crosses 4 KB", araddr));
                begin burst_t t; t.id = arid; t.addr = araddr; t.len = arlen; ar_q.push_back(t); end
            end
            arready <= go() && (ar_q.size() < 4);
            // ---- R
            if (rvalid && rready) begin
                beats_r++;
                if (rlast) begin void'(ar_q.pop_front()); r_beat = 0; end
                else r_beat++;
            end
            if (!(rvalid && !rready)) begin
                if (ar_q.size() > 0 && go()) begin
                    logic [31:0] a;
                    a = ar_q[0].addr + 32'(r_beat) * 8;
                    rvalid <= 1; rid <= ar_q[0].id;
                    rlast  <= (r_beat == int'(ar_q[0].len));
                    rdata  <= in_mem(a) ? mem[widx(a)] : 64'hDEAD_DEAD_DEAD_DEAD;
                    rresp  <= in_mem(a) ? 2'b00 : 2'b10;
                end else rvalid <= 0;
            end
        end
    end

    // ---------------------------------------------------------------- AXI-Lite master
    // Drive and sample on the falling edge; the DUT acts on the rising edge in between.
    task automatic reg_wr(input logic [11:0] a, input logic [31:0] d);
        bit aw_hs, w_hs;
        @(negedge clk);
        l_awaddr = a; l_awvalid = 1; l_wdata = d; l_wstrb = 4'hF; l_wvalid = 1;
        while (l_awvalid || l_wvalid) begin
            aw_hs = l_awvalid && l_awready;
            w_hs  = l_wvalid  && l_wready;
            @(negedge clk);
            if (aw_hs) l_awvalid = 0;
            if (w_hs)  l_wvalid  = 0;
        end
        while (!l_bvalid) @(negedge clk);
        @(negedge clk);
    endtask

    task automatic reg_rd(input logic [11:0] a, output logic [31:0] d);
        @(negedge clk);
        l_araddr = a; l_arvalid = 1;
        while (!l_arready) @(negedge clk);
        @(negedge clk);
        l_arvalid = 0;
        while (!l_rvalid) @(negedge clk);
        d = l_rdata;
        @(negedge clk);
    endtask

    task automatic expect_reg(input logic [11:0] a, input logic [31:0] exp, input string what);
        logic [31:0] v;
        reg_rd(a, v);
        if (v !== exp) fail($sformatf("%s: reg %03h = %h, expected %h", what, a, v, exp));
    endtask

    task automatic idle(input int n);
        repeat (n) @(negedge clk);
    endtask

    // ---------------------------------------------------------------- register map
    localparam logic [11:0] R_ID = 12'h000, R_CTRL = 12'h004, R_STATUS = 12'h008,
        R_IRQ_EN = 12'h010, R_IRQ_ST = 12'h014,
        R_RX_BASE = 12'h020, R_RX_LOG2N = 12'h024, R_RX_HEAD = 12'h028, R_RX_TAIL = 12'h02C,
        R_TX_BASE = 12'h030, R_TX_LOG2N = 12'h034, R_TX_HEAD = 12'h038, R_TX_TAIL = 12'h03C,
        R_C_RXF = 12'h040, R_C_DROPF = 12'h044, R_C_DROPO = 12'h048, R_C_BAD = 12'h04C,
        R_C_TXF = 12'h050, R_C_AXIERR = 12'h054,
        R_MDIO = 12'h060, R_PHY = 12'h064, R_MACCFG = 12'h068;

    // ---------------------------------------------------------------- frame helpers
    int sw_rx = 0, sw_tx = 0, rx_mask = 255, tx_mask = 255;
    int unsigned rx_base_cur = RX_BASE;
    bit rx_hold = 0;
    bit allow_drops = 0;                        // T3: tiny rings may legally drop
    int tb_skipped = 0;                            // 1 = the "driver" stops consuming RX
    int seq = 0;
    int exp_len[$], exp_seq[$];                 // frames expected back, in order
    int rx_got = 0;

    function automatic logic [7:0] fbyte(input int s, input int i);
        if (i < 6)  return (i == 0) ? 8'h02 : (i == 5 ? 8'h01 : 8'h00);   // dst 02:00:00:00:00:01
        if (i < 12) return (i == 6) ? 8'h02 : (i == 11 ? 8'h02 : 8'h00);  // src 02:00:00:00:00:02
        if (i == 12) return 8'h88;
        if (i == 13) return 8'hB5;                                        // local ethertype
        if (i == 14) return 8'(s);
        if (i == 15) return 8'(s >> 8);
        return 8'(s * 7 + i * 13 + (i >> 8));
    endfunction

    task automatic setup_rings(input int rxl, input int txl, input int unsigned rxb = RX_BASE);
        reg_wr(R_CTRL, 0);
        reg_wr(R_RX_LOG2N, rxl);  reg_wr(R_TX_LOG2N, txl);
        reg_wr(R_RX_BASE, rxb);   reg_wr(R_TX_BASE, TX_BASE);
        reg_wr(R_CTRL, 32'h4);                  // soft reset: indices to 0
        reg_wr(R_CTRL, 32'h3);                  // rx_en | tx_en
        rx_mask = (1 << rxl) - 1;  tx_mask = (1 << txl) - 1;
        sw_rx = 0; sw_tx = 0; rx_base_cur = rxb;
        wr_lo = rxb;  wr_hi = rxb + (1 << rxl) * 2048;
        exp_len.delete(); exp_seq.delete();
    endtask

    // Consume every completed RX slot, checking length and contents.
    task automatic rx_service();
        logic [31:0] head, lenw;
        if (rx_hold) return;
        reg_rd(R_RX_HEAD, head);
        if (int'(head) == sw_rx) return;
        while (sw_rx != int'(head)) begin
            int len, want, s, txlen;
            int unsigned base;
            reg_rd(12'h800 + 12'(sw_rx * 4), lenw);
            len = int'(lenw[15:0]);
            if (lenw[16]) fail($sformatf("RX slot %0d: tuser (bad frame) set", sw_rx));
            if (exp_len.size() == 0) begin
                fail($sformatf("RX slot %0d: unexpected frame, len %0d", sw_rx, len));
            end else begin
                base  = rx_base_cur + sw_rx * 2048;
                if (allow_drops) begin              // skip frames the NIC legally dropped
                    int got_seq = int'({mem_rb(base + 15), mem_rb(base + 14)});
                    while (exp_seq.size() > 1 && (exp_seq[0] & 16'hFFFF) != got_seq) begin
                        void'(exp_len.pop_front()); void'(exp_seq.pop_front()); tb_skipped++;
                    end
                end
                txlen = exp_len.pop_front();  s = exp_seq.pop_front();
                want  = (txlen < 60) ? 60 : txlen;
                if (len != want) fail($sformatf("RX seq %0d: len %0d, expected %0d", s, len, want));
                else begin
                    int bad = 0;
                    for (int i = 0; i < len; i++) begin
                        logic [7:0] e = (i < txlen) ? fbyte(s, i) : 8'h00;   // MAC pads with 0
                        logic [7:0] g = mem_rb(base + i);
                        if (g !== e) begin
                            if (bad < 4) fail($sformatf("RX seq %0d byte %0d: %h, expected %h", s, i, g, e));
                            bad++;
                        end
                    end
                end
            end
            rx_got++;
            sw_rx = (sw_rx + 1) & rx_mask;
        end
        reg_wr(R_RX_TAIL, sw_rx);
    endtask

    // Queue one frame in the TX ring (waiting for space). want_back=0: not expected on RX.
    task automatic tx_send(input int len, input bit want_back = 1);
        logic [31:0] head;
        int unsigned base;
        forever begin
            reg_rd(R_TX_HEAD, head);
            if (((sw_tx + 1) & tx_mask) != int'(head)) break;
            rx_service();
            idle(20);
        end
        base = TX_BASE + sw_tx * 2048;
        if (len <= 2048) for (int i = 0; i < len; i++) mem_wb(base + i, fbyte(seq, i));
        reg_wr(12'hC00 + 12'(sw_tx * 4), len);
        if (want_back) begin exp_len.push_back(len); exp_seq.push_back(seq); end
        seq++;
        sw_tx = (sw_tx + 1) & tx_mask;
        reg_wr(R_TX_TAIL, sw_tx);
    endtask

    // Wait until every expected frame is back (or time out).
    task automatic drain(input string tname, input int max_cycles = 400000);
        int t = 0;
        while (exp_len.size() > 0 && t < max_cycles) begin
            rx_service();
            idle(50); t += 60;
        end
        if (exp_len.size() > 0) fail($sformatf("%s: %0d frame(s) never arrived", tname, exp_len.size()));
    endtask

    // Wait for the TX ring to empty, then for the last frame to cross the wire.
    task automatic tx_quiesce();
        logic [31:0] head;
        int t = 0;
        do begin reg_rd(R_TX_HEAD, head); idle(50); t++; end while (int'(head) != sw_tx && t < 5000);
        if (int'(head) != sw_tx) fail("TX ring never emptied");
        idle(2000);                             // > one 1514-byte frame at 1 Gb/s (12.3 us = 615 cycles)
    endtask

    logic [31:0] c0 [6], c1 [6];                // counter snapshots: before / after
    task automatic snap(input bit after);
        logic [31:0] v [6];
        reg_rd(R_C_RXF, v[0]); reg_rd(R_C_DROPF, v[1]); reg_rd(R_C_DROPO, v[2]);
        reg_rd(R_C_BAD, v[3]); reg_rd(R_C_TXF, v[4]); reg_rd(R_C_AXIERR, v[5]);
        for (int i = 0; i < 6; i++) if (after) c1[i] = v[i]; else c0[i] = v[i];
    endtask
    task automatic check_delta(input string tname, input int rxf, input int dropf, input int txf,
                               input int axierr);
        logic [31:0] a [6], b [6];
        a = c0; b = c1;
        if (b[0] - a[0] != rxf)    fail($sformatf("%s: rx_frames +%0d, expected +%0d", tname, b[0]-a[0], rxf));
        if (b[1] - a[1] != dropf)  fail($sformatf("%s: rx_drop_full +%0d, expected +%0d", tname, b[1]-a[1], dropf));
        if (b[2] - a[2] != 0)      fail($sformatf("%s: rx_drop_fifo +%0d", tname, b[2]-a[2]));
        if (b[3] - a[3] != 0)      fail($sformatf("%s: rx_bad +%0d", tname, b[3]-a[3]));
        if (b[4] - a[4] != txf)    fail($sformatf("%s: tx_frames +%0d, expected +%0d", tname, b[4]-a[4], txf));
        if (axierr >= 0 && b[5] - a[5] != axierr)
                                   fail($sformatf("%s: axi_err +%0d, expected +%0d", tname, b[5]-a[5], axierr));
    endtask

    task automatic report(input string tname, input int e0);
        $display("[%0t] %s %s", $time, (errors == e0) ? "PASS" : "FAIL", tname);
    endtask

    // ---------------------------------------------------------------- throughput probes
    bit perf_on = 0;
    realtime rx_t0, rx_t1, tx_t0, tx_t1;
    int rx_n = 0, tx_n = 0;
    longint unsigned rx_bytes = 0, tx_bytes = 0;
    always @(posedge clk) if (perf_on) begin
        if (dut.wr_stat_valid) begin
            if (rx_n == 0) rx_t0 = $realtime; else rx_bytes += dut.wr_stat_len;
            rx_t1 = $realtime; rx_n++;
        end
        if (dut.rd_stat_valid) begin
            if (tx_n == 0) tx_t0 = $realtime; else tx_bytes += 1514;
            tx_t1 = $realtime; tx_n++;
        end
    end

    task automatic perf(input int nframes, input int stall);
        longint unsigned br0, bw0;
        realtime t0;
        int e0 = errors;
        stall_pct = stall;
        setup_rings(4, 4);
        rx_n = 0; tx_n = 0; rx_bytes = 0; tx_bytes = 0;
        br0 = beats_r; bw0 = beats_w; t0 = $realtime;
        perf_on = 1;
        for (int i = 0; i < nframes; i++) begin
            tx_send(1514);
            rx_service();
        end
        drain("T10 perf", 2000000);
        perf_on = 0;
        begin
            real rx_mbps = (rx_bytes * 8.0) / (rx_t1 - rx_t0) * 1000.0;
            real tx_mbps = (tx_bytes * 8.0) / (tx_t1 - tx_t0) * 1000.0;
            real cyc     = ($realtime - t0) / 20.0;
            $display("        T10 full duplex, %0d x 1514 B, AXI stalls %0d %%:", nframes, stall);
            $display("            TX DMA -> MAC : %7.1f Mb/s  (fills the MAC FIFO; can read slightly above line rate)", tx_mbps);
            $display("            MAC -> RX DMA : %7.1f Mb/s", rx_mbps);
            $display("            line-rate ceiling for 1514 B frames: 984.4 Mb/s (preamble + FCS + IFG)");
            $display("            AXI data-bus occupancy at 50 MHz: read %4.1f %%, write %4.1f %%",
                     100.0 * (beats_r - br0) / cyc, 100.0 * (beats_w - bw0) / cyc);
            if (rx_mbps < 950.0) fail($sformatf("T10: RX %0.1f Mb/s is below 950", rx_mbps));
            if (tx_mbps < 950.0) fail($sformatf("T10: TX %0.1f Mb/s is below 950", tx_mbps));
        end
        report($sformatf("T10 throughput (stalls %0d %%)", stall), e0);
    endtask

    // ---------------------------------------------------------------- the tests
    localparam int NSWEEP = 25;
    localparam int SWEEP [NSWEEP] = '{14, 42, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70,
                                      71, 72, 127, 128, 129, 255, 256, 500, 1000, 1513, 1514};
    int t7;
    initial begin
        #(60_000_000);                          // 60 ms of simulated time
        $display("** TIMEOUT");
        fail("global timeout");
        $finish;
    end

    initial begin
        logic [31:0] v;
        int e0;
        for (int i = 0; i < MEM_BYTES / 8; i++) mem[i] = 64'h5A5A_5A5A_5A5A_5A5A;

        repeat (20) @(posedge gtx_clk);
        gtx_rst = 0;
        repeat (20) @(posedge clk);
        rst = 0;
        idle(20);

        // ---- T0 registers
        e0 = errors;
        expect_reg(R_ID, 32'hC2E7_0001, "ID");
        expect_reg(R_RX_LOG2N, 8, "RX_LOG2N reset");
        expect_reg(R_MACCFG, 12, "MAC_CFG reset (ifg 12, MAC off)");
        expect_reg(R_STATUS, 32'h20, "STATUS (speed=1G, rings stopped)");
        reg_wr(R_RX_BASE, 32'h8400_0123);
        expect_reg(R_RX_BASE, 32'h8400_0000, "RX_BASE drops low 11 bits");
        reg_wr(R_RX_LOG2N, 9);
        expect_reg(R_RX_LOG2N, 8, "RX_LOG2N=9 ignored");
        reg_wr(R_MDIO, 32'h6);                  // oe=1, o=1
        idle(4);
        expect_reg(R_MDIO, 32'hE, "MDIO drive 1 reads back 1");
        reg_wr(R_MDIO, 32'h4);                  // oe=1, o=0
        idle(4);
        expect_reg(R_MDIO, 32'h4, "MDIO drive 0 reads back 0");
        reg_wr(R_MDIO, 32'h0);                  // released: pull-up
        idle(4);
        expect_reg(R_MDIO, 32'h8, "MDIO released reads pull-up");
        reg_wr(R_PHY, 1);
        if (phy_rst_n !== 1'b0) fail("PHY_CTRL=1 should assert phy_rst_n low");
        reg_wr(R_PHY, 0);
        if (phy_rst_n !== 1'b1) fail("PHY_CTRL=0 should release phy_rst_n");
        reg_wr(R_MACCFG, 32'h30C);              // MAC rx_en | tx_en, ifg 12
        report("T0 registers / MDIO / PHY reset", e0);

        // ---- T1 one frame
        e0 = errors;
        setup_rings(3, 3);
        snap(0);
        tx_send(64);
        drain("T1");
        tx_quiesce();
        snap(1);
        check_delta("T1", 1, 0, 1, 0);
        report("T1 single 64-byte frame", e0);

        // ---- T2 length sweep, rings of 8: wrap three times
        e0 = errors;
        setup_rings(3, 3);
        snap(0);
        for (int i = 0; i < NSWEEP; i++) begin tx_send(SWEEP[i]); rx_service(); end
        drain("T2");
        tx_quiesce();
        snap(1);
        check_delta("T2", NSWEEP, 0, NSWEEP, 0);
        report("T2 length sweep 14..1514, ring wrap", e0);

        // ---- T3 tiny rings + heavy stalls
        e0 = errors;
        allow_drops = 1;
        stall_pct = 60;
        setup_rings(1, 1);                      // N = 2: one usable slot each way
        snap(0); tb_skipped = 0;
        for (int i = 0; i < 12; i++) begin tx_send($urandom_range(60, 1514)); rx_service(); end
        tx_quiesce(); rx_service();
        tb_skipped += exp_len.size();           // dropped at the end of the burst
        exp_len.delete(); exp_seq.delete();
        snap(1);
        if (c1[1] - c0[1] != tb_skipped) fail($sformatf("T3a: %0d frames missing, drop counter +%0d", tb_skipped, c1[1]-c0[1]));
        $display("        T3a: %0d of 12 frames dropped (ring full) = drop counter", tb_skipped);
        stall_pct = 85;
        setup_rings(2, 4);
        snap(0); tb_skipped = 0;
        for (int i = 0; i < 20; i++) begin tx_send($urandom_range(14, 1514)); rx_service(); end
        tx_quiesce(); rx_service();
        tb_skipped += exp_len.size();           // dropped at the end of the burst
        exp_len.delete(); exp_seq.delete();
        snap(1);
        if (c1[1] - c0[1] != tb_skipped) fail($sformatf("T3b: %0d frames missing, drop counter +%0d", tb_skipped, c1[1]-c0[1]));
        $display("        T3b: %0d of 20 frames dropped (ring full) = drop counter", tb_skipped);
        stall_pct = 0;
        allow_drops = 0;
        exp_len.delete(); exp_seq.delete();
        report("T3 N=2 rings @60% stalls, N=4/16 @85% stalls", e0);

        // ---- T4 RX ring full
        e0 = errors;
        setup_rings(3, 4);                      // RX: 7 usable slots
        snap(0);
        rx_hold = 1;
        for (int i = 0; i < 10; i++) tx_send(200);
        tx_quiesce();
        reg_rd(R_RX_HEAD, v);
        if (v != 7) fail($sformatf("T4: RX_HEAD = %0d with the ring full, expected 7", v));
        snap(1);
        check_delta("T4 (full)", 7, 3, 10, 0);
        repeat (3) begin void'(exp_len.pop_back()); void'(exp_seq.pop_back()); end
        rx_hold = 0;
        drain("T4 backlog");
        for (int i = 0; i < 5; i++) tx_send(300);
        drain("T4 recovery");
        report("T4 RX ring full: 7 kept, 3 dropped + counted, recovery", e0);

        // ---- T5 invalid TX lengths are skipped
        e0 = errors;
        setup_rings(3, 3);
        snap(0);
        tx_send(100);
        tx_send(0,    0);                       // TX_LEN = 0
        tx_send(150);
        tx_send(3000, 0);                       // TX_LEN > 2048
        tx_send(200);
        drain("T5");
        tx_quiesce();
        snap(1);
        check_delta("T5", 3, 0, 3, 2);
        reg_rd(R_TX_HEAD, v);
        if (int'(v) != sw_tx) fail($sformatf("T5: TX_HEAD %0d != TX_TAIL %0d", v, sw_tx));
        report("T5 bad TX lengths skipped and counted", e0);

        // ---- T6 RX disabled
        e0 = errors;
        setup_rings(3, 3);
        reg_wr(R_CTRL, 32'h2);                  // TX only
        snap(0);
        tx_send(100, 0);
        tx_send(100, 0);
        tx_quiesce();
        snap(1);
        check_delta("T6", 0, 0, 2, 0);
        expect_reg(R_RX_HEAD, 0, "T6 RX_HEAD unchanged");
        reg_wr(R_CTRL, 32'h3);
        tx_send(120);
        drain("T6 re-enable");
        report("T6 RX disabled: frames drained, not counted", e0);

        // ---- T7 interrupts
        e0 = errors;
        setup_rings(3, 3);
        reg_wr(R_IRQ_ST, 32'hF);
        reg_wr(R_IRQ_EN, 32'h1);                // rx_done
        idle(2);
        if (irq !== 1'b0) fail("T7: irq high after clearing");
        tx_send(80);
        t7 = 0;
        while (irq !== 1'b1 && t7 < 20000) begin @(negedge clk); t7++; end
        if (irq !== 1'b1) fail("T7: irq never rose on rx_done");
        reg_rd(R_IRQ_ST, v);
        if ((v & 32'h3) != 32'h3) fail($sformatf("T7: IRQ_STATUS = %h, expected bits 0 and 1 set", v));
        drain("T7");
        reg_wr(R_IRQ_ST, 32'hF);
        idle(2);
        if (irq !== 1'b0) fail("T7: irq still high after W1C");
        expect_reg(R_IRQ_ST, 0, "T7 IRQ_STATUS after W1C");
        reg_wr(R_IRQ_EN, 0);
        report("T7 IRQ raise and W1C clear", e0);

        // ---- T8 AXI error (RX ring outside memory -> SLVERR)
        e0 = errors;
        setup_rings(3, 3, 32'h9000_0000);
        reg_wr(R_IRQ_ST, 32'hF);
        snap(0);
        tx_send(100, 0);
        tx_quiesce();
        snap(1);
        if (c1[5] - c0[5] < 1) fail("T8: axi_err did not count the SLVERR");
        reg_rd(R_STATUS, v);
        if (!v[2]) fail("T8: STATUS.axi_err_seen not set");
        reg_rd(R_IRQ_ST, v);
        if (!v[3]) fail("T8: IRQ_STATUS bit 3 not set");
        reg_wr(R_IRQ_ST, 32'hF);
        report("T8 AXI SLVERR -> axi_err counter, STATUS, IRQ", e0);

        // ---- T9 soft reset
        e0 = errors;
        setup_rings(3, 3);
        for (int i = 0; i < 3; i++) tx_send(100);
        drain("T9");
        tx_quiesce();
        reg_wr(R_CTRL, 32'h4);
        expect_reg(R_RX_HEAD, 0, "T9 RX_HEAD"); expect_reg(R_RX_TAIL, 0, "T9 RX_TAIL");
        expect_reg(R_TX_HEAD, 0, "T9 TX_HEAD"); expect_reg(R_TX_TAIL, 0, "T9 TX_TAIL");
        report("T9 soft reset clears ring indices", e0);

        // ---- T10 full-duplex throughput
        perf(100, 0);
        perf(100, 50);

        $display("");
        $display("==== %s: %0d error(s), %0d frames received ====", errors ? "FAILED" : "ALL PASSED", errors, rx_got);
        $finish;
    end

endmodule
