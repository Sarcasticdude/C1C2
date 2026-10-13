// Debug halt/resume injection around the team's testbench (no change to tb_mig_top): random halt
// requests while the program runs, a random halted time, then a resume request, as a debugger would
// (haltreq -> core halts at a retire boundary; resumereq -> core resumes at dpc). Used with the Spike
// lock-step flow: any instruction lost or repeated across a halt shows as a mismatch.
// Plusargs: +halt_seed=<n> (default 1), +halt_min=/+halt_max= cycles between halts (default 150/1500),
// +halt_start= first cycle eligible (default 20000, after the image load).
module tb_halt_top;
    tb_mig_top tb ();
    `define C tb.DUT.rv64imac_core_inst
    int unsigned seed = 1, hmin = 150, hmax = 1500, hstart = 20000, nhalts = 0, cyc = 0;
    initial begin
        void'($value$plusargs("halt_seed=%d", seed));
        void'($value$plusargs("halt_min=%d", hmin));
        void'($value$plusargs("halt_max=%d", hmax));
        void'($value$plusargs("halt_start=%d", hstart));
        void'($urandom(seed));
    end
    always @(posedge `C.clk) cyc <= cyc + 1;
    initial begin
        int unsigned w;
        wait (cyc >= hstart);
        forever begin
            w = hmin + $urandom % (hmax - hmin + 1);
            repeat (w) @(posedge `C.clk);
            force `C.dbg_haltreq = 1'b1;
            while (!`C.u_core_dbg_fsm.core_halted_o) @(posedge `C.clk);
            release `C.dbg_haltreq;
            nhalts++;
            repeat (5 + $urandom % 60) @(posedge `C.clk);
            force `C.dbg_resumereq = 1'b1;
            while (!`C.u_core_dbg_fsm.core_resumeack_o) @(posedge `C.clk);
            release `C.dbg_resumereq;
            if (nhalts % 50 == 0) $display("[HALT] %0d halts by cycle %0d", nhalts, cyc);
        end
    end
    final $display("[HALT] total %0d debug halts", nhalts);
endmodule
