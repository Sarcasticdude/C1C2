// nv_ddr3_top.v — Nexys Video DDR3 bring-up (Step 2b of the C2 port).
// Same clocking as soc_top_synth_wrapper: IBUF on R4, PLLE2 -> 200 MHz IDELAYCTRL
// refclk, MIG regenerated with SystemClock/ReferenceClock = No Buffer.
// AXI memory test in ui_clk (100 MHz), single 64-bit beats, write-all then read-all:
//   pass 0 (low):  addr = idx * 8      -> 512 KB contiguous: column bits, all DQ bits
//   pass 1 (high): addr = idx * 8192   -> spans all 512 MB: row bits incl. A13/A14, BA
// Data = {~addr, addr} ^ iteration, so every sweep writes new values.
//
// LEDs: 0 init_calib_complete   1 MIG mmcm_locked   2 ui_clk heartbeat
//       3 refclk PLL locked     4 test running      5 PASS (>=1 full sweep, no error)
//       6 FAIL (sticky)         7 toggles every 8 full sweeps (test alive)
`timescale 1ns/1ps
module nv_ddr3_top (
    input  wire        sys_clk_i,
    input  wire        CPU_RESETN,
    output wire [7:0]  LED,

    inout  wire [15:0] ddr3_dq,
    inout  wire [1:0]  ddr3_dqs_n,
    inout  wire [1:0]  ddr3_dqs_p,
    output wire [14:0] ddr3_addr,
    output wire [2:0]  ddr3_ba,
    output wire        ddr3_ras_n,
    output wire        ddr3_cas_n,
    output wire        ddr3_we_n,
    output wire        ddr3_reset_n,
    output wire [0:0]  ddr3_ck_p,
    output wire [0:0]  ddr3_ck_n,
    output wire [0:0]  ddr3_cke,
    output wire [1:0]  ddr3_dm,
    output wire [0:0]  ddr3_odt
);
    // ---------------- clocking (copied from soc_top_synth_wrapper) ----------------
    wire sys_clk_ibuf, clk_ref_200_pre, clk_ref_200, refclk_pll_fb, refclk_pll_locked;
    IBUF u_sys_clk_ibuf (.I(sys_clk_i), .O(sys_clk_ibuf));

    PLLE2_BASE #(
        .BANDWIDTH("OPTIMIZED"), .CLKFBOUT_MULT(10), .CLKFBOUT_PHASE(0.0),
        .CLKIN1_PERIOD(10.0), .CLKOUT0_DIVIDE(5), .CLKOUT0_DUTY_CYCLE(0.5),
        .CLKOUT0_PHASE(0.0), .DIVCLK_DIVIDE(1), .REF_JITTER1(0.010), .STARTUP_WAIT("FALSE")
    ) u_refclk_pll (
        .CLKOUT0(clk_ref_200_pre), .CLKOUT1(), .CLKOUT2(), .CLKOUT3(), .CLKOUT4(), .CLKOUT5(),
        .CLKFBOUT(refclk_pll_fb), .LOCKED(refclk_pll_locked), .CLKIN1(sys_clk_ibuf),
        .PWRDWN(1'b0), .RST(~CPU_RESETN), .CLKFBIN(refclk_pll_fb)
    );
    BUFG u_clk_ref_200_bufg (.I(clk_ref_200_pre), .O(clk_ref_200));

    // ---------------- MIG ----------------
    wire ui_clk, ui_rst, mmcm_locked, calib;

    wire [5:0]  awid = 6'd0, arid = 6'd0;
    reg  [28:0] axi_addr;
    reg         awvalid, wvalid, arvalid;
    wire        awready, wready, bvalid, arready, rvalid, rlast;
    wire [1:0]  bresp, rresp;
    wire [5:0]  bid, rid;
    wire [63:0] rdata;
    reg  [63:0] wdata;

    reg aresetn_q;
    always @(posedge ui_clk) aresetn_q <= ~ui_rst;

    mig_7series_0 u_mig (
        .ddr3_dq(ddr3_dq), .ddr3_dqs_n(ddr3_dqs_n), .ddr3_dqs_p(ddr3_dqs_p),
        .ddr3_addr(ddr3_addr), .ddr3_ba(ddr3_ba), .ddr3_ras_n(ddr3_ras_n),
        .ddr3_cas_n(ddr3_cas_n), .ddr3_we_n(ddr3_we_n), .ddr3_reset_n(ddr3_reset_n),
        .ddr3_ck_p(ddr3_ck_p), .ddr3_ck_n(ddr3_ck_n), .ddr3_cke(ddr3_cke),
        .ddr3_dm(ddr3_dm), .ddr3_odt(ddr3_odt),

        .sys_clk_i(sys_clk_ibuf), .clk_ref_i(clk_ref_200),
        .ui_clk(ui_clk), .ui_clk_sync_rst(ui_rst), .mmcm_locked(mmcm_locked),
        .aresetn(aresetn_q),
        .app_sr_req(1'b0), .app_ref_req(1'b0), .app_zq_req(1'b0),
        .app_sr_active(), .app_ref_ack(), .app_zq_ack(),

        .s_axi_awid(awid), .s_axi_awaddr(axi_addr), .s_axi_awlen(8'd0), .s_axi_awsize(3'd3),
        .s_axi_awburst(2'b01), .s_axi_awlock(1'b0), .s_axi_awcache(4'd0), .s_axi_awprot(3'd0),
        .s_axi_awqos(4'd0), .s_axi_awvalid(awvalid), .s_axi_awready(awready),
        .s_axi_wdata(wdata), .s_axi_wstrb(8'hFF), .s_axi_wlast(1'b1),
        .s_axi_wvalid(wvalid), .s_axi_wready(wready),
        .s_axi_bready(1'b1), .s_axi_bid(bid), .s_axi_bresp(bresp), .s_axi_bvalid(bvalid),
        .s_axi_arid(arid), .s_axi_araddr(axi_addr), .s_axi_arlen(8'd0), .s_axi_arsize(3'd3),
        .s_axi_arburst(2'b01), .s_axi_arlock(1'b0), .s_axi_arcache(4'd0), .s_axi_arprot(3'd0),
        .s_axi_arqos(4'd0), .s_axi_arvalid(arvalid), .s_axi_arready(arready),
        .s_axi_rready(1'b1), .s_axi_rid(rid), .s_axi_rdata(rdata), .s_axi_rresp(rresp),
        .s_axi_rlast(rlast), .s_axi_rvalid(rvalid),

        .init_calib_complete(calib),
        .device_temp(),

        // MIG reset is active-low; hold it until the 200 MHz refclk is stable (UG586).
        .sys_rst(CPU_RESETN & refclk_pll_locked)
    );

    // ---------------- memory test ----------------
    localparam S_WAIT = 3'd0, S_WR = 3'd1, S_WB = 3'd2, S_RA = 3'd3, S_RD = 3'd4;
    reg [2:0]  st;
    reg        pass_sel;          // 0 = low pass, 1 = high pass
    reg [15:0] idx;
    reg [7:0]  iter;
    reg        fail, swept;

    wire [28:0] addr_n = pass_sel ? {idx, 13'b0} : {10'b0, idx, 3'b0};
    wire [63:0] data_n = {3'b0, ~addr_n, 3'b0, addr_n} ^ {8{iter}};

    always @(*) begin axi_addr = addr_n; wdata = data_n; end

    always @(posedge ui_clk) begin
        if (ui_rst) begin
            st <= S_WAIT; awvalid <= 1'b0; wvalid <= 1'b0; arvalid <= 1'b0;
            pass_sel <= 1'b0; idx <= 16'd0; iter <= 8'd0; fail <= 1'b0; swept <= 1'b0;
        end else begin
            case (st)
            S_WAIT: if (calib) begin
                        idx <= 16'd0; pass_sel <= 1'b0;
                        awvalid <= 1'b1; wvalid <= 1'b1; st <= S_WR;
                    end
            S_WR: begin
                    if (awready) awvalid <= 1'b0;
                    if (wready)  wvalid  <= 1'b0;
                    if ((!awvalid || awready) && (!wvalid || wready)) st <= S_WB;
                  end
            S_WB: if (bvalid) begin
                    if (bresp != 2'b00) fail <= 1'b1;
                    if (idx == 16'hFFFF) begin
                        idx <= 16'd0; arvalid <= 1'b1; st <= S_RA;
                    end else begin
                        idx <= idx + 16'd1; awvalid <= 1'b1; wvalid <= 1'b1; st <= S_WR;
                    end
                  end
            S_RA: if (arready) begin arvalid <= 1'b0; st <= S_RD; end
            S_RD: if (rvalid) begin
                    if (rdata != data_n || rresp != 2'b00) fail <= 1'b1;
                    if (idx == 16'hFFFF) begin
                        idx <= 16'd0;
                        if (pass_sel) begin
                            pass_sel <= 1'b0; iter <= iter + 8'd1; swept <= 1'b1;
                        end else begin
                            pass_sel <= 1'b1;
                        end
                        awvalid <= 1'b1; wvalid <= 1'b1; st <= S_WR;
                    end else begin
                        idx <= idx + 16'd1; arvalid <= 1'b1; st <= S_RA;
                    end
                  end
            default: st <= S_WAIT;
            endcase
        end
    end

    reg [26:0] hb = 27'd0;
    always @(posedge ui_clk) hb <= hb + 27'd1;

    assign LED[0] = calib;
    assign LED[1] = mmcm_locked;
    assign LED[2] = hb[26];
    assign LED[3] = refclk_pll_locked;
    assign LED[4] = (st != S_WAIT);
    assign LED[5] = swept & ~fail;
    assign LED[6] = fail;
    assign LED[7] = iter[3];
endmodule
