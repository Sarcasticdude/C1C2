// =============================================================================
// tb_apb_err_cap.sv -- unit check of apb_err_cap (BL-01) with apb_decoder and apb_slot_port.
// Covers what the core cannot reach in the SoC: DECERR (the core's PMA faults holes before
// the bus) and DEV (a device's own PSLVERR; no native front end raises one), plus capture
// order, OVERFLOW and the W1C rules. The SoC test is tests/directed/perif/apb_err_cap.S.
//   slot 0 0x000-0x0FF  PTC rules (K_PTC) in front of an always-OK device (C1 / C4)
//   slot 1 0x100-0x1FF  GPIO rules; the device answers PSLVERR at 0x10 (IE, legal): DEV
//   slot 2 0x200-0x2FF  apb_err_cap behind its own slot port (K_ERRCAP)
//   0x300+             hole (DECERR)
// Prints "TB_APB_ERR_CAP: PASS" or the failed checks.
// =============================================================================
module tb_apb_err_cap;
    localparam int N = 3;
    localparam logic [31:0] BASE [N] = '{32'h000, 32'h100, 32'h200};
    localparam logic [31:0] MASK [N] = '{32'hFFFF_FF00, 32'hFFFF_FF00, 32'hFFFF_FF00};
    localparam apb_err_pkg::slot_kind_e KIND [N] = '{apb_err_pkg::K_PTC, apb_err_pkg::K_GPIO,
                                                     apb_err_pkg::K_ERRCAP};

    logic clk = 0, rst = 1;
    always #5 clk = ~clk;

    logic        psel = 0, penable = 0, pwrite = 0;
    logic [31:0] paddr = 0, pwdata = 0;
    logic [3:0]  pstrb = 0;
    logic [2:0]  pprot = 3'b001;
    logic [31:0] prdata;
    logic        pready, pslverr;

    logic [N-1:0] sel, rdy, err, dsel, drdy, derr;
    logic [31:0]  rd [N], drd [N];
    logic [2:0]   cls [N];

    apb_decoder #(.N_SLV(N), .BASE(BASE), .MASK(MASK)) dec (
        .psel_i(psel), .paddr_i(paddr), .prdata_o(prdata), .pready_o(pready), .pslverr_o(pslverr),
        .psel_o(sel), .prdata_i(rd), .pready_i(rdy), .pslverr_i(err));
    for (genvar i = 0; i < N; i++) begin : g
        apb_slot_port #(.KIND(KIND[i]), .ERR_MODE(2)) port (
            .clk, .psel_i(sel[i]), .penable, .pwrite, .paddr, .pstrb, .pprot,
            .prdata_o(rd[i]), .pready_o(rdy[i]), .pslverr_o(err[i]), .cls_o(cls[i]),
            .psel_o(dsel[i]), .prdata_i(drd[i]), .pready_i(drdy[i]), .pslverr_i(derr[i]));
    end
    // slot 0: always OK; slot 1: PSLVERR when PADDR[4] is set (0x110, legal by the GPIO rules)
    assign drd[0] = 32'h0;  assign drdy[0] = 1'b1;  assign derr[0] = 1'b0;
    assign drd[1] = 32'h0;  assign drdy[1] = 1'b1;  assign derr[1] = dsel[1] & penable & paddr[4];

    apb_err_cap #(.N_SLV(N)) dut (
        .clk, .rst,
        .m_psel(psel), .m_penable(penable), .m_pready(pready), .m_pslverr(pslverr),
        .m_pwrite(pwrite), .m_paddr(paddr), .m_pprot(pprot), .m_pstrb(pstrb),
        .slot_sel(sel), .slot_cls(cls),
        .psel(dsel[2]), .penable, .pwrite, .paddr(paddr[7:2]), .pwdata,
        .prdata(drd[2]), .pready(drdy[2]), .pslverr(derr[2]));

    int nfail = 0;
    logic [31:0] rv;
    logic        rerr;

    task automatic xfer(input logic w, input logic [31:0] a, input logic [31:0] d, input logic [3:0] s);
        @(posedge clk); #1;
        psel = 1; penable = 0; pwrite = w; paddr = a; pwdata = d; pstrb = w ? s : 4'h0;
        @(posedge clk); #1;
        penable = 1;
        @(negedge clk);
        while (!pready) @(negedge clk);
        rv = prdata; rerr = pslverr;
        @(posedge clk); #1;
        psel = 0; penable = 0;
    endtask
    task automatic chk(input string what, input logic [31:0] a, input logic [31:0] exp);
        xfer(1'b0, a, 0, 0);
        if (rv !== exp || rerr) begin
            $display("FAIL %s: read %h = %h (pslverr %b), expected %h", what, a, rv, rerr, exp);
            nfail++;
        end
    endtask
    task automatic clr; xfer(1'b1, 32'h200, 32'h3, 4'hF); endtask

    // INFO = {SLOT[19:16], PSTRB[15:12], PPROT[10:8], CLASS[6:4], WRITE[0]}
    function automatic logic [31:0] info(logic [3:0] slot, logic [3:0] strb, logic [2:0] cl, logic w);
        return {12'h0, slot, strb, 1'b0, 3'b001, 1'b0, cl, 3'b000, w};
    endfunction

    initial begin
        repeat (3) @(posedge clk);
        rst = 0;
        chk("reset STATUS", 32'h200, 0);

        xfer(1'b0, 32'h344, 0, 0);                       // hole read: DECERR
        if (!rerr) begin $display("FAIL hole read gave no PSLVERR"); nfail++; end
        chk("DECERR STATUS", 32'h200, 1);
        chk("DECERR ADDR",   32'h204, 32'h344);
        chk("DECERR INFO",   32'h208, info(4'hF, 4'h0, 3'd3, 1'b0));

        xfer(1'b1, 32'h008, 32'hAB, 4'h1);              // PTC byte write: C4 while VALID
        chk("OVERFLOW STATUS", 32'h200, 3);
        chk("first kept",      32'h204, 32'h344);

        xfer(1'b1, 32'h200, 32'h1, 4'hF);               // W1C VALID only
        chk("W1C VALID", 32'h200, 2);
        chk("ADDR cleared", 32'h204, 0);
        xfer(1'b1, 32'h200, 32'h2, 4'hF);               // W1C OVERFLOW
        chk("W1C OVERFLOW", 32'h200, 0);

        xfer(1'b1, 32'h110, 32'h0, 4'hF);               // device's own PSLVERR: DEV
        chk("DEV INFO", 32'h208, info(4'h1, 4'hF, 3'd5, 1'b1));
        clr();

        xfer(1'b1, 32'h008, 32'hAB, 4'h2);              // C4, byte lane 1
        chk("C4 INFO", 32'h208, info(4'h0, 4'h2, 3'd4, 1'b1));
        clr();

        xfer(1'b0, 32'h010, 0, 0);                       // PTC CNTR alias: C1
        chk("C1 INFO", 32'h208, info(4'h0, 4'h0, 3'd1, 1'b0));
        clr();

        xfer(1'b1, 32'h208, 32'h1234, 4'hF);            // write own INFO: C2, slot 2
        chk("own C2 INFO", 32'h208, info(4'h2, 4'hF, 3'd2, 1'b1));
        clr();

        xfer(1'b1, 32'h000, 32'h1, 4'hF);               // legal traffic leaves it clean
        xfer(1'b0, 32'h100, 0, 0);
        xfer(1'b1, 32'h204, 32'h0, 4'h0);               // PSTRB 0 write of ADDR is still C2
        chk("after C2", 32'h200, 1);
        clr();
        xfer(1'b0, 32'h104, 0, 0);
        chk("clean", 32'h200, 0);

        $display("TB_APB_ERR_CAP: %s (%0d failed checks)", nfail == 0 ? "PASS" : "FAIL", nfail);
        $finish;
    end
endmodule
