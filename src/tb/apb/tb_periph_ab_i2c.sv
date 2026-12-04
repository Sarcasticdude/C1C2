// =============================================================================
// tb_periph_ab_i2c.sv -- A/B bench for the I2C master (APB4_NATIVE_PLAN.md N2, §0.1 S3).
// A = apb2wb_classic (DW=8) + i2c_master_top (Wishbone debug path)
// B = i2c_master_apb (native APB4)
// Both sides run the same random transaction list, each transfer STARTING on a fixed cycle grid
// (PER cycles) so the cores see the same history. Compared: read data of every transfer, and the
// sequence of SCL/SDA output changes (timing-free). Open-drain pins with pull-ups, no slave.
// +define+AB_MUTANT: side B writes the second-lowest byte lane instead (must be detected).
// =============================================================================
`timescale 1ns/1ps
module tb_periph_ab_i2c;
    localparam int PER = 24;
    logic clk = 0, rst_n = 0;
    always #5 clk = ~clk;
    int unsigned seed = 1, ntxn = 2000;
    typedef struct { bit wr; logic [4:0] off; logic [3:0] strb; logic [31:0] wdata; } txn_t;
    txn_t q[$];
    logic [31:0] rdA[$], rdB[$];
    logic [3:0]  trA[$], trB[$];

`define I2C_PADS(P) \
    logic P``_scl_o, P``_scl_oen, P``_sda_o, P``_sda_oen, P``_irq; \
    wire  P``_scl_i = P``_scl_oen ? 1'b1 : P``_scl_o; \
    wire  P``_sda_i = P``_sda_oen ? 1'b1 : P``_sda_o;
    `I2C_PADS(a)
    `I2C_PADS(b)

    // side A
    logic a_psel, a_pen, a_pwr, a_rdy, a_err; logic [31:0] a_paddr, a_pwdata, a_prdata; logic [3:0] a_pstrb;
    logic [2:0] a_wadr; logic [7:0] a_wdo, a_wdi; logic a_wwe, a_wcyc, a_wstb, a_wack;
    apb2wb_classic #(.DW(8), .ADR_LO(2), .ADR_W(3)) a_ad (
        .psel(a_psel), .penable(a_pen), .pwrite(a_pwr), .paddr(a_paddr), .pwdata(a_pwdata), .pstrb(a_pstrb),
        .prdata(a_prdata), .pready(a_rdy), .pslverr(a_err), .wb_adr(a_wadr), .wb_dat_o(a_wdo),
        .wb_dat_i(a_wdi), .wb_sel(), .wb_we(a_wwe), .wb_cyc(a_wcyc), .wb_stb(a_wstb), .wb_ack(a_wack), .wb_err(1'b0));
    i2c_master_top a_dut (.wb_clk_i(clk), .wb_rst_i(1'b0), .arst_i(rst_n), .wb_adr_i(a_wadr), .wb_dat_i(a_wdo),
        .wb_dat_o(a_wdi), .wb_we_i(a_wwe), .wb_stb_i(a_wstb), .wb_cyc_i(a_wcyc), .wb_ack_o(a_wack), .wb_inta_o(a_irq),
        .scl_pad_i(a_scl_i), .scl_pad_o(a_scl_o), .scl_padoen_o(a_scl_oen),
        .sda_pad_i(a_sda_i), .sda_pad_o(a_sda_o), .sda_padoen_o(a_sda_oen));
    // side B
    logic b_psel, b_pen, b_pwr, b_rdy, b_err; logic [31:0] b_paddr, b_pwdata, b_prdata; logic [3:0] b_pstrb;
`ifdef AB_MUTANT
    wire [31:0] b_pwdata_dut = {b_pwdata[31:16], b_pwdata[7:0], b_pwdata[15:8]};
`else
    wire [31:0] b_pwdata_dut = b_pwdata;
`endif
    i2c_master_apb b_dut (.pclk(clk), .rst(1'b0), .arst_i(rst_n), .psel(b_psel), .penable(b_pen), .pwrite(b_pwr),
        .paddr(b_paddr[4:2]), .pwdata(b_pwdata_dut), .pstrb(b_pstrb), .prdata(b_prdata), .pready(b_rdy),
        .pslverr(b_err), .wb_inta_o(b_irq),
        .scl_pad_i(b_scl_i), .scl_pad_o(b_scl_o), .scl_padoen_o(b_scl_oen),
        .sda_pad_i(b_sda_i), .sda_pad_o(b_sda_o), .sda_padoen_o(b_sda_oen));

    // pin-change traces
    logic [3:0] lastA = 'x, lastB = 'x;
    always @(posedge clk) begin
        logic [3:0] nA, nB;
        nA = {a_scl_oen, a_scl_o, a_sda_oen, a_sda_o}; nB = {b_scl_oen, b_scl_o, b_sda_oen, b_sda_o};
        if (rst_n && nA !== lastA) begin trA.push_back(nA); lastA = nA; end
        if (rst_n && nB !== lastB) begin trB.push_back(nB); lastB = nB; end
    end

`define APB_SIDE(P, RD) \
    task automatic run_``P(); \
        P``_psel = 0; P``_pen = 0; P``_pwr = 0; P``_paddr = 0; P``_pwdata = 0; P``_pstrb = 0; \
        wait (rst_n); repeat (4) @(posedge clk); \
        foreach (q[i]) begin \
            int t0 = 0; \
            @(posedge clk); #1; P``_psel <= 1; P``_pen <= 0; P``_pwr <= q[i].wr; P``_paddr <= {27'h0, q[i].off}; \
            P``_pwdata <= q[i].wdata; P``_pstrb <= q[i].wr ? q[i].strb : 4'h0; \
            @(posedge clk); #1; P``_pen <= 1; t0 = 1; \
            /* sample PREADY/PRDATA mid-cycle: the transfer completes at the next edge */ \
            do begin @(negedge clk); t0++; end while (!P``_rdy && t0 < PER - 2); \
            if (!P``_rdy) $fatal(1, "side %s: no PREADY", `"P`"); \
            RD.push_back(q[i].wr ? 32'h0 : P``_prdata); \
            @(posedge clk); #1; P``_psel <= 0; P``_pen <= 0; \
            repeat (PER - t0 - 1) @(posedge clk); \
        end \
    endtask
    `APB_SIDE(a, rdA)
    `APB_SIDE(b, rdB)

    task automatic add_wr(logic [4:0] off, logic [31:0] d);
        txn_t t; t.wr = 1; t.off = off; t.strb = 4'h1; t.wdata = d; q.push_back(t);
    endtask

    initial begin
        int nerr = 0;
        void'($value$plusargs("seed=%d", seed));
        void'($value$plusargs("ntxn=%d", ntxn));
        void'($urandom(seed));
        // start: prescaler small and core enabled, so commands actually run on the pins
        add_wr(5'h00, 32'h2); add_wr(5'h04, 32'h0); add_wr(5'h08, 32'hC0);
        for (int i = 0; i < ntxn; i++) begin
            txn_t t;
            t.wr    = $urandom_range(0, 1);
            t.off   = 5'($urandom_range(0, 7) << 2);
            t.strb  = 4'($urandom_range(1, 15));
            t.wdata = $urandom;
            if (t.wr && t.off == 5'h08) t.wdata[7] = 1'b1;           // keep the core enabled
            if (t.wr && (t.off == 5'h00 || t.off == 5'h04)) t.wdata = 32'h0303_0303; // keep SCL fast
            q.push_back(t);
        end
        repeat (5) @(posedge clk); rst_n = 1;
        fork run_a(); run_b(); join
        repeat (200) @(posedge clk);
        foreach (rdA[i]) if (rdA[i] !== rdB[i]) begin
            if (nerr < 10) $display("MISMATCH txn %0d %s off=%02h: A rd=%08h B rd=%08h", i,
                                    q[i].wr ? "W" : "R", q[i].off, rdA[i], rdB[i]);
            nerr++;
        end
        if (trA.size() != trB.size()) begin
            $display("MISMATCH pin trace length A=%0d B=%0d", trA.size(), trB.size()); nerr++;
        end else foreach (trA[i]) if (trA[i] !== trB[i]) begin
            if (nerr < 10) $display("MISMATCH pin change %0d: A=%b B=%b", i, trA[i], trB[i]);
            nerr++;
        end
        $display("TB_PERIPH_AB i2c seed=%0d txn=%0d pin_changes=%0d mismatches=%0d %s", seed, rdA.size(),
                 trA.size(), nerr, (nerr == 0 && rdA.size() == q.size() && rdB.size() == q.size()) ? "PASS" : "FAIL");
        $finish;
    end
endmodule
