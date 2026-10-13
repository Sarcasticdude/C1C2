// Formal harness for ifu_v2b (docs/FETCH_V2_SPEC.md 4.7; derived from the v2a harness). All environment
// inputs are free; only true protocol facts are assumed: the CVW cache stall contract (CacheStall only
// while an access is active, bounded), the walker contract, PMA (nothing >= 4 GiB is executable), even
// redirect targets. The RTL's own assertions are proven, plus the harness properties below.
// Free environment signals are top-level inputs: the solver chooses each one freely per step, and
// every use sees the same value. (`(* anyseq *)` on an undriven logic is not honoured by the slang
// front end: each use became an independent free value, which made the harness inconsistent.)
module ifu_v2b_fv
    import riscv_types::*;
(
    input logic        clk,
    input logic        dbg_ret, trap, trap_ret_mem, sfencevmaM, satp_wr_mem, fenceiM, pc_sel_mem_v,
    input logic [63:0] dpc, trap_pc, trap_return_pc, pc_plus_4_mem, pc_jump_mem,
    input logic        if_id_reg_en, ITLBMissF_o, ipf, sel_hptw, hipf_raw, hiaf_raw, iwalk_start,
    input logic [63:0] iptw_vaddr_stable,
    input logic        cstall_ev, ic_err, xret_commit, fencei_busy, pma_af, pmp_af,
    input logic [31:0] ic_rdata,
    input logic [63:0] sym_a,                    // symbolic memory word: address (held constant)
    input logic [31:0] sym_d                     // ... and its contents
);
    logic reset_n = 1'b0;
    always_ff @(posedge clk) reset_n <= 1'b1;

    wire redirect_in = dbg_ret | trap | trap_ret_mem | sfencevmaM | satp_wr_mem | fenceiM | pc_sel_mem_v;
    wire if_id_reg_clr = redirect_in;             // the controller clears IF/ID on every redirect kind
    wire hipf = sel_hptw & hipf_raw;              // walker faults only while the walker is busy
    wire hiaf = sel_hptw & hiaf_raw;

    // CVW I$ contract (verif/unit/icache_contract S1-S7): CacheStall only while an access (CacheRW) is
    // active, at most 8 cycles in a row; the response is CacheRW & ~CacheStall
    logic        icache_req, icache_ack, ifu_walk_inhibit, icache_cstall;
    logic [11:0] icache_nextset;
    logic [31:0] icache_pa;
    logic [3:0]  stall_len;
    assign icache_cstall = icache_req & cstall_ev;
    assign icache_ack    = icache_req & ~icache_cstall;
    always_ff @(posedge clk) stall_len <= (!reset_n || !icache_cstall) ? 4'd0 : stall_len + 4'd1;
    always_comb assume (stall_len <= 4'd8);

    // assumptions: even redirect targets (misa.C hardwired); walks start only when permitted
    always_comb begin
        assume (!dbg_ret       || !dpc[0]);
        assume (!trap          || !trap_pc[0]);
        assume (!trap_ret_mem  || !trap_return_pc[0]);
        assume (!pc_sel_mem_v  || !pc_jump_mem[0]);
        assume (!(sfencevmaM | satp_wr_mem | fenceiM) || !pc_plus_4_mem[0]);
        assume (!iwalk_start   || (!ifu_walk_inhibit && ITLBMissF_o && !sel_hptw));
    end

    logic        trap_ret_delay, ifu_icache_inval;
    logic [63:0] next_pc_if1, current_pc_if1, corrected_pc_if1, current_pc_if2, corrected_pc_if2;
    logic [31:0] inst_if2_uncomp;
    logic        is_comp_if2, inst_valid_if2, prv_fetch_busy;
    logic        if_fault_pending_q;
    if2_id_reg_t bus;
    ifu_v2b #(.DEPTH(4)) dut (
        .clk, .reset_n, .core_running(1'b1), .core_halted(1'b0), .dbg_ret, .dpc, .trap, .trap_pc,
        .trap_ret_mem, .trap_return_pc, .xret_commit, .fencei_busy, .sfencevmaM, .satp_wr_mem,
        .fenceiM, .pc_plus_4_mem, .pc_sel_mem_v, .pc_jump_mem, .if_id_reg_en, .if_id_reg_clr,
        .misa_csr_reg(64'h8000_0000_0014_1105), .current_pc_if(corrected_pc_if1), .ITLBMissF_o,
        .instr_page_fault_if(ipf), .immu_pma_af(pma_af), .immu_pmp_af(pmp_af), .hptw_instr_page_fault(hipf),
        .hptw_instr_access_fault(hiaf), .sel_hptw, .iptw_vaddr_stable, .iwalk_start, .ifu_walk_inhibit,
        .icache_req, .icache_nextset, .icache_pa, .icache_cstall, .icache_ack, .icache_rdata(ic_rdata), .icache_fetch_err_i(ic_err),
        .ifu_icache_inval,
        .trap_ret_delay, .next_pc_if1, .current_pc_if1, .corrected_pc_if1, .current_pc_if2, .corrected_pc_if2,
        .inst_if2_uncomp, .is_comp_if2, .inst_valid_if2, .if2_id_bus_i(bus),
        .prv_fetch_busy, .if_fault_pending_q);

    // PMA: nothing at or above 4 GiB is executable (identity translation here: PA = fva)
    always_comb assume (!(corrected_pc_if1[63:32] != '0 && !ipf && !pma_af));

    // Walker contract (environment): a start the IFU is told about is accepted (busy next cycle), and a
    // walk lasts at most 8 cycles. Bounded liveness (asserted below): every walk record is released.
    logic       iws_q;
    logic [3:0] busy_len, wk_age;
    always_ff @(posedge clk) begin
        iws_q    <= reset_n & iwalk_start & ~dut.wk_valid;
        busy_len <= (!reset_n || !sel_hptw) ? 4'd0 : busy_len + 4'd1;
        wk_age   <= (!reset_n || !dut.wk_valid) ? 4'd0 : (wk_age == 4'd15 ? wk_age : wk_age + 4'd1);
    end
    always_comb begin
        if (reset_n && iws_q) assume (sel_hptw);
        assume (busy_len <= 4'd8);
    end
    always_ff @(posedge clk) if (reset_n) assert (wk_age <= 4'd10);   // no walk record outlives its walk
    // induction strengthening: a record's first cycle is the accepted start; afterwards its age is the walk's busy time
    always_ff @(posedge clk) if (reset_n && dut.wk_valid) begin
        if (!dut.wk_busy_seen) assert (wk_age == 4'd0 && iws_q);
        else                   assert (wk_age == busy_len);
    end

    // xRET privilege rule, modelled from the inputs only: from an mret/sret redirect until that xRET
    // retires (or a trap / debug resume / halt supersedes it), no fetch request and no walk start.
    logic x_pend;
    always_ff @(posedge clk)
        if (!reset_n)              x_pend <= 1'b0;
        else if (trap | dbg_ret)   x_pend <= 1'b0;
        else if (trap_ret_mem)     x_pend <= 1'b1;
        else if (xret_commit)      x_pend <= 1'b0;
    always_ff @(posedge clk) if (reset_n && x_pend) assert (!dut.commit && ifu_walk_inhibit);   // a killed C may finish
    always_ff @(posedge clk) if (reset_n) assert (x_pend == dut.xret_wait_q);   // RTL tracker = this model

    // Symbolic memory word: one arbitrary word address A holds arbitrary data D. Every I$ answer for A
    // returns D; every word the IFU queues or delivers for A must be D. A and D are free, so this checks
    // data/address pairing for every address (a stale or killed fetch delivered under a new address).
    logic [63:0] a_q;
    logic [31:0] d_q;
    always_ff @(posedge clk) begin a_q <= sym_a; d_q <= sym_d; end
    always_comb begin
        assume (sym_a[1:0] == 2'b00);
        if (reset_n) assume (sym_a == a_q && sym_d == d_q);
        if (icache_ack && {32'h0, icache_pa} == sym_a) assume (ic_rdata == sym_d);
    end

    function automatic logic transfer_w(input logic [2:0] k); return dut.transfer && dut.tk == k; endfunction

    logic commit_q;
    always_ff @(posedge clk) commit_q <= reset_n & dut.commit;
    // F2: an errored C completion is always followed by an I$ invalidate, also under a redirect
    // (final review, Codex B1: a redirect in that cycle used to drop it and leave the line valid)
    logic err_done_q;
    always_ff @(posedge clk) err_done_q <= reset_n & icache_req & ~icache_cstall & ic_err;
    always_ff @(posedge clk) if (reset_n && err_done_q) assert (ifu_icache_inval);

    // output stability: a valid token not consumed (and no redirect) is presented unchanged next cycle
    logic        held_q;
    if2_id_reg_t bus_q;
    logic        comp_q;
    always_ff @(posedge clk) begin
        held_q <= reset_n & inst_valid_if2 & ~(if_id_reg_en & ~if_id_reg_clr) & ~redirect_in;
        bus_q  <= bus;
        comp_q <= is_comp_if2;
        if (reset_n && held_q && !redirect_in) begin
            assert (inst_valid_if2);
            assert (bus == bus_q);
            assert (is_comp_if2 == comp_q);
        end
        // induction strengthening: the live C record (L) is the word after the queue tail; fva follows it
        if (reset_n && dut.c_v) assert (dut.c_pa == dut.c_va[55:0]);             // identity translation here
        if (reset_n && dut.c_v && !dut.c_killed) assert (dut.fva == dut.c_va + 64'd4 && !dut.fva_half);
        if (reset_n && dut.c_v && !dut.c_killed && dut.hv)
            assert (dut.c_va == dut.q_va[2'(dut.q_rd + dut.q_occ - 1)] + 64'd4 && !dut.c_half);
        if (reset_n && dut.c_v && !dut.c_killed && !dut.hv)
            assert (dut.cursor == {dut.c_va[63:2], dut.c_half, 1'b0});
        if (reset_n && dut.fault_stop) assert (!dut.c_v);
        // induction strengthening: the checker's expected PC is the cursor
        if (reset_n && dut.exp_v) assert (dut.exp_pc == dut.cursor);
        // the head token starts at the cursor (after a delivered fault the stream is dead until a redirect)
        if (reset_n && dut.hv && !dut.fault_done) assert (dut.cursor == dut.h_va + (dut.eo ? 64'd2 : 64'd0));
        // empty queue, no fault: the cursor is where fetching resumes
        if (reset_n && !dut.hv && !dut.fault_stop && !(dut.c_v && !dut.c_killed))
            assert (dut.cursor == {dut.fva[63:2], dut.fva_half, 1'b0});
        if (reset_n) assert (dut.q_occ <= 3'(4));
        if (reset_n) assert (dut.q_wr == 2'(dut.q_rd + dut.q_occ[1:0]));
        if (reset_n && !dut.hv) assert (!dut.off);
        if (reset_n) assert (dut.fva[1:0] == 2'b00);
        if (reset_n && dut.fva_half && !dut.fault_stop) assert (!dut.hv && !(dut.c_v && !dut.c_killed));
        for (int k = 1; k < 4; k++)
            if (reset_n && k < dut.q_occ) begin
                assert (dut.q_va[2'(dut.q_rd + k)] == dut.q_va[2'(dut.q_rd + k - 1)] + 64'd4);
                assert (!dut.q_half[2'(dut.q_rd + k)]);
            end
        // queued words end one word before the fetch address (a walker fault does not advance it)
        if (reset_n && dut.hv && !dut.fault_stop && !(dut.c_v && !dut.c_killed))
            assert (dut.fva == dut.q_va[2'(dut.q_rd + dut.q_occ - 1)] + 64'd4);
        // a live walk holds a reserved queue slot for its fault entry (walks start only with credit)
        if (reset_n && dut.wk_valid && !dut.fault_stop) assert (dut.q_occ < 3'(4));
        // reachability (cover task): the proof is not vacuous
        if (reset_n) begin
            cover (dut.transfer && dut.tk == 3'd7 /* T_STRADDLE */);
            cover (dut.transfer && dut.tk == 3'd6 /* T_FAULT_N */);
            cover (dut.transfer && dut.tk == 3'd1 /* T_FAULT_H */ && dut.eo);
            cover (dut.redirect_any && dut.c_v && icache_cstall);          // redirect during a refill
            cover (dut.commit && commit_q);                                   // one lookup per cycle
            cover (dut.c_push && dut.c_err);                                  // errored refill delivered (F2)
            cover (dut.c_push && dut.c_pma);                                  // synthetic PMA fault word (F8)
            cover (dut.q_occ == 3'(4));
            cover (dut.transfer && dut.wk_valid);
            cover (dut.transfer && is_comp_if2 && dut.eo);
        end
        // data/address pairing (symbolic memory word)
        for (int k = 0; k < 4; k++)
            if (reset_n && k < dut.q_occ && dut.q_va[2'(dut.q_rd + k)] == sym_a
                && !dut.q_pf[2'(dut.q_rd + k)] && !dut.q_af[2'(dut.q_rd + k)])
                assert (dut.q_data[2'(dut.q_rd + k)] == sym_d);
        if (reset_n && dut.c_push && dut.c_rw && dut.c_va == sym_a) assert (dut.push_data == sym_d);
        if (reset_n && transfer_w(3'd3) && dut.t_pc == sym_a)          assert (dut.t_inst == sym_d);        // T_W_LO
        if (reset_n && transfer_w(3'd2) && dut.t_pc == sym_a)          assert (dut.decomp_in[15:0] == sym_d[15:0]);  // T_C_LO (raw parcel)
        if (reset_n && transfer_w(3'd4) && dut.t_pc == sym_a + 64'd2)  assert (dut.decomp_in[15:0] == sym_d[31:16]); // T_C_HI (raw parcel)
        if (reset_n && transfer_w(3'd7) && dut.t_pc == sym_a + 64'd2)  assert (dut.t_inst[15:0] == sym_d[31:16]); // T_STRADDLE
    end
endmodule
