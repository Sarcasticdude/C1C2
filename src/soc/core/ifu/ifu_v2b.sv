// ifu_v2b: Concordia-2 instruction fetch unit, version 2b (decoupled front end, pipelined I$ lookup).
//
// Specification: docs/FETCH_V2_SPEC.md section 4 (step 3) on top of section 3 (v2a rules, r4), which all
// carry over. Drives the CVW I$ directly (cvw_icache_wrap PIPE=1), Wally-style, one lookup per cycle:
//
//   A: NextSet = index(fva) ; I-MMU translates fva      --commit (on ~CacheStall)-->
//   C: PAdr = C.pa, CacheRW = read ; PMP verdict of C captured in C's first cycle ; hit -> word to FIFO
//
//   fetch address (fva)  ->  A  ->  C record  ->  word FIFO  ->  aligner  ->  IF2/ID
//
// - The fetch address is separate from the instruction PC: no feedback from fetched data into the
//   fetch address (the v1 IADU PC-2/hold loop is gone).
// - Fetch never freezes the pipeline: icache_stall/icache_stall_pc are 0; an empty output is a bubble
//   (inst_valid_if2 = 0) and back-end stalls only stop the aligner.
// - Faults travel with the word they belong to (rq/wk records, FIFO entries): the translation check of a
//   request is taken once, in a "settled" cycle in which every I-MMU output (including the registered
//   PMP verdict) belongs to that request's address.
// - A redirect is atomic: in its cycle nothing is requested, pushed or transferred; queued words are
//   dropped and the outstanding request/walk is killed (completed later without effect).
module ifu_v2b import riscv_types::*; #(
    parameter int DEPTH = 4                       // word FIFO entries (>= 2: a straddle needs two)
) (
    input  logic        clk,
    input  logic        reset_n,
    // core state and redirects (priority as in the v1 next-PC mux)
    input  logic        core_running,
    input  logic        core_halted,
    input  logic        dbg_ret,
    input  logic [63:0] dpc,
    input  logic        trap,
    input  logic [63:0] trap_pc,
    input  logic        trap_ret_mem,
    input  logic [63:0] trap_return_pc,
    input  logic        xret_commit,              // an mret/sret retires this cycle (privilege takes effect next cycle)
    input  logic        fencei_busy,              // fence.i D$ drain in progress (the new code is not yet in DRAM)
    input  logic        sfencevmaM,
    input  logic        satp_wr_mem,
`ifdef BARE_PMP_EXE
    // BARE_PMP_EXE refetch barrier: a write to mstatus / pmpcfg / pmpaddr in MEM. Redirects to
    // pc+4 like satp_wr_mem so younger instructions re-run the EXE-stage bare PMP/PMA check with
    // the new CSR values; no translation settle is needed (no satp change).
    input  logic        csr_bar_mem,
`endif
    input  logic        fenceiM,
    input  logic [63:0] pc_plus_4_mem,
    input  logic        pc_sel_mem_v,
    input  logic [63:0] pc_jump_mem,
`ifdef BP_BTB
    // BTB update: an indirect jump (not a return) mispredicted in MEM (once per instruction, data_path)
    input  logic        btb_upd_v,
    input  logic [63:0] btb_upd_pc,
    input  logic [63:0] btb_upd_tgt,
`endif
`ifdef BP_RAS
    input  logic [2:0]  ras_restore_ptr,       // stack pointer after the instruction in MEM (used when it mispredicts)
`endif
`ifdef BP_BHT
    // BHT update: a conditional branch resolved in MEM (once per instruction, data_path)
    input  logic        bht_upd_v,
    input  logic [63:0] bht_upd_pc,
    input  logic        bht_upd_taken,
`endif
    // pipeline control
    input  logic        if_id_reg_en,
    input  logic        if_id_reg_clr,
    input  logic [63:0] misa_csr_reg,
    // I-MMU / walker
    input  logic [63:0] current_pc_if,            // PA of corrected_pc_if1 (= fva): stage A translation
    input  logic        ITLBMissF_o,
    input  logic        instr_page_fault_if,
    input  logic        immu_pma_af,              // PMA fault of fva (this cycle, TLB hit)
    input  logic        immu_pmp_af,              // PMP fault of the previous cycle's address
    input  logic        hptw_instr_page_fault,
    input  logic        hptw_instr_access_fault,
    input  logic        sel_hptw,
    input  logic [63:0] iptw_vaddr_stable,
    input  logic        iwalk_start,              // an I-side walk starts this cycle (data_path)
    output logic        ifu_walk_inhibit,         // suppress I-side walk starts
    // I$ core port (cvw_icache_wrap PIPE=1)
    output logic        icache_req,               // = CacheRW read enable of stage C
    output logic [11:0] icache_nextset,           // stage A index
    output logic [31:0] icache_pa,                // stage C physical address (frozen through a refill)
    input  logic        icache_cstall,            // CacheStall
    input  logic        icache_ack,               // response of stage C (CacheRW & ~CacheStall)
    input  logic [31:0] icache_rdata,
    input  logic        icache_fetch_err_i,
    output logic        ifu_icache_inval,         // extra I$ invalidate (spec 3.6)
    // to the pipeline controller
    output logic        trap_ret_delay,
    // fetch PCs and the IF2/ID payload
    output logic [63:0] next_pc_if1,
    output logic [63:0] current_pc_if1,
    output logic [63:0] corrected_pc_if1,
    output logic [63:0] current_pc_if2,
    output logic [63:0] corrected_pc_if2,
    output logic [31:0] inst_if2_uncomp,
    output logic        is_comp_if2,
    output logic        inst_valid_if2,
    output if2_id_reg_t if2_id_bus_i,
    output logic        prv_fetch_busy,
    output logic        if_fault_pending_q
);
    localparam int PW = (DEPTH > 1) ? $clog2(DEPTH) : 1;
`ifndef SYNTHESIS
    // a straddling 32-bit instruction needs two words; DEPTH <= 7 keeps the occupancy in 3 bits
    initial assert (DEPTH >= 2 && DEPTH <= 7) else $fatal(1, "ifu_v2b: DEPTH must be 2..7, got %0d", DEPTH);
`endif
    // reset vector: same configuration matrix as the v1 PC register
    // BOOT_FROM_ROM (sim only, merged 2026-10-13): reset where silicon does so the ROM path can be
    // simulated. Must stay first: sim filelists already define VIVADO_SIM+tracer.
`ifdef BOOT_FROM_ROM
    localparam logic [63:0] RESET_PC = 64'hfffff000;
`elsif VCS_SIM
    localparam logic [63:0] RESET_PC = 64'h80000000;
`elsif VIVADO_SIM
    localparam logic [63:0] RESET_PC = 64'h80000000;
`elsif tracer
    localparam logic [63:0] RESET_PC = 64'h80000000;
`else
    localparam logic [63:0] RESET_PC = 64'hfffff000;
`endif

    // ------------------------------------------------------------------------------------------
    // Redirects (spec 3.4): the v1 next-PC mux conditions, same priority and targets
    // ------------------------------------------------------------------------------------------
    logic        redirect_any;
    logic [63:0] redir_target;
    always_comb begin
`ifdef BARE_PMP_EXE
        redirect_any = dbg_ret | trap | trap_ret_mem | sfencevmaM | satp_wr_mem | csr_bar_mem | fenceiM | pc_sel_mem_v;
`else
        redirect_any = dbg_ret | trap | trap_ret_mem | sfencevmaM | satp_wr_mem | fenceiM | pc_sel_mem_v;
`endif
        if      (dbg_ret)                         redir_target = dpc;
        else if (trap)                            redir_target = trap_pc;
        else if (trap_ret_mem)                    redir_target = trap_return_pc;
`ifdef BARE_PMP_EXE
        else if (sfencevmaM | satp_wr_mem | csr_bar_mem | fenceiM) redir_target = pc_plus_4_mem;
`else
        else if (sfencevmaM | satp_wr_mem | fenceiM) redir_target = pc_plus_4_mem;
`endif
        else                                      redir_target = pc_jump_mem;
    end
    // barriers: levels held while the instruction drains in MEM; no fetch while they last
    // fence.i: the instruction is in MEM for one cycle, then the D$ drain (fencei_busy) writes the new code
    // back; the pipeline is frozen meanwhile but this unit is not, so the drain is part of the barrier. The
    // drain's last cycle re-invalidates the I$, so the first request after it misses and reads DRAM.
`ifdef BARE_PMP_EXE
    wire barrier = fenceiM | fencei_busy | sfencevmaM | satp_wr_mem | csr_bar_mem;
`else
    wire barrier = fenceiM | fencei_busy | sfencevmaM | satp_wr_mem;
`endif

    // xRET / satp settle (unchanged from v1: no I$ request for two cycles after the event)
    logic trd_q1, trd_q2, swd_q1, swd_q2;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) {trd_q1, trd_q2, swd_q1, swd_q2} <= '0;
        else begin trd_q1 <= trap_ret_mem; trd_q2 <= trd_q1; swd_q1 <= satp_wr_mem; swd_q2 <= swd_q1; end
    assign trap_ret_delay = trd_q1 | trd_q2 | swd_q1 | swd_q2;

    // xRET commit wait: an mret/sret redirects from MEM but changes privilege and status only when it
    // retires, which older multi-cycle instructions (divide, cache miss) can delay arbitrarily. The two
    // cycle settle above is not enough then: fetch and walks would run under the old privilege (e.g. an
    // mret M->S with Sv39 on would fetch the return VA untranslated) and nothing would discard them.
    // So no request and no walk from the xRET redirect until that xRET retires, or a trap / debug halt
    // supersedes it. (Generalises the S->U sret_to_user override in data_path.sv.)
    logic xret_wait_q;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n)                         xret_wait_q <= 1'b0;
        else if (trap | dbg_ret | core_halted) xret_wait_q <= 1'b0;   // superseded (redirect priority)
        else if (trap_ret_mem)                xret_wait_q <= 1'b1;   // a new xRET wins over an older one retiring
        else if (xret_commit)                 xret_wait_q <= 1'b0;

    // trap/xRET/debug privilege-settle window (v1 ifault_settle): translation checks wait it out
    logic [2:0] settle_q;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) settle_q <= '0;
        else          settle_q <= {settle_q[1:0], (trap | trap_ret_mem | dbg_ret)};
    wire ifault_settle = trap | trap_ret_mem | dbg_ret | (|settle_q);

    // ------------------------------------------------------------------------------------------
    // State
    // ------------------------------------------------------------------------------------------
    logic [63:0] fva, cursor;
    logic        fva_half;
    logic        sel_hptw_q;
    // stage C record (the access in the cache; A is the fetch address fva itself)
    logic        c_v;                                  // C holds an access (or a synthetic fault word)
    logic        c_killed;                             // a redirect / fault killed it: completes, not pushed
    logic        c_first;                              // first cycle in C: PMP verdict of C is on the input
    logic        c_pf, c_pma, c_pmp;                   // translation verdict captured at A->C (+ PMP in C)
    logic        c_half, c_fik;                        // fva_half of the word; killed by a fence.i redirect
    logic [63:0] c_va;
    logic [55:0] c_pa;
    // I-walk record
    logic        wk_valid, wk_killed, wk_busy_seen;
    logic        wk_first;                              // first cycle of a walk record
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) wk_first <= 1'b0;
        else          wk_first <= iwalk_start & ~wk_valid;
    // stream control
    logic        fault_stop, fault_done;
    // FIFO
    logic [63:0] q_va   [DEPTH];
    logic [31:0] q_data [DEPTH];
    logic        q_pf   [DEPTH];
    logic        q_af   [DEPTH];
    logic        q_half [DEPTH];
    logic [PW-1:0] q_rd, q_wr;
    logic [PW:0]   q_occ;
`ifdef BP_JAL
`ifndef BP_PLUMB
    `error "BP_JAL needs BP_PLUMB (the prediction must travel to MEM to be checked)"
`endif
    // Branch prediction at the I$ push (docs/BRANCH_PREDICTOR_PLAN.md, phase 2: jal / c.j).
    // Each FIFO word carries the prediction made when it was pushed: q_pv = a taken prediction
    // starts in this word, q_ph = at its upper halfword, q_pt = the predicted target.
    logic          q_pv [DEPTH];
    logic          q_ph [DEPTH];
    logic [63:0]   q_pt [DEPTH];
    logic          ps_strad;     // push-side parse: the last pushed word's upper half began a 32-bit instruction
    logic          pr_v;         // registered prediction: redirect fva in the next cycle
    logic [63:0]   pr_tgt;
`endif
`ifdef BP_BHT
`ifndef BP_JAL
    `error "BP_BHT needs BP_JAL (the push-side predecode and the predicted redirect)"
`endif
    // BHT (phase 3): 2-bit saturating counters, BHT_ROWS rows x 2 halfword slots, indexed by the VA
    // (row = va[8:2], slot = va[1]); {valid, counter}. Read with fva at the A->C commit (registered in
    // c_bht with the access), used at the push; updated from MEM. Reset: invalid, weakly taken.
    localparam int BHT_ROWS = 128;
    logic [2:0]    bht   [BHT_ROWS][2];
    logic [2:0]    c_bht [2];
`endif
`ifdef BP_RAS
`ifndef BP_BHT
    `error "BP_RAS builds on BP_BHT"
`endif
    // Return address stack (phase 4): 8 entries, circular, updated at the push in program order.
    // Link registers are x1 / x5 (RISC-V hint convention). Each FIFO word records the pointer before
    // and after its push/pop and where the op is; tokens carry the pointer after their own op so a
    // mispredict in MEM restores it (wrong-path pushes/pops are undone; overwritten entries are not).
    localparam int RAS_D = 8;
    logic [63:0]   ras_a [RAS_D];
    logic          ras_v [RAS_D];
    logic [2:0]    ras_tos;
    logic [2:0]    q_rp0 [DEPTH];      // pointer before the word's op
    logic [2:0]    q_rp1 [DEPTH];      // pointer after it
    logic          q_rop [DEPTH];      // the word has a RAS op
    logic          q_roh [DEPTH];      // ... at its upper halfword
`endif
`ifdef BP_BTB
`ifndef BP_RAS
    `error "BP_BTB builds on BP_RAS"
`endif
    // BTB (phase 5): targets of indirect jumps that are not returns. BTB_ROWS rows x 2 halfword slots,
    // row = va[6:2], slot = va[1], 8-bit partial tag va[14:7]. Read with fva at the A->C commit
    // (c_btb), used at the push; written from MEM on a target mispredict. Empty at reset; cleared on
    // fence.i, sfence.vma, satp writes and debug resume (the same VA may mean other code then).
    localparam int BTB_ROWS = 32;
    logic          btb_v   [BTB_ROWS][2];
    logic [7:0]    btb_tag [BTB_ROWS][2];
    logic [63:0]   btb_tgt [BTB_ROWS][2];
    logic          c_btb_hit [2];
    logic [63:0]   c_btb_tgt [2];
`endif
    // aligner
    logic        off;

    function automatic logic [PW-1:0] inc(input logic [PW-1:0] p);
        return (p == PW'(DEPTH - 1)) ? '0 : p + 1'b1;
    endfunction

    // ------------------------------------------------------------------------------------------
    // Requests, translation check, walks (spec 3.2, 3.3)
    // ------------------------------------------------------------------------------------------
    // A -> C commit (spec 4.2): the cache accepted the NextSet read (no CacheStall), A is wanted and
    // translatable now (TLB hit, walker idle, privilege settled), and there is credit. No term depends on
    // the fetched data; only CacheStall (inherent CVW Hit -> stall path, spec 4.5) enables the edge.
`ifdef BP_JAL
    // Internal fetch redirects (no IF/ID clear, the FIFO up to the predicted word stays):
    //   pred_redir: the registered jal/c.j prediction steers fva to its target, one cycle after the push;
    //   resync:     the aligner found the push-side parse inconsistent with a prediction (never expected,
    //               asserted below): refetch from the current token, dropping the FIFO, transfer nothing.
    logic        resync;
    wire  pred_redir = pr_v & ~redirect_any & ~resync;
    wire  fetch_redir = redirect_any | pred_redir | resync;   // kills C / walk, blocks a commit
`else
    wire  fetch_redir = redirect_any;
`endif
    wire xlat_ok  = ~sel_hptw & ~sel_hptw_q & ~ifault_settle & ~ITLBMissF_o;
`ifdef BP_PREDECODE_Q
    logic p_v;                                         // P stage holds a word (see the P stage below)
    wire credit   = (int'(q_occ) + int'(c_v) + int'(p_v)) < DEPTH;   // room for P's, C's and A's words
`else
    wire credit   = (int'(q_occ) + int'(c_v)) < DEPTH;   // registered values only: room for C's word and A's
`endif
    logic inval_q;                                     // registered extra invalidate (spec 3.6, 4.4)
    wire want     = core_running & ~core_halted & ~barrier & ~trap_ret_delay & ~xret_wait_q & ~fault_stop
                  & ~fetch_redir & ~inval_q;
    // C completes this cycle (hit, end of a refill, or a synthetic fault word without a cache access)
    wire c_rw     = c_v & ~c_pf & ~c_pma;                // F8: a cache access only for an executable translation
    wire c_done   = c_v & ~icache_cstall;
    wire c_pmp_e  = c_first ? immu_pmp_af : c_pmp;       // PMP verdict of C (captured in its first cycle)
    wire c_err    = c_rw & icache_fetch_err_i;           // bus error of C's refill (F2)
    wire c_fault  = c_pf | c_pma | c_pmp_e | c_err;
    wire c_push   = c_done & ~c_killed & ~fetch_redir;
    // no commit at an edge after which an invalidate fires (it must not meet a live C read, S4)
    wire inval_next = c_done & ((c_killed & c_fik) | c_err);
    wire commit   = want & credit & xlat_ok & ~wk_valid & ~icache_cstall & ~inval_next
`ifdef BP_PREDECODE_Q
                  & ~(p_v & p_fault)                     // ...also while it waits in P (pushed next)
`endif
                  & ~(c_push & c_fault);                 // the earliest fault ends the stream
    // walks: A missed in the TLB; only with C idle (the older access completes first, spec 4.3)
    wire can_walk = core_running & ~core_halted & ~barrier & ~trap_ret_delay & ~xret_wait_q & ~fault_stop & ~inval_q
                  & credit & ~c_v & ~wk_valid & ~fetch_redir
`ifdef BP_PREDECODE_Q
                  & ~p_v
`endif
                  ;
    assign ifu_walk_inhibit = ~(can_walk & ~sel_hptw);

    // walker fault for the live walk of fva (C is idle while a walk is live)
    wire wk_fault  = wk_valid & ~wk_killed & ~fetch_redir & ~fault_stop
                   & (hptw_instr_page_fault | hptw_instr_access_fault)
                   & (iptw_vaddr_stable[63:2] == fva[63:2]);

`ifdef BP_PREDECODE_Q
`ifndef BP_JAL
    `error "BP_PREDECODE_Q is a predictor timing option (needs BP_JAL)"
`endif
    // BP_PREDECODE_Q (200 MHz plan, T-I$ family, 2026-10-15): one register stage P between the I$
    // and the FIFO push. The push-side predecode, the predicted target adder, the RAS op and the
    // FIFO write read P's flops instead of the I$ data (tag BRAM -> HitWay -> way/word select ->
    // predecode -> c_va + imm -> q_pt / pr_tgt was -2.56 ns at 5 ns). Every word reaches the FIFO
    // one cycle later, so every fetch redirect (incl. a predicted-taken jump) costs +1 cycle.
    // P is loaded from a live C completion (c_push) and pushed the next cycle unless that cycle
    // redirects (a predicted redirect then drops the wrong-path word in P, exactly as it kills C).
    // A faulting word in P blocks commits like a faulting C completion does, so the stream still
    // ends at the earliest fault; walks wait for P to empty.
    logic [31:0] p_data;
    logic [63:0] p_va;
    logic        p_half, p_pf, p_af;
`ifdef BP_BHT
    logic [2:0]  p_bht [2];
`endif
`ifdef BP_BTB
    logic        p_btb_hit [2];
    logic [63:0] p_btb_tgt [2];
`endif
    wire         p_fault = p_pf | p_af;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) p_v <= 1'b0;
        else          p_v <= c_push;
    always_ff @(posedge clk)
        if (c_push) begin
            p_data <= icache_rdata; p_va <= c_va; p_half <= c_half;
            p_pf <= c_pf; p_af <= ~c_pf & (c_pma | c_pmp_e | c_err);
`ifdef BP_BHT
            p_bht[0] <= c_bht[0]; p_bht[1] <= c_bht[1];
`endif
`ifdef BP_BTB
            p_btb_hit[0] <= c_btb_hit[0]; p_btb_hit[1] <= c_btb_hit[1];
            p_btb_tgt[0] <= c_btb_tgt[0]; p_btb_tgt[1] <= c_btb_tgt[1];
`endif
        end
    wire        s_push  = p_v & ~fetch_redir;
    wire [31:0] s_data  = p_data;
    wire [63:0] s_va    = p_va;
    wire        s_half  = p_half, s_pf = p_pf, s_af = p_af, s_fault = p_fault;
`ifdef BP_BHT
    wire [2:0]  s_bht [2];  assign s_bht[0] = p_bht[0]; assign s_bht[1] = p_bht[1];
`endif
`ifdef BP_BTB
    wire        s_btb_hit [2];  assign s_btb_hit[0] = p_btb_hit[0]; assign s_btb_hit[1] = p_btb_hit[1];
    wire [63:0] s_btb_tgt [2];  assign s_btb_tgt[0] = p_btb_tgt[0]; assign s_btb_tgt[1] = p_btb_tgt[1];
`endif
`else
    wire        s_push  = c_push;
    wire [31:0] s_data  = icache_rdata;
    wire [63:0] s_va    = c_va;
    wire        s_half  = c_half, s_pf = c_pf, s_af = ~c_pf & (c_pma | c_pmp_e | c_err), s_fault = c_fault;
`ifdef BP_BHT
    wire [2:0]  s_bht [2];  assign s_bht[0] = c_bht[0]; assign s_bht[1] = c_bht[1];
`endif
`ifdef BP_BTB
    wire        s_btb_hit [2];  assign s_btb_hit[0] = c_btb_hit[0]; assign s_btb_hit[1] = c_btb_hit[1];
    wire [63:0] s_btb_tgt [2];  assign s_btb_tgt[0] = c_btb_tgt[0]; assign s_btb_tgt[1] = c_btb_tgt[1];
`endif
`endif
    // push (one source at a time: the C/P word and a walk are never both live)
    wire        push      = s_push | wk_fault;
    wire [31:0] push_data = s_data;         // unqualified: a fault entry's data is never read (timing: no Hit-
                                            // derived select on SRAM -> FIFO; final review, Opus 6)
    wire        push_pf   = s_push ? s_pf : hptw_instr_page_fault;
    wire        push_af   = s_push ? s_af : hptw_instr_access_fault;
    wire [63:0] push_va   = s_push ? s_va : fva;
    wire        push_half = s_push ? s_half : fva_half;
`ifdef BP_JAL
    // ---- push-side predecode of the arriving word (CVA6 instr_scan style) ----
    // Which halfwords begin an instruction follows from where the word is entered (c_half after a
    // redirect into its upper half) and whether the previous word's upper half began a 32-bit one.
    wire [31:0] pw       = s_data;
    wire        start_lo = ~s_half & ~ps_strad;
    wire        lo_comp  = (pw[1:0]   != 2'b11);
    wire        hi_comp  = (pw[17:16] != 2'b11);
    wire        hi_start = start_lo ? lo_comp : 1'b1;
    wire        ps_strad_n = hi_start & ~hi_comp;
    wire        lo_jal   = start_lo & (pw[6:0] == 7'b1101111);                          // jal (full word)
    wire        lo_cj    = start_lo & (pw[1:0] == 2'b01) & (pw[15:13] == 3'b101);       // c.j (RV64: no c.jal)
    wire        hi_cj    = hi_start & (pw[17:16] == 2'b01) & (pw[31:29] == 3'b101);
    wire [63:0] imm_j    = {{44{pw[31]}}, pw[19:12], pw[20], pw[30:21], 1'b0};
    wire [63:0] imm_cjl  = {{53{pw[12]}}, pw[8], pw[10:9], pw[6], pw[7], pw[2], pw[11], pw[5:3], 1'b0};
    wire [63:0] imm_cjh  = {{53{pw[28]}}, pw[24], pw[26:25], pw[22], pw[23], pw[18], pw[27], pw[21:19], 1'b0};
`ifdef BP_RAS
    // ---- calls / returns (link = x1 or x5) ----
    function automatic logic is_link(input logic [4:0] r); return (r == 5'd1) | (r == 5'd5); endfunction
    wire [4:0]  lo_rd    = pw[11:7],  lo_rs1 = pw[19:15];
    wire        lo_jalr  = start_lo & (pw[6:0] == 7'b1100111) & (pw[14:12] == 3'b000);
    wire        lo_jalcall = lo_jal & is_link(lo_rd);
    // 32-bit jalr: pop if rs1 is a link and rd is not that same link; push if rd is a link
    wire        lo_jr_pop  = lo_jalr & is_link(lo_rs1) & ~(is_link(lo_rd) & (lo_rd == lo_rs1));
    wire        lo_jr_push = lo_jalr & is_link(lo_rd);
    // c.jr (1000 rs1 00000 10) / c.jalr (1001 rs1 00000 10, rd = x1); rs1 != 0
    wire        lo_cjr   = start_lo & (pw[1:0] == 2'b10) & (pw[15:12] == 4'b1000) & (pw[6:2] == 5'd0) & (pw[11:7] != 5'd0);
    wire        lo_cjalr = start_lo & (pw[1:0] == 2'b10) & (pw[15:12] == 4'b1001) & (pw[6:2] == 5'd0) & (pw[11:7] != 5'd0);
    wire        hi_cjr   = hi_start & (pw[17:16] == 2'b10) & (pw[31:28] == 4'b1000) & (pw[22:18] == 5'd0) & (pw[27:23] != 5'd0);
    wire        hi_cjalr = hi_start & (pw[17:16] == 2'b10) & (pw[31:28] == 4'b1001) & (pw[22:18] == 5'd0) & (pw[27:23] != 5'd0);
    wire        lo_c_pop  = (lo_cjr & is_link(pw[11:7]))  | (lo_cjalr & (pw[11:7]  == 5'd5));
    wire        hi_c_pop  = (hi_cjr & is_link(pw[27:23])) | (hi_cjalr & (pw[27:23] == 5'd5));
    // the low half ends the word for the RAS scan if it is any unconditional jump
    wire        lo_uncond = lo_jal | lo_cj | lo_jalr | lo_cjr | lo_cjalr;
    wire        lo_pop    = lo_jr_pop | lo_c_pop;
    wire        lo_push   = lo_jalcall | lo_jr_push | lo_cjalr;
    wire        ras_top_v = ras_v[ras_tos];
    wire [63:0] ras_top   = ras_a[ras_tos];
    // a return is predicted only with a valid top and (32-bit) a zero immediate
    wire        lo_ret_pred = lo_pop & ras_top_v & (~lo_jalr | (pw[31:20] == 12'd0));
    wire        hi_ret_pred = hi_c_pop & ras_top_v;
`ifdef BP_BTB
    // other indirect jumps (not returns): the BTB target of the slot
    wire        lo_ind_pred = (lo_jalr | lo_cjr | lo_cjalr) & ~lo_pop & s_btb_hit[0];
    wire        hi_ind_pred = (hi_cjr | hi_cjalr) & ~hi_c_pop & s_btb_hit[1];
`else
    wire        lo_ind_pred = 1'b0, hi_ind_pred = 1'b0;
`endif
`endif
`ifdef BP_BHT
    // conditional branches: beq.. (full word at the low half; a 32-bit branch at the upper half
    // straddles and is not predicted), c.beqz / c.bnez at either half. Direction: the BHT counter if
    // the slot is valid, else static (backward = taken).
    wire        lo_br    = start_lo & (pw[6:0] == 7'b1100011);
    wire        lo_cb    = start_lo & (pw[1:0] == 2'b01) & (pw[15:14] == 2'b11);
    wire        hi_cb    = hi_start & (pw[17:16] == 2'b01) & (pw[31:30] == 2'b11);
    wire [63:0] imm_b    = {{52{pw[31]}}, pw[7], pw[30:25], pw[11:8], 1'b0};
    wire [63:0] imm_cbl  = {{56{pw[12]}}, pw[6:5], pw[2], pw[11:10], pw[4:3], 1'b0};
    wire [63:0] imm_cbh  = {{56{pw[28]}}, pw[22:21], pw[18], pw[27:26], pw[20:19], 1'b0};
    wire        dir_lo   = s_bht[0][2] ? s_bht[0][1] : (lo_br ? pw[31] : pw[12]);
    wire        dir_hi   = s_bht[1][2] ? s_bht[1][1] : pw[28];
`ifdef BP_RAS
    wire        pd_lo    = lo_jal | lo_cj | ((lo_br | lo_cb) & dir_lo) | lo_ret_pred | lo_ind_pred;
    // the upper half is only reached when the low half did not end the word
    wire        pd_hi    = ~lo_uncond & ~pd_lo & (hi_cj | (hi_cb & dir_hi) | hi_ret_pred | hi_ind_pred);
    wire [63:0] imm_lo   = lo_jal ? imm_j : lo_cj ? imm_cjl : lo_br ? imm_b : imm_cbl;
    wire [63:0] imm_hi   = hi_cj ? imm_cjh : imm_cbh;
    // RAS op of the word: the low half's, else (low half not a jump) the upper half's
    wire        r_lo     = lo_pop | lo_push;
    wire        r_hi     = ~lo_uncond & ~pd_lo & (hi_c_pop | hi_cjalr);
    wire        r_pop    = r_lo ? lo_pop  : hi_c_pop;
    wire        r_push   = r_lo ? lo_push : hi_cjalr;
    wire [63:0] r_addr   = r_lo ? (s_va + (lo_comp ? 64'd2 : 64'd4)) : (s_va + 64'd4);
    wire        r_op     = s_push & ~s_fault & (r_lo | r_hi);
    wire [2:0]  r_tos1   = r_pop ? ras_tos - 3'd1 : ras_tos;            // after the pop
    wire [2:0]  r_tos2   = r_push ? r_tos1 + 3'd1 : r_tos1;             // after the push
`else
    wire        pd_lo    = lo_jal | lo_cj | ((lo_br | lo_cb) & dir_lo);
    wire        pd_hi    = hi_cj | (hi_cb & dir_hi);
    wire [63:0] imm_lo   = lo_jal ? imm_j : lo_cj ? imm_cjl : lo_br ? imm_b : imm_cbl;
    wire [63:0] imm_hi   = hi_cj ? imm_cjh : imm_cbh;
`endif
`else
    wire        pd_lo    = lo_jal | lo_cj;
    wire        pd_hi    = hi_cj;
    wire [63:0] imm_lo   = lo_jal ? imm_j : imm_cjl;
    wire [63:0] imm_hi   = imm_cjh;
`endif
    wire        pd_hit   = s_push & ~s_fault & (pd_lo | pd_hi);
`ifdef BP_RAS
    wire        pd_ret   = pd_lo ? lo_ret_pred : hi_ret_pred;
    wire        pd_ind   = pd_lo ? lo_ind_pred : hi_ind_pred;
    wire [63:0] pd_tgt   = pd_ret ? ras_top
                         : pd_ind ? (pd_lo ? s_btb_tgt[0] : s_btb_tgt[1])
                         : pd_lo ? (s_va + imm_lo) : (s_va + 64'd2 + imm_hi);
`else
    wire [63:0] pd_tgt   = pd_lo ? (s_va + imm_lo) : (s_va + 64'd2 + imm_hi);
`endif
`endif

    // fence.i: a request killed by the fence that completes after the barrier released may have
    // installed a line after the final invalidate; invalidate once more, in the next cycle (registered:
    // the I$ ACK depends combinationally on its invalidate input), and request nothing in that cycle
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) inval_q <= 1'b0;
        else          inval_q <= inval_next;   // fence.i-killed refill landed, or an errored refill (F2), also
                                                 // under a redirect (the line stays installed otherwise): after
                                                 // WRITE_LINE, and no C read is live then (no commit in the
                                                 // inval_next cycle, nor in the inval_q cycle: want has ~inval_q)
    assign ifu_icache_inval = inval_q;

    // ------------------------------------------------------------------------------------------
    // Aligner (spec 3.5)
    // ------------------------------------------------------------------------------------------
    wire [PW-1:0] q_rd1 = inc(q_rd);
    wire          hv    = (q_occ != '0);
    wire          nv    = (q_occ > (PW+1)'(1));
    wire [63:0]   h_va  = q_va[q_rd];
    wire [31:0]   h_d   = q_data[q_rd];
    wire          h_flt = q_pf[q_rd] | q_af[q_rd];
    wire          eo    = off | q_half[q_rd];
    wire [31:0]   n_d   = q_data[q_rd1];
    wire          n_flt = q_pf[q_rd1] | q_af[q_rd1];

    logic [15:0] decomp_in;
    logic [31:0] decomp_out;
    decompressor decompressor_inst (
        .mxl_misa (misa_csr_reg[63:62] == 2'b01),
        .ins_16   (decomp_in),
        .ins_32   (decomp_out)
    );
    assign decomp_in = eo ? h_d[31:16] : h_d[15:0];

    wire [63:0] h_va2 = h_va + 64'd2, h_va4 = h_va + 64'd4, h_va6 = h_va + 64'd6;
    typedef enum logic [2:0] {T_NONE, T_FAULT_H, T_C_LO, T_W_LO, T_C_HI, T_WAIT, T_FAULT_N, T_STRADDLE} tok_t;
    tok_t        tk;
    logic [63:0] t_pc;
    logic [31:0] t_inst;
    logic        t_comp, t_pf, t_af;
    always_comb begin
        tk = T_NONE; t_pc = h_va; t_inst = 32'h00000013; t_comp = 1'b0; t_pf = 1'b0; t_af = 1'b0;
        if (hv) begin
            t_pc = eo ? h_va2 : h_va;
            if (h_flt) begin
                tk = T_FAULT_H; t_pf = q_pf[q_rd]; t_af = q_af[q_rd];
            end else if (!eo) begin
                if (h_d[1:0] != 2'b11) begin tk = T_C_LO; t_inst = decomp_out; t_comp = 1'b1; end
                else                   begin tk = T_W_LO; t_inst = h_d; end
            end else if (h_d[17:16] != 2'b11) begin
                tk = T_C_HI; t_inst = decomp_out; t_comp = 1'b1;
            end else if (!nv) begin
                tk = T_WAIT;
            end else if (n_flt) begin
                tk = T_FAULT_N; t_pf = q_pf[q_rd1]; t_af = q_af[q_rd1];
            end else begin
                tk = T_STRADDLE; t_inst = {n_d[15:0], h_d[31:16]};
            end
        end
    end
    wire        tok_valid = (tk != T_NONE) & (tk != T_WAIT);
`ifdef BP_JAL
    // the token at the predicted position of the head word carries the prediction and ends the word
    wire        h_pv   = hv & q_pv[q_rd];
    wire        t_pred = h_pv & (q_ph[q_rd] ? (tk == T_C_HI) : ((tk == T_W_LO) | (tk == T_C_LO)));
    // push and aligner parses disagree: a low-half prediction while the aligner is in the upper half,
    // or an upper-half prediction behind a 32-bit low-half instruction (both would splice the wrong path)
    assign resync  = h_pv & ~h_flt & ( (~q_ph[q_rd] & eo)
                                     | ( q_ph[q_rd] & ((tk == T_W_LO) | (tk == T_STRADDLE) | (tk == T_WAIT))) );
    wire        out_valid = tok_valid & ~fault_done & ~resync;
`else
    wire        t_pred = 1'b0;

    // The visible output is not gated by the redirect (that would close a combinational loop through
    // the trap logic, which reads inst_valid_if2): every redirect kind also clears IF2/ID in the
    // controller (if_id_reg_clr: branch, trap, xRET, dbg_ret, fence.i, sfence.vma incl. satp writes).
    // Consumption is gated by both, so nothing is consumed in a redirect cycle.
    wire        out_valid = tok_valid & ~fault_done;
`endif
    wire        transfer  = out_valid & if_id_reg_en & ~if_id_reg_clr & ~redirect_any;
    // next PC from parallel adders on the head address (no carry chain behind the decoded length)
    wire [63:0] t_pc_next = eo ? (t_comp ? h_va4 : h_va6) : (t_comp ? h_va2 : h_va4);
    wire        pop       = transfer & ((tk == T_W_LO) | (tk == T_C_HI) | (tk == T_STRADDLE) | t_pred);
`ifdef BP_RAS
    // pointer after this token's own op: a token at or past its word's op position sees the op
    wire        t_hi      = eo;                                         // token starts in the upper half
    wire [2:0]  t_rptr    = (hv & q_rop[q_rd] & (q_roh[q_rd] ? t_hi : 1'b1)) ? q_rp1[q_rd] : q_rp0[q_rd];
`endif

    // ------------------------------------------------------------------------------------------
    // Sequential state
    // ------------------------------------------------------------------------------------------
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            fva <= RESET_PC; fva_half <= 1'b0; cursor <= RESET_PC; sel_hptw_q <= 1'b0;
            {c_v, c_killed, c_first, c_pf, c_pma, c_pmp, c_half, c_fik} <= '0; c_va <= '0; c_pa <= '0;
            {wk_valid, wk_killed, wk_busy_seen} <= '0;
            {fault_stop, fault_done} <= '0;
            q_rd <= '0; q_wr <= '0; q_occ <= '0; off <= 1'b0;
        end else begin
            sel_hptw_q <= sel_hptw;

            // ---- stage C record ----
            if (commit) begin
                c_v <= 1'b1; c_killed <= 1'b0; c_first <= 1'b1; c_fik <= 1'b0;
                c_va <= fva; c_half <= fva_half; c_pa <= current_pc_if[55:0];
                c_pf <= instr_page_fault_if; c_pma <= ~instr_page_fault_if & immu_pma_af; c_pmp <= 1'b0;
`ifdef BP_BHT
                c_bht[0] <= bht[fva[8:2]][0]; c_bht[1] <= bht[fva[8:2]][1];
`endif
`ifdef BP_BTB
                for (int k = 0; k < 2; k++) begin
                    c_btb_hit[k] <= btb_v[fva[6:2]][k] & (btb_tag[fva[6:2]][k] == fva[14:7]);
                    c_btb_tgt[k] <= btb_tgt[fva[6:2]][k];
                end
`endif
            end else if (c_done) begin
                c_v <= 1'b0;
            end else if (c_v) begin
                if (c_first) begin c_first <= 1'b0; c_pmp <= immu_pmp_af; end
                if (fetch_redir) begin c_killed <= 1'b1; c_fik <= c_fik | fenceiM; end
            end

            // ---- walk record ----
            if (iwalk_start & ~wk_valid) begin
                wk_valid <= 1'b1; wk_killed <= fetch_redir; wk_busy_seen <= 1'b0;
            end else if (wk_valid) begin
                if (fetch_redir) wk_killed <= 1'b1;
                if (sel_hptw) wk_busy_seen <= 1'b1;
                // walker back to idle; or (defensive) it never went busy after the recorded start, which
                // the walker contract forbids (asserted below) but which must not block fetch forever
                else if (wk_busy_seen | wk_first) wk_valid <= 1'b0;
            end

            // ---- fetch address, stream state ----
            if (redirect_any) begin
                fva <= {redir_target[63:2], 2'b00}; fva_half <= redir_target[1];
                cursor <= redir_target;
                fault_stop <= 1'b0; fault_done <= 1'b0;
                q_rd <= '0; q_wr <= '0; q_occ <= '0; off <= 1'b0;
`ifdef BP_JAL
            end else if (resync) begin
                // refetch from the head token; nothing transfers this cycle (out_valid = 0)
                fva <= {t_pc[63:2], 2'b00}; fva_half <= t_pc[1];
                fault_stop <= 1'b0; fault_done <= 1'b0;
                q_rd <= '0; q_wr <= '0; q_occ <= '0; off <= 1'b0;
`endif
            end else begin
`ifdef BP_JAL
                if (pred_redir) begin fva <= {pr_tgt[63:2], 2'b00}; fva_half <= pr_tgt[1]; end
                else
`endif
                if (commit) begin fva <= fva + 64'd4; fva_half <= 1'b0; end
                if (push & (push_pf | push_af)) fault_stop <= 1'b1;
                if (transfer & ((tk == T_FAULT_H) | (tk == T_FAULT_N))) fault_done <= 1'b1;
                if (transfer) cursor <= t_pc_next;
`ifdef BP_JAL
                if (transfer & t_pred) cursor <= q_pt[q_rd];
`endif
                // aligner offset
                if (transfer & t_pred) off <= 1'b0;   // the predicted token ends its word (BP_JAL)
                else if (transfer) begin
                    case (tk)
                        T_C_LO:     off <= 1'b1;
                        T_W_LO,
                        T_C_HI:     off <= 1'b0;
                        T_STRADDLE: off <= 1'b1;            // the next word's low parcel was used
                        default:    ;
                    endcase
                end
                // FIFO pointers
                if (push) q_wr <= inc(q_wr);
                if (pop)  q_rd <= inc(q_rd);
                q_occ <= q_occ + (PW+1)'(push) - (PW+1)'(pop);
            end
        end
    end
    always_ff @(posedge clk)
        if (push & ~redirect_any) begin
            q_va[q_wr] <= push_va; q_data[q_wr] <= push_data; q_pf[q_wr] <= push_pf; q_af[q_wr] <= push_af;
            q_half[q_wr] <= push_half;
`ifdef BP_JAL
            q_pv[q_wr] <= pd_hit; q_ph[q_wr] <= ~pd_lo; q_pt[q_wr] <= pd_tgt;
`endif
`ifdef BP_RAS
            q_rp0[q_wr] <= ras_tos; q_rp1[q_wr] <= r_op ? r_tos2 : ras_tos;
            q_rop[q_wr] <= r_op;    q_roh[q_wr] <= ~r_lo;
`endif
        end
`ifdef BP_BHT
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) begin
            for (int r = 0; r < BHT_ROWS; r++) begin bht[r][0] <= 3'b010; bht[r][1] <= 3'b010; end
        end else if (bht_upd_v & ~core_halted) begin
            automatic logic [1:0] ctr = bht[bht_upd_pc[8:2]][bht_upd_pc[1]][1:0];
            bht[bht_upd_pc[8:2]][bht_upd_pc[1]] <=
                {1'b1, bht_upd_taken ? ((ctr == 2'b11) ? ctr : ctr + 2'b01)
                                     : ((ctr == 2'b00) ? ctr : ctr - 2'b01)};
        end
`endif
`ifdef BP_BTB
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) begin
            for (int r = 0; r < BTB_ROWS; r++) for (int k = 0; k < 2; k++) btb_v[r][k] <= 1'b0;
        end else if (fenceiM | sfencevmaM | satp_wr_mem | dbg_ret) begin
            for (int r = 0; r < BTB_ROWS; r++) for (int k = 0; k < 2; k++) btb_v[r][k] <= 1'b0;
        end else if (btb_upd_v & ~core_halted) begin
            btb_v[btb_upd_pc[6:2]][btb_upd_pc[1]] <= 1'b1;
        end
    always_ff @(posedge clk)
        if (btb_upd_v & ~core_halted) begin
            btb_tag[btb_upd_pc[6:2]][btb_upd_pc[1]] <= btb_upd_pc[14:7];
            btb_tgt[btb_upd_pc[6:2]][btb_upd_pc[1]] <= btb_upd_tgt;
        end
`endif
`ifdef BP_RAS
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) begin
            ras_tos <= '0;
            for (int i = 0; i < RAS_D; i++) begin ras_v[i] <= 1'b0; ras_a[i] <= '0; end
        end else if (pc_sel_mem_v) begin
            ras_tos <= ras_restore_ptr;          // mispredict in MEM: back to that instruction's pointer
        end else if (r_op) begin
            if (r_pop & ~r_push) ras_v[ras_tos] <= 1'b0;
            if (r_push) begin ras_a[r_tos2] <= r_addr; ras_v[r_tos2] <= 1'b1; end
            ras_tos <= r_tos2;
        end
`endif
`ifdef BP_JAL
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) begin
            pr_v <= 1'b0; pr_tgt <= '0; ps_strad <= 1'b0;
        end else begin
            pr_v   <= pd_hit;                    // one-shot: c_push already excludes every redirect
            pr_tgt <= pd_tgt;
            // the stream restarts at a word boundary (or its upper half, c_half) after any redirect;
            // a predicted word ends the stream too (the next word pushed is the target's)
            if (redirect_any | resync | pred_redir)  ps_strad <= 1'b0;
            else if (push)                           ps_strad <= (push_pf | push_af | pd_hit) ? 1'b0 : ps_strad_n;
        end
`endif

    // ------------------------------------------------------------------------------------------
    // Outputs
    // ------------------------------------------------------------------------------------------
    assign icache_req            = c_rw;           // C reads until it completes, even if killed (spec 4.2)
    assign icache_nextset        = fva[11:0];      // A index (bits 11:5 inside the page offset)
    assign icache_pa             = c_pa[31:0];     // F8: a C access implies an executable PA (< 4 GiB)
    assign corrected_pc_if1      = fva;      // address translated by the I-MMU
    assign current_pc_if1        = cursor;   // next architectural instruction (cinst_pc fallback)
    assign next_pc_if1           = redirect_any ? redir_target : cursor;
    assign current_pc_if2        = t_pc;
    assign corrected_pc_if2      = t_pc;
    assign inst_if2_uncomp       = t_inst;
    assign is_comp_if2           = t_comp;
    assign inst_valid_if2        = out_valid;
    assign if2_id_bus_i          = '{current_pc: t_pc, pc_plus_4: t_pc_next, inst: t_inst,
                                     inst_valid: out_valid, final_instr_pf: t_pf, final_instr_af: t_af,
                                     final_instr_fhi: (tk == T_FAULT_N)
`ifdef BP_JAL
                                     , pred_taken: t_pred, pred_target: q_pt[q_rd]
`ifdef BP_RAS
                                     , ras_ptr: t_rptr
`endif
`elsif BP_PLUMB
                                     , pred_taken: 1'b0, pred_target: 64'd0
`endif
                                     };
    assign prv_fetch_busy        = (tk == T_WAIT);
    assign if_fault_pending_q    = fault_stop;

`ifdef C2_IFU_TRACE
    // per-cycle trace for debugging (not part of any normal build)
    always_ff @(posedge clk) if (reset_n)
        $display("[IFU] %0t fva=%h cur=%h c=%b%b%b%b c_va=%h wk=%b occ=%0d off=%b tk=%0d t_pc=%h out=%b xfer=%b en=%b clr=%b redir=%b fstop=%b fdone=%b commit=%b cstall=%b ack=%b sel=%b itlb=%b",
                 $time, fva, cursor, c_v, c_killed, c_first, c_rw, c_va, wk_valid, q_occ, off, tk, t_pc,
                 out_valid, transfer, if_id_reg_en, if_id_reg_clr, redirect_any, fault_stop, fault_done,
                 commit, icache_cstall, icache_ack, sel_hptw, ITLBMissF_o);
`endif
    // unused inputs and bit ranges (kept for the common port list / full-width buses)
    wire _unused = &{1'b0, current_pc_if[63:56], c_pa[55:32],
                     misa_csr_reg[61:0], iptw_vaddr_stable[1:0], n_d[31:16]};

    // ------------------------------------------------------------------------------------------
    // Invariants (spec 3.9), checked in every simulation
    // ------------------------------------------------------------------------------------------
`ifndef SYNTHESIS
    logic        exp_v;
    logic [63:0] exp_pc;
    always_ff @(posedge clk) if (reset_n) begin
`ifdef BP_PREDECODE_Q
        assert ((int'(q_occ) + int'(c_v) + int'(p_v)) <= DEPTH)
            else $error("ifu_v2b: credit overflow occ=%0d c=%0d p=%0d", q_occ, c_v, p_v);
        assert (!(wk_valid & p_v)) else $error("ifu_v2b: a walk and a P word both live");
`else
        assert ((int'(q_occ) + int'(c_v)) <= DEPTH)
            else $error("ifu_v2b: credit overflow occ=%0d c=%0d", q_occ, c_v);
`endif
        assert (!(push & ~redirect_any & (q_occ == (PW+1)'(DEPTH)) & ~pop))
            else $error("ifu_v2b: push into a full FIFO");
        assert (!(icache_ack & ~c_rw)) else $error("ifu_v2b: cache response without a C access");
        assert (!(s_push & wk_fault)) else $error("ifu_v2b: two push sources at once");
        assert (!(wk_valid & c_v)) else $error("ifu_v2b: a walk and a C access both live");
        assert (!(inval_q & c_rw)) else $error("ifu_v2b: I$ invalidate meets a live C read (S4)");
        assert (!(icache_req & (c_pa[55:32] != '0))) else $error("ifu_v2b: C access above 4 GiB (F8)");
        assert (!(transfer & redirect_any)) else $error("ifu_v2b: transfer in a redirect cycle");
        // out_valid is not gated by the redirect (that would close a trap loop): the controller must clear
        // IF/ID on every redirect kind, or a stale token would be taken in a redirect cycle
        assert (!redirect_any || if_id_reg_clr) else $error("ifu_v2b: redirect without an IF/ID clear");
        assert (!(commit & (barrier | sel_hptw | fault_stop | trap_ret_delay | xret_wait_q | redirect_any | inval_q)))
            else $error("ifu_v2b: A committed while blocked");
        assert (!(transfer & fault_done)) else $error("ifu_v2b: transfer after a delivered fault");
        assert (!(tk == T_STRADDLE) || (q_va[q_rd1] == h_va + 64'd4))
            else $error("ifu_v2b: straddle across non-consecutive words");
        assert (!redirect_any || !redir_target[0]) else $error("ifu_v2b: odd redirect target");
    end
    // C is frozen while the cache stalls (S7: moving PAdr mid-refill installs the line under the new address)
    logic        c_hold_q;
    logic [55:0] c_pa_q;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) begin c_hold_q <= 1'b0; c_pa_q <= '0; end
        else          begin c_hold_q <= c_v & icache_cstall; c_pa_q <= c_pa; end
    always_ff @(posedge clk) if (reset_n & c_hold_q)
        assert (c_v && c_pa == c_pa_q) else $error("ifu_v2b: C changed during a stall");
    // every recorded walk is accepted: the walker is busy in the cycle after iwalk_start (a record for a
    // walk that never ran would block fetch forever: wk_valid is released only after busy -> idle)
    always_ff @(posedge clk) if (reset_n & wk_first)
        assert (sel_hptw) else $error("ifu_v2b: walk recorded but the walker did not start");
    // every transferred instruction is at the expected PC: the redirect target first, then pc_next
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n)          exp_v <= 1'b0;
        else begin
            if (redirect_any)  begin exp_v <= 1'b1; exp_pc <= redir_target; end
            else if (transfer) begin exp_v <= 1'b1; exp_pc <= t_pred ? q_pt[q_rd] : t_pc_next; end
        end
    always_ff @(posedge clk) if (reset_n & transfer & exp_v)
        assert (t_pc == exp_pc) else $error("ifu_v2b: PC sequence broken %h != %h", t_pc, exp_pc);
`ifdef BP_JAL
    // push-side and aligner parses must agree (resync is a safety net, not an expected path)
    always_ff @(posedge clk) if (reset_n & resync)
        assert (0) else $error("ifu_v2b: BP resync at %h (push/aligner parse mismatch)", t_pc);
    // a predicted token is really a jal / c.j
    always_ff @(posedge clk) if (reset_n & transfer & t_pred)
        assert ((t_inst[6:0] == 7'b1101111) | (t_inst[6:0] == 7'b1100011) | (t_inst[6:0] == 7'b1100111))
            else $error("ifu_v2b: predicted token %h at %h is not a jal / branch", t_inst, t_pc);
    int unsigned bp_pred_cnt = 0, bp_resync_cnt = 0;
    always_ff @(posedge clk) if (reset_n) begin
        if (transfer & t_pred) bp_pred_cnt <= bp_pred_cnt + 1;
        if (resync)            bp_resync_cnt <= bp_resync_cnt + 1;
    end
    final $display("[BP] ifu_v2b: %0d predicted-taken jumps/branches delivered, %0d resyncs", bp_pred_cnt, bp_resync_cnt);
`endif
`endif

endmodule
