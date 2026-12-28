// =============================================================================
// tb_axi_apb_bridge.sv -- unit test bench for axi_apb_bridge + apb_decoder +
// apb_checker (docs/APB_PERIPHERAL_MIGRATION_PLAN.md §8.2).
//
//   AXI master (one writer + one reader thread, random channel delays and
//   B/R back-pressure) -> axi_apb_bridge -> apb_decoder -> 7 APB slave models
//   (slot 7 is a hole). Each slave: 64 x 32-bit registers at 0x2000_0i00,
//   random 0..5 wait states, PSLVERR on offset 0xFC.
//
// Scoreboard: the bridge is single-outstanding, so the APB transfers between
// two AXI transaction completions belong to the transaction that completed.
// For each one the reference model predicts the exact APB transfer list
// (address, direction, data, strobes), the read data, and BRESP/RRESP, and
// compares; the reference memory is then updated.
//
// Run:  tests/unit/apb/run.sh  (Verilator; +seed=N +ntxn=N; +define+APB_PREADY_WDOG)
// =============================================================================


module tb_axi_apb_bridge;

    localparam int IDW   = 6;
    localparam int NSLV  = 8;
    localparam logic [31:0] BASE_ADDR = 32'h2000_0000;

    logic clk = 0, rst = 1;
    always #5 clk = ~clk;

    // ---------------------------------------------------------------- AXI
    logic            awvalid = 0, awready;  logic [31:0] awaddr = 0; logic [IDW-1:0] awid = 0;
    logic [7:0]      awlen = 0;  logic [2:0] awsize = 0; logic [1:0] awburst = 1; logic [2:0] awprot = 0;
    logic            wvalid = 0, wready;    logic [63:0] wdata = 0;  logic [7:0] wstrb = 0; logic wlast = 0;
    logic            bvalid, bready;        logic [1:0] bresp;       logic [IDW-1:0] bid;
    logic            arvalid = 0, arready;  logic [31:0] araddr = 0; logic [IDW-1:0] arid = 0;
    logic [7:0]      arlen = 0;  logic [2:0] arsize = 0; logic [1:0] arburst = 1; logic [2:0] arprot = 0;
    logic            rvalid, rready;        logic [63:0] rdata;      logic [IDW-1:0] rid;
    logic            rlast;                 logic [1:0] rresp;

    // ---------------------------------------------------------------- APB
    logic        psel, penable, pwrite, pready, pslverr;
    logic [31:0] paddr, pwdata, prdata;
    logic [3:0]  pstrb;
    logic [2:0]  pprot;
    logic [NSLV-1:0] s_psel, s_pready, s_pslverr;
    logic [31:0]     s_prdata [NSLV];

    // 64-bit read window: slot 6, offsets 0x00..0x1F (as SPI2's burst window on the SoC).
    localparam logic [31:0] WBASE = 32'h2000_0600, WMASK = 32'hFFFF_FFE0;
    axi_apb_bridge #(.ID_WIDTH(IDW), .APB_WDOG_CYCLES(64), .WIDE_RD_BASE(WBASE),
                     .WIDE_RD_MASK(WMASK)) dut (.*);

    localparam logic [31:0] DBASE [NSLV] = '{32'h2000_0000, 32'h2000_0100, 32'h2000_0200,
                                             32'h2000_0300, 32'h2000_0400, 32'h2000_0500,
                                             32'h2000_0600, 32'h2000_0700};
    localparam logic [31:0] DMASK [NSLV] = '{32'hFFFF_FF00, 32'hFFFF_FF00, 32'hFFFF_FF00,
                                             32'hFFFF_FF00, 32'hFFFF_FF00, 32'hFFFF_FF00,
                                             32'hFFFF_FF00, 32'h0000_0000};   // slot 7: hole

    apb_decoder #(.N_SLV(NSLV), .BASE(DBASE), .MASK(DMASK)) dec (
        .psel_i(psel), .paddr_i(paddr), .prdata_o(prdata), .pready_o(pready), .pslverr_o(pslverr),
        .psel_o(s_psel), .prdata_i(s_prdata), .pready_i(s_pready), .pslverr_i(s_pslverr));

`ifdef APB_PREADY_WDOG
    wire wdog_abort = dut.wdog_fire;
`else
    wire wdog_abort = 1'b0;
`endif
    apb_checker #(.NAME("bridge")) chk_m (.clk, .rst, .psel, .penable, .pwrite, .paddr, .pwdata,
        .pstrb, .pprot, .pready, .pslverr, .abort(wdog_abort));

    // ---------------------------------------------------------------- slaves
    logic [31:0] regs [NSLV][64];
    int          wait_left [NSLV];
    bit          stuck = 0;                 // slot 6 never answers (watchdog test)
    int          max_wait = 5;

    for (genvar g = 0; g < NSLV; g++) begin : g_slv
        apb_checker #(.NAME($sformatf("slv%0d", g))) chk_s (.clk, .rst, .psel(s_psel[g]), .penable(penable && s_psel[g]),
            .pwrite, .paddr, .pwdata, .pstrb, .pprot, .pready(s_pready[g]), .pslverr(s_pslverr[g]),
            .abort(wdog_abort));
        wire [5:0] widx  = paddr[7:2];
        wire       errad = (widx == 6'h3F);
        assign s_pready[g]  = s_psel[g] && penable && wait_left[g] == 0 && !(stuck && g == 6);
        assign s_pslverr[g] = s_pready[g] && errad;
        assign s_prdata[g]  = s_pready[g] ? regs[g][widx] : 32'hDEAD_BEEF;   // junk when not ready
        always @(posedge clk) begin
            if (s_psel[g] && !penable) wait_left[g] <= $urandom_range(max_wait, 0);
            else if (s_psel[g] && penable && wait_left[g] > 0) wait_left[g] <= wait_left[g] - 1;
            if (s_pready[g] && pwrite && !errad)
                for (int b = 0; b < 4; b++)
                    if (pstrb[b]) regs[g][widx][8*b +: 8] <= pwdata[8*b +: 8];
        end
    end

    // ---------------------------------------------------------------- APB log
    typedef struct packed { logic wr; logic [31:0] addr; logic [31:0] data; logic [3:0] strb; } xfer_t;
    xfer_t apb_log [$];
    always @(posedge clk)
        if (!rst && psel && penable && pready)
            apb_log.push_back(xfer_t'{pwrite, paddr, pwrite ? pwdata : 32'h0, pwrite ? pstrb : 4'h0});

    // ---------------------------------------------------------------- reference
    logic [31:0] ref_mem [NSLV][64];
    int n_wide = 0;
    int errors = 0, n_txn = 0, n_xfer = 0, n_wr = 0, n_rd = 0, n_err_resp = 0, n_split = 0, n_burst = 0;

    function automatic int slot_of(logic [31:0] a);
        if (a[31:12] != 20'h20000 || a[11] != 1'b0) return -1;
        return (a[10:8] == 3'd7) ? -1 : int'(a[10:8]);
    endfunction
    function automatic bit err_of(logic [31:0] a);
        return slot_of(a) < 0 || a[7:2] == 6'h3F;
    endfunction
    function automatic logic [31:0] next_addr(logic [31:0] a, logic [2:0] sz, logic [1:0] bu);
        logic [31:0] nb = 32'd1 << sz;
        return (bu == 2'b00) ? a : ((a & ~(nb - 32'd1)) + nb);
    endfunction

    task automatic fail(string msg);
        errors++;
        $display("[%0t] SCOREBOARD ERROR (txn %0d): %s", $time, n_txn, msg);
        if (errors > 20) begin $display("too many errors"); $finish; end
    endtask

    task automatic expect_xfer(xfer_t e);
        xfer_t a;
        if (apb_log.size() == 0) begin
            fail($sformatf("missing APB %s @%h", e.wr ? "write" : "read", e.addr)); return;
        end
        a = apb_log.pop_front();
        n_xfer++;
        if (a !== e)
            fail($sformatf("APB xfer mismatch: got wr=%b a=%h d=%h s=%b, exp wr=%b a=%h d=%h s=%b",
                           a.wr, a.addr, a.data, a.strb, e.wr, e.addr, e.data, e.strb));
    endtask

    // ---- passive AXI monitor + scoreboard ----
    logic [31:0] m_addr; logic [7:0] m_len; logic [2:0] m_sz; logic [1:0] m_bu; logic [IDW-1:0] m_id;
    logic [63:0] m_wd [$]; logic [7:0] m_ws [$]; int m_rbeat;
    bit sb_off = 0;                                     // directed reset/watchdog tests

    // Scoreboard bodies live in automatic tasks (block-local automatics in a static
    // always block are not portable to VCS).
    task automatic sb_write();
        logic [31:0] a = m_addr; bit err = 0;
        if (m_wd.size() != int'(m_len) + 1)
            fail($sformatf("%0d W beats for AWLEN %0d", m_wd.size(), m_len));
        if (bid !== m_id) fail("BID mismatch");
        for (int b = 0; b < m_wd.size(); b++) begin
            for (int h = 0; h < 2; h++) begin
                logic [3:0] st = m_ws[b][4*h +: 4];
                logic [31:0] wa = {a[31:3], h[0], 2'b00};
                if (st != 0) begin
                    expect_xfer(xfer_t'{1'b1, wa, m_wd[b][32*h +: 32], st});
                    if (err_of(wa)) err = 1;
                    else for (int k = 0; k < 4; k++)
                        if (st[k]) ref_mem[slot_of(wa)][wa[7:2]][8*k +: 8] = m_wd[b][32*h + 8*k +: 8];
                end
            end
            a = next_addr(a, m_sz, m_bu);
        end
        if (m_ws.size() > 0 && m_ws[0][3:0] != 0 && m_ws[0][7:4] != 0) n_split++;
        if (m_len != 0) n_burst++;
        if (bresp !== (err ? 2'b10 : 2'b00)) fail($sformatf("BRESP %b, expected %b", bresp, err ? 2'b10 : 2'b00));
        if (err) n_err_resp++;
        if (apb_log.size() != 0) fail($sformatf("%0d extra APB transfers after write", apb_log.size()));
        apb_log.delete();
        n_txn++; n_wr++;
    endtask

    task automatic sb_read();
        logic [31:0] ra = {m_addr[31:2], 2'b00};
        bit err = err_of(ra);
        if (((m_addr & WMASK) == WBASE) && !m_addr[2]) begin        // 64-bit window: lo, hi
            logic [31:0] ha = {m_addr[31:3], 3'b100};
            logic [63:0] exp = {ref_mem[slot_of(ha)][ha[7:2]], ref_mem[slot_of(ra)][ra[7:2]]};
            expect_xfer(xfer_t'{1'b0, ra, 32'h0, 4'h0});
            expect_xfer(xfer_t'{1'b0, ha, 32'h0, 4'h0});
            n_wide++;
            if (rresp !== 2'b00) fail($sformatf("RRESP %b on wide read @%h", rresp, ra));
            if (rdata !== exp) fail($sformatf("wide RDATA %h, expected %h @%h", rdata, exp, ra));
            if (rid !== m_id) fail("RID mismatch");
            if (rlast !== (m_rbeat == int'(m_len))) fail("RLAST wrong on wide read");
            m_addr = next_addr(m_addr, m_sz, m_bu);
            if (m_rbeat == int'(m_len)) begin
                if (apb_log.size() != 0) fail($sformatf("%0d extra APB transfers after read", apb_log.size()));
                apb_log.delete(); n_txn++; n_rd++;
                if (m_len != 0) n_burst++;
            end
            m_rbeat++;
            return;
        end
        expect_xfer(xfer_t'{1'b0, ra, 32'h0, 4'h0});
        if (rid !== m_id) fail("RID mismatch");
        if (rlast !== (m_rbeat == int'(m_len))) fail($sformatf("RLAST=%b on beat %0d of %0d", rlast, m_rbeat, m_len));
        if (rresp !== (err ? 2'b10 : 2'b00)) fail($sformatf("RRESP %b, expected %b @%h", rresp, err ? 2'b10 : 2'b00, ra));
        if (!err && rdata !== {2{ref_mem[slot_of(ra)][ra[7:2]]}})
            fail($sformatf("RDATA %h, expected %h @%h", rdata, {2{ref_mem[slot_of(ra)][ra[7:2]]}}, ra));
        if (err) n_err_resp++;
        m_addr = next_addr(m_addr, m_sz, m_bu);
        if (m_rbeat == int'(m_len)) begin
            if (apb_log.size() != 0) fail($sformatf("%0d extra APB transfers after read", apb_log.size()));
            apb_log.delete();
            n_txn++; n_rd++;
            if (m_len != 0) n_burst++;
        end
        m_rbeat++;

    endtask

    always @(posedge clk) if (!rst && !sb_off) begin
        if (awvalid && awready) begin
            m_addr = awaddr; m_len = awlen; m_sz = awsize; m_bu = awburst; m_id = awid;
            m_wd.delete(); m_ws.delete();
        end else if (arvalid && arready) begin
            m_addr = araddr; m_len = arlen; m_sz = arsize; m_bu = arburst; m_id = arid; m_rbeat = 0;
        end
        if (wvalid && wready) begin m_wd.push_back(wdata); m_ws.push_back(wstrb); end
        if (bvalid && bready) sb_write();
        if (rvalid && rready) sb_read();
    end

    // ---------------------------------------------------------------- driver
    // Handshakes are captured on the edge (NBA, pre-update values) and the
    // driver acts 1 ns after it, so it never races the DUT's flops.
    logic aw_hs, w_hs, ar_hs, b_hs, r_hs; logic [63:0] r_data_q; logic [1:0] r_resp_q, b_resp_q;
    always @(posedge clk) begin
        aw_hs <= awvalid && awready;  w_hs <= wvalid && wready;  ar_hs <= arvalid && arready;
        b_hs  <= bvalid && bready;    r_hs <= rvalid && rready;
        r_data_q <= rdata; r_resp_q <= rresp; b_resp_q <= bresp;
    end
    task automatic tick(); @(posedge clk); #1; endtask
    int bp_pct = 30;                                    // B/R back-pressure, percent
    always @(posedge clk) begin
        bready <= ($urandom_range(99, 0) >= bp_pct);
        rready <= ($urandom_range(99, 0) >= bp_pct);
    end

    function automatic logic [7:0] lanes(logic [31:0] a, logic [2:0] sz);
        logic [31:0] nb = 32'd1 << sz;
        logic [31:0] lo = a & 32'h7, hi = ((a & ~(nb - 1)) & 32'h7) + nb - 1;
        logic [7:0] m = 0;
        for (int i = 0; i < 8; i++) if (i >= lo && i <= hi) m[i] = 1;
        return m;
    endfunction

    task automatic rand_req(output logic [31:0] a, output logic [7:0] len, output logic [2:0] sz,
                            output logic [1:0] bu);
        int slot = ($urandom_range(19, 0) == 0) ? 7 : $urandom_range(6, 0);
        a  = BASE_ADDR | (slot << 8) | ($urandom_range(255, 0));
        len = ($urandom_range(3, 0) == 0) ? $urandom_range(7, 1) : 0;
        bu = ($urandom_range(9, 0) == 0) ? 2'b00 : 2'b01;
        if ($urandom_range(4, 0) == 0) begin           // core / debug style: SIZE=3, real word in addr[2]
            sz = 3'd3; a[1:0] = 0;
        end else begin
            sz = $urandom_range(3, 0);
            a  = a & ~((32'd1 << sz) - 1);
        end
    endtask

    task automatic axi_write(logic [31:0] a, logic [7:0] len, logic [2:0] sz, logic [1:0] bu,
                             int sparse = 0);
        logic [31:0] ba = a;
        fork
            begin
                repeat ($urandom_range(3, 0)) tick();
                awaddr <= a; awlen <= len; awsize <= sz; awburst <= bu; awid <= $urandom; awprot <= $urandom;
                awvalid <= 1;
                do tick(); while (!aw_hs);
                awvalid <= 0;
            end
            begin
                for (int b = 0; b <= len; b++) begin
                    logic [7:0] m = lanes(ba, sz);
                    if (sparse) m &= $urandom;
                    if (bu != 2'b00 || b == 0) ; // lanes follow the beat address
                    repeat ($urandom_range(2, 0)) tick();
                    wdata <= {$urandom, $urandom}; wstrb <= m; wlast <= (b == len);
                    wvalid <= 1;
                    do tick(); while (!w_hs);
                    wvalid <= 0;
                    ba = next_addr(ba, sz, bu);
                end
            end
        join
        do tick(); while (!b_hs);
    endtask

    task automatic axi_read(logic [31:0] a, logic [7:0] len, logic [2:0] sz, logic [1:0] bu);
        int got = 0;
        repeat ($urandom_range(3, 0)) tick();
        araddr <= a; arlen <= len; arsize <= sz; arburst <= bu; arid <= $urandom; arprot <= $urandom;
        arvalid <= 1;
        do tick(); while (!ar_hs);
        arvalid <= 0;
        while (got <= len) begin
            tick();
            if (r_hs) got++;
        end
    endtask

    // ---------------------------------------------------------------- directed
    task automatic wr1(logic [31:0] a, logic [63:0] d, logic [7:0] s, logic [2:0] sz = 3);
        fork
            begin awaddr <= a; awlen <= 0; awsize <= sz; awburst <= 1; awvalid <= 1;
                  do tick(); while (!aw_hs); awvalid <= 0; end
            begin wdata <= d; wstrb <= s; wlast <= 1; wvalid <= 1;
                  do tick(); while (!w_hs); wvalid <= 0; end
        join
        do tick(); while (!b_hs);
    endtask

    task automatic rd1(logic [31:0] a, output logic [63:0] d, output logic [1:0] r);
        araddr <= a; arlen <= 0; arsize <= 3; arburst <= 1; arvalid <= 1;
        do tick(); while (!ar_hs); arvalid <= 0;
        do tick(); while (!r_hs);
        d = r_data_q; r = r_resp_q;
    endtask

    task automatic directed();
        logic [63:0] d; logic [1:0] r;
        $display("--- directed");
        // 1. every width at every offset of a slot (sizes 0..3, offsets 0..7)
        for (int sz = 0; sz < 4; sz++)
            for (int off = 0; off < 8; off += (1 << sz)) begin
                axi_write(32'h2000_0040 + off, 0, sz, 1);
                axi_read (32'h2000_0040 + off, 0, sz, 1);
            end
        // 2. 8-byte write -> two transfers, low word first
        axi_write(32'h2000_0108, 0, 3, 1);
        // 3. write burst len=3 -> every beat written (wb_axi_slave wrote only beat 0)
        axi_write(32'h2000_0200, 3, 2, 1);
        axi_write(32'h2000_0210, 3, 3, 1);
        // 4. read burst
        axi_read (32'h2000_0200, 3, 2, 1);
        axi_read (32'h2000_0210, 3, 3, 1);
        // 5. AW and AR in the same cycle: the write wins, the read follows
        fork axi_write(32'h2000_0300, 0, 2, 1); axi_read(32'h2000_0300, 0, 2, 1); join
        // 8. PSLVERR on a middle beat: write burst over 0xF8..0x100 hits 0xFC
        axi_write(32'h2000_00F8, 3, 2, 1);
        axi_read (32'h2000_00F4, 3, 2, 1);
        // 9. hole: SLVERR, no hang
        axi_write(32'h2000_0704, 0, 2, 1);
        axi_read (32'h2000_0704, 0, 2, 1);
        axi_read (32'h2000_0FF8, 0, 3, 1);
        // core style: SIZE=3 at +4 with WSTRB F0 -> ONE transfer at +4, nothing at +0 / +8
        wr1(32'h2000_0504, 64'hCAFEF00D_00000000, 8'hF0);
        rd1(32'h2000_0504, d, r);
        if (d !== 64'hCAFEF00D_CAFEF00D || r !== 0) fail($sformatf("core-style +4 read %h", d));
        // byte store at +5 (lane 5)
        wr1(32'h2000_0504, 64'h0000_AB00_0000_0000, 8'h20);
        // 64-bit read window: two APB reads, one 64-bit beat
        axi_write(32'h2000_0600, 0, 3, 1);
        axi_read (32'h2000_0600, 0, 3, 1);
        axi_read (32'h2000_0604, 0, 2, 1);     // addr[2]=1 inside the window: single read
        // 7. long back-pressure
        bp_pct = 95;
        repeat (20) begin logic [31:0] a; logic [7:0] l; logic [2:0] s; logic [1:0] b;
            rand_req(a, l, s, b); if ($urandom_range(1,0)) axi_write(a, l, s, b); else axi_read(a, l, s, b); end
        bp_pct = 30;
    endtask

    task automatic reset_midway();
        // 10. reset in the middle of an APB access: back to IDLE, then normal traffic
        $display("--- reset mid-transfer");
        sb_off = 1; max_wait = 0; stuck = 1;
        fork
            begin awaddr <= 32'h2000_0600; awlen <= 0; awsize <= 2; awburst <= 1; awvalid <= 1;
                  wdata <= 64'h1; wstrb <= 8'h0F; wlast <= 1; wvalid <= 1; end
            begin wait (penable === 1'b1); repeat (3) tick(); end
        join
        rst <= 1; awvalid <= 0; wvalid <= 0; arvalid <= 0;
        repeat (3) tick();
        rst <= 0; stuck = 0; max_wait = 5;
        tick();
        if (!awready || psel || penable || bvalid || rvalid) fail("not IDLE after reset");
        apb_log.delete();
        foreach (regs[i, j]) ref_mem[i][j] = regs[i][j];
        sb_off = 0;
    endtask

    task automatic watchdog();
`ifdef APB_PREADY_WDOG
        logic [1:0] r; logic [63:0] d;
        $display("--- watchdog");
        sb_off = 1; stuck = 1;
        wr1(32'h2000_0610, 64'h55, 8'h0F, 2);
        if (b_resp_q !== 2'b10) fail("watchdog write did not return SLVERR");
        rd1(32'h2000_0610, d, r);
        if (r !== 2'b10) fail("watchdog read did not return SLVERR");
        stuck = 0;
        tick(); apb_log.delete(); sb_off = 0;
`endif
    endtask

    // ---------------------------------------------------------------- main
    int seed = 1, ntxn = 10000;
    bit running = 0;

    // Hang detector: no AXI handshake on any channel for 5000 cycles.
    int idle_cyc = 0;
    always @(posedge clk) begin
        if (rst || (awvalid && awready) || (wvalid && wready) || (bvalid && bready) ||
            (arvalid && arready) || (rvalid && rready)) idle_cyc <= 0;
        else idle_cyc <= idle_cyc + 1;
        if (idle_cyc == 5000) begin
            $display("TB_AXI_APB_BRIDGE: FAIL, bridge hung (txn %0d, seed %0d) state=%0d psel=%b pen=%b paddr=%h awv=%b wv=%b arv=%b",
                     n_txn, seed, dut.state, psel, penable, paddr, awvalid, wvalid, arvalid);
            $finish;
        end
    end
    initial begin
        void'($value$plusargs("seed=%d", seed));
        void'($value$plusargs("ntxn=%d", ntxn));
        void'($urandom(seed));
        foreach (regs[i, j]) begin regs[i][j] = 0; ref_mem[i][j] = 0; end
        foreach (wait_left[i]) wait_left[i] = 0;
        bready = 1; rready = 1;
        repeat (5) tick();
        rst <= 0;
        repeat (2) tick();

        directed();
        reset_midway();
        watchdog();

        $display("--- random: %0d transactions, seed %0d", ntxn, seed);
        running = 1;
        fork
            begin : writer
                while (n_txn < ntxn) begin logic [31:0] a; logic [7:0] l; logic [2:0] s; logic [1:0] b;
                    rand_req(a, l, s, b); axi_write(a, l, s, b, $urandom_range(4, 0) == 0); end
            end
            begin : reader
                while (n_txn < ntxn) begin logic [31:0] a; logic [7:0] l; logic [2:0] s; logic [1:0] b;
                    rand_req(a, l, s, b); axi_read(a, l, s, b); end
            end
        join
        running = 0;
        repeat (20) tick();

        $display("txn=%0d (wr %0d rd %0d) apb_xfers=%0d split_writes=%0d bursts=%0d err_resps=%0d wide_reads=%0d",
                 n_txn, n_wr, n_rd, n_xfer, n_split, n_burst, n_err_resp, n_wide);
        if (n_wide == 0) fail("no 64-bit window read was exercised");
        if (errors == 0) $display("TB_AXI_APB_BRIDGE: PASS (seed %0d)", seed);
        else             $display("TB_AXI_APB_BRIDGE: FAIL, %0d errors (seed %0d)", errors, seed);
        $finish;
    end

endmodule
