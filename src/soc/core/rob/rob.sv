  `define ROB_ST_READY (lsu_st_rob_id == head && lsu_st_comp_valid)

module rob #(
  parameter DEPTH = 64, 
  parameter PTR_WIDTH = $clog2(DEPTH)
)(
    input logic        clk, 
    input logic        reset_n, 

    // signals from the decode stage 
    input logic        valid_id, 
    input logic [4:0]  rd_id,
    input logic [63:0] pc_id,
    // Compression-aware SEQUENTIAL next PC of the dispatching instruction
    // (pc_plus_4_id = pc+2 for an RVC instruction, pc+4 otherwise).  Needed because
    // `next_pc` below is written ONLY for redirecting instructions, so it is stale for
    // a plain `add`, and `pc_id + 4` is wrong by 2 bytes for every compressed one.
    input logic [63:0] seq_next_pc_id,
    input logic        reg_write_id, 
    input logic        is_store_id,
    input logic        is_atomic_id,
`ifdef tracer
    input logic [31:0] inst_id,
    input logic [63:0] reg_rdata1_wb,
    input logic [63:0] reg_rdata2_wb,
    input logic [4:0]  rs1_wb,
    input logic [4:0]  rs2_wb,
    output logic [31:0] commit_inst,
    output logic [63:0] commit_rdata1,
    output logic [63:0] commit_rdata2,
    output logic [4:0]  commit_rs1,
    output logic [4:0]  commit_rs2,
    output logic [63:0] commit_pc,
`elsif HIWORDPROBE
    // HIWORDPROBE: surface the retiring instr PC without the full tracer port set.
    output logic [63:0] commit_pc,
`endif
    // signals back to the decode stage
    output logic [$clog2(DEPTH) -1:0] next_rob_id,
    output logic       rob_stall, 
    output logic       rob_empty,

    // signals from the memory stage 
    input logic                      pc_sel_mem, 
    input logic                      trap_mret_mem,
    input logic                      trap_sret_mem,
    input logic [$clog2(DEPTH) -1:0] rob_id_mem,
    input logic [63:0]               next_pc_mem,
    input logic                      exception_mem,
    input logic [5:0]                exception_code_mem,
    input logic [63:0]               mtval_mem,  // mtval to store with exception
    
    // signals from the writeback stage
    input logic                      complete_wb,
    input logic [$clog2(DEPTH) -1:0] rob_id_wb,
    input logic [63:0]               rd_data_wb,

    // signals from the lsu for load/store completion
    // AMO: flip is_store on ROB entry
    input logic                      lsu_amo_set_store,
    input logic [$clog2(DEPTH) -1:0] lsu_amo_rob_id,

    input logic                      lsu_complete,
    input logic [$clog2(DEPTH) -1:0] lsu_rob_id,
`ifdef ROB_GEN_TAG
    // Generation tag returned with the load completion (captured by the LSU at enqueue).
    input  logic [2:0]               lsu_rob_gen,
    // Combinational lookup so the LSU can capture the tag of the rob_id it is enqueuing.
    input  logic [$clog2(DEPTH) -1:0] gen_query_id,
    output logic [2:0]               gen_query_val,
`endif
    input logic [$clog2(DEPTH) -1:0] lsu_st_rob_id,  // always comp_q head rob_id; used for store commit check
    input logic [63:0]               lsu_rd_data,
`ifdef LSUACC
    // LSUACC (2026-08-07): export the ACCEPT decision for the load-completion port.
    // A witness that samples `lsu_complete` alone records completions the ROB REJECTED
    // (range/valid/!complete/gen guard at the write site), which makes any
    // "commit != lsu_data" comparison ambiguous. Mirror the guard instead of guessing.
    output logic                     lsu_accept_o,
`endif
    input logic                      lsu_rob_stall,
    input logic                      lsu_st_comp_valid,

    // signals from the multiply unit for direct completion
    input logic                      mul_complete,
    input logic [$clog2(DEPTH) -1:0] mul_rob_id,
    input logic [63:0]               mul_rd_data,
    
    // signals from the div unit for direct completion
    input logic                      div_complete,
    input logic [$clog2(DEPTH) -1:0] div_rob_id,
    input logic [63:0]               div_rd_data,

    // Trap flush: full ROB reset when trap fires from commit
    input logic                      trap_flush,

    // SFENCE.VMA / FENCE.I flush: invalidate younger ROB entries (like branch redirect)
    input logic                      sfencevmaM,
    input logic                      fenceiM,

    // signals to the regsiter file for final commit 
    output logic                      commit_reg,
    output logic [4:0]                commit_rd,
    output logic [$clog2(DEPTH) -1:0] commit_rob_id,
    output logic [63:0]               commit_data,

    // signals to the lsu for store commit
    output logic                      commit_store,
    output logic                      commit_is_atomic,

    // signal to the fetch stage for branch/exception handling
    output logic                      commit_pc_select,
    output logic                      commit_trap_mret,
    output logic                      commit_trap_sret,
    output logic [63:0]               commit_next_pc,
    output logic [63:0]               commit_seq_next_pc,   // pc+2/pc+4 of the retiring instr
    output logic                      commit_exception,
    output logic [5:0]                commit_exception_code,
    output logic [63:0]               commit_exception_pc,
    output logic [63:0]               commit_mtval,

    // rob read from the decode stage (for operands)

    input logic [$clog2(DEPTH) -1:0] rs1_rob_id,
    input logic [$clog2(DEPTH) -1:0] rs2_rob_id,
    output logic                     rob_rs1_ready,
    output logic                     rob_rs2_ready,
    output logic [63:0]               rob_rs1_data,
    output logic [63:0]               rob_rs2_data,
`ifdef FWD_GEN_FIX
    // 2026-08-06 FIX: generation-compare on the operand forward-read (the recycled-slot hole,
    // proven on silicon: a replayed store's base read served an OLDER frame's s0). Consumers
    // carry the gen captured when the RST mapping was made; ready now requires a gen match.
    input  logic [2:0]                rs1_gen_i,
    input  logic [2:0]                rs2_gen_i,
    input  logic [$clog2(DEPTH)-1:0]  gen_query2_id,   // EXE-stage rob_id (RST insert)
    output logic [2:0]                gen_query2_val,
`endif

    output logic [4:0]                flush_reg_id, // to flush the rst entry (set the valid bit from 0 to 1)
    output logic                      flush_rst,

    // ROB head pointer — exposed for LSU selective comp_q flush
`ifdef DFAULT_PRECISE
    // DFAULT_PRECISE (2026-09-23): BOOM's "unsafe until proven safe" invariant
    // (v4 rob.scala:441 asserts an instruction marked safe can never later fault).
    // Concordia retires a STORE before its MEM-stage translation pre-check resolves, so a late
    // page fault has no live entry to attach to -- hence the rob_head hack and everything that
    // went wrong with it. Hold that store's OWN entry at the head until the pre-check resolves.
    input logic                      precise_block,
    input logic [PTR_WIDTH-1:0]      precise_block_id,
`endif
`ifdef DFAULT_ATTRIB_FIX
    // DFAULT_ATTRIB_FIX (2026-09-22): liveness query for the deferred store page fault.
    // data_path asks "is the FAULTING store's ROB entry still live?" before deciding whether
    // to stamp the late fault on that entry (precise: older instructions still drain and
    // retire) or to fall back to rob_head (the original behaviour, required when the store
    // has ALREADY retired -- which is exactly why the deferred scheme exists at all).
    input  logic [PTR_WIDTH-1:0]      dfault_q_id,
    output logic                      dfault_q_live,
`endif
    output logic [PTR_WIDTH-1:0]      rob_head_o,
    // ROB current occupancy — exposed so LSU can validate store rob_ids are live
    output logic [$clog2(DEPTH):0]    rob_n_o,
    // Head-is-store signal: 1 when ROB head is a valid store (not yet committed)
    output logic                      rob_head_is_store_o,
`ifdef INT_BOUNDARY_GATE
    // AUDIT-FIX INT1/INT2 (cvw trap.sv:70 InstrValidM, cva6 commit_stage attaches
    // the interrupt to the committing instruction): expose the real instruction-
    // commit boundary = ROB head is valid AND retiring this cycle. An async
    // interrupt may only be taken on this edge so mepc/sepc latch the committing
    // head's PC (commit_exception_pc) instead of the `0` default that results when
    // the head is not retiring (line ~416). Mirror of CVW's InterruptM gate.
    output logic                      rob_head_commit_o,
`endif
`ifdef ROBSTALL_CLASS
    // Sticky classification of WHY the ROB head stopped retiring. See the classifier block
    // below. Read on silicon via custom CSR 0x7C0 from a halted hart.
    output logic [7:0]                rob_stall_code_o,
    // Latched-at-arm context: WHICH instruction never completed, and the ROB state around it.
    output logic [63:0]               rob_stall_pc_o,     // CSR 0x7C2 — the stuck head's PC
    output logic [31:0]               rob_stall_info_o,   // CSR 0x7C3 — head rd/rob_id/occupancy
    output logic [31:0]               rob_disc_o,         // CSR 0x7C5 — discarded-completion witness
`endif
    // Direct valid from LSU: store is at MEM and matches ROB head (bypass comp_q case)
    input  logic                      lsu_st_direct_valid
`ifdef STQ_ROBUST
    // STQ_ROBUST: an INDEPENDENT per-slot generation (not ROB_GEN_TAG's, whose value is
    // queried at MEM instead of carried -- see lib.sv). `rb_next_gen_o` is the generation the
    // instruction being dispatched THIS cycle will own; the ID stage latches it into the
    // pipeline bus so (rob_id, gen) identifies the instance for its whole life.
    ,output logic [`ROB_GEN_W-1:0]    rb_next_gen_o
    // liveness query: is (rb_live_id_i, rb_live_gen_i) still the instance in that slot?
    ,input  logic [$clog2(DEPTH)-1:0] rb_live_id_i
    ,input  logic [`ROB_GEN_W-1:0]    rb_live_gen_i
    ,output logic                     rb_live_o
    ,output logic [`ROB_GEN_W-1:0]    rb_head_gen_o   // generation of the instance at the ROB head
`endif
`ifdef STDBG
    // STORE ACCOUNTING CHAIN (2026-09-18). The reference count everything else must match:
    // stores ALLOCATED a ROB entry at dispatch. Unlike the LSU's `presented` (which edge-
    // detects on rob_id and therefore MERGES two consecutive stores sharing a recycled id),
    // this is exactly one increment per store instruction and cannot alias.
    ,output logic [63:0]              rob_stcnt_o   // {stores dispatched, stores committed}
`endif
);



  // ---------------- ROB Entry definition ----------------
  typedef struct packed {
    logic          valid;
    logic          complete;
`ifdef ROB_GEN_TAG
    // ⭐ 2026-08-04 GENERATION TAG. rob.sv:219 promised a "generation/EPOCH gate" and stated the
    // {in-range & valid & !complete} guard ALONE "cannot catch a slot re-allocated to a live
    // entry" — but no such logic was ever implemented. Without it the ROB cannot distinguish a
    // STALE completion (flushed load, same rob_id, slot since reallocated) from a LEGITIMATE one:
    //   accept blindly -> stale data into a live entry -> CORRUPTION (the historic boot tear)
    //   reject on the guard -> a legitimate completion is DISCARDED -> SILENT HANG
    //     (PROVEN sufficient by the ROB_DROP_INJECT red gate: one dropped completion wedges the
    //      ROB head forever and the core stops retiring with no fault).
    // The tag makes the two cases distinguishable, so stale is rejected AND legitimate is ALWAYS
    // accepted. This is the mechanism that closes BOTH failure modes.
    logic [2:0]    gen;
`endif

    logic [5:0]    rd;
    logic [63:0]   rd_data;

    logic [63:0]   pc;

    logic          pc_select;         // 1 => needs redirect
    logic [63:0]   next_pc;           // target if branch/exception (written ONLY on a redirect)
    logic [63:0]   seq_next_pc;       // sequential next PC, pc+2 or pc+4 (written for EVERY entry)

    logic          exception;         // 1 => exception occurred
    logic          trap_mret;
    logic          trap_sret;
    logic [5:0]    exception_code;    // 6-bit exception code
    logic [63:0]   mtval_value;       // mtval to write to CSR on exception
    logic          is_store;          // is this a store instruction?`
    logic          is_atomic;          // is this an amo instruction?
    logic          reg_write;         // does this instruction write to a register?
`ifdef tracer
    logic [31:0]   inst;              // instruction (for tracing/debugging)
    logic [63:0]   reg_rdata1;
    logic [63:0]   reg_rdata2;
    logic [4:0]    rs1;
    logic [4:0]    rs2;
`endif
  } rob_entry_t;


  logic rob_full;
  logic commit_store_ff;
  logic trap_flush_prev; // 1-cycle delayed trap_flush to suppress stale MEM signals

`ifdef SIM_DEBUG
  integer dbg_cyc; // debug cycle counter
  integer ebreak_watch; // countdown for ebreak-triggered debug window
`endif
  // ---------------- ROB Storage ----------------
`ifdef ROB_GEN_TAG
  // Per-slot generation counter: bumped on every allocation of that slot.
  logic [2:0] slot_gen [DEPTH];
`endif
  rob_entry_t rob_entries [DEPTH];
  logic [PTR_WIDTH-1:0] head, tail;
  logic [$clog2(DEPTH):0] num_entries; // number of valid entries in the ROB
  assign rob_full        = (num_entries == DEPTH);
  assign rob_empty       = (num_entries == 0);
  assign next_rob_id     = tail;
  assign flush_reg_id    = rob_entries[(rob_id_mem+1) % DEPTH].rd; // rd of the instruction after the branch/exception
`ifdef REFIRE_GATE_FIX
  // ANTI-REFIRE ONE-SHOT (2026-07-31): mirror the sfence one-shot (data_path.sv:1014).
  // During a stall the branch/mret is HELD in MEM (frozen exe_mem, exe_mem_reg_en=0)
  // with pc_sel_mem/trap_mret/sret held HIGH continuously -> flush_rst re-fires EVERY
  // cycle -> the RST blind-revalidate (rst.sv:83-90) re-validates a live producer as
  // rob_head drifts (flush_dist grows during the stall) -> the consumer reads a STALE
  // reg_file value = the silicon torn-code-pointer tear. Fire flush_rst ONCE per
  // branch/mret (at the correct boundary); re-arm when the driver leaves MEM.
  // sfencevmaM/fenceiM are ALREADY self-clearing one-shots (data_path), kept as-is.
  logic frst_drv;
  logic frst_seen_q;
  assign frst_drv = pc_sel_mem | trap_mret_mem | trap_sret_mem;
  always_ff @(posedge clk or negedge reset_n)
    if (!reset_n)        frst_seen_q <= 1'b0;
    else if (~frst_drv)  frst_seen_q <= 1'b0;   // re-arm when the branch/mret leaves MEM
    else if (flush_rst)  frst_seen_q <= 1'b1;   // pulse consumed
  assign flush_rst = (frst_drv & ~frst_seen_q) | sfencevmaM | fenceiM;
`else
  assign flush_rst       = pc_sel_mem | trap_mret_mem | trap_sret_mem | sfencevmaM | fenceiM;
`endif
  assign rob_head_o           = head;
`ifdef DFAULT_ATTRIB_FIX
  // Same in-window test the lsu_complete guard uses (rob.sv lsu_accept_o): an entry is live
  // iff it is valid AND its circular distance from head is inside the occupied window.
  wire [PTR_WIDTH-1:0] dfault_q_dist = dfault_q_id - head;
  assign dfault_q_live = rob_entries[dfault_q_id].valid && (dfault_q_dist < num_entries);
`ifdef DFAULT_ATTRIB_DBG
  // Measure the ATTRIBUTION DECISION: is the faulting store's entry live, and is the head
  // older or younger than it? head-older + fallback is the lossy case we are hunting.
  integer dfa_live_n, dfa_dead_n;
  always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n) begin dfa_live_n<=0; dfa_dead_n<=0; end
    else if (exception_mem) begin
      if (dfault_q_live) dfa_live_n <= dfa_live_n + 1; else dfa_dead_n <= dfa_dead_n + 1;
      $display("[DFA] t=%0t exc_mem live=%b tgt=%0d head=%0d num=%0d tgt_valid=%b tgt_dist=%0d",
        $time, dfault_q_live, dfault_q_id, head, num_entries,
        rob_entries[dfault_q_id].valid, dfault_q_dist);
    end
  end
  final $display("[DFA] TOTAL exc_mem with live target=%0d, with DEAD target=%0d", dfa_live_n, dfa_dead_n);
`endif
`endif
  assign rob_n_o              = num_entries;
  assign rob_head_is_store_o  = (num_entries > 0) && rob_entries[head].valid && rob_entries[head].is_store;

  // Distance from head for mul/div completion validation.
  // Explicit PTR_WIDTH to prevent Verilog width promotion (the comparison
  // with 7-bit num_entries would otherwise widen the subtraction to 7 bits,
  // breaking the modular wrap-around arithmetic).
  wire [PTR_WIDTH-1:0] mul_rob_dist = mul_rob_id - head;
  wire [PTR_WIDTH-1:0] div_rob_dist = div_rob_id - head;
  // STALE-COMPLETION FIX (2026-07-31): loads are ALSO multi-cycle (miss/HPTW/uncached MMIO)
  // and can be orphaned by a trap/interrupt flush, then complete LATE into a recycled rob_id.
  // Guard lsu_complete + complete_wb with the SAME {in-range & valid & !complete} check the
  // mul/div ports already carry (rob.sv:326-335). Plus a generation/EPOCH gate below for the
  // flushed-AND-reallocated case (guard alone cannot catch a slot re-allocated to a live entry).
  wire [PTR_WIDTH-1:0] lsu_rob_dist = lsu_rob_id - head;
`ifdef ROB_GEN_TAG
  wire [2:0] lsu_rob_gen_eff = lsu_rob_gen;
`endif
  wire [PTR_WIDTH-1:0] wb_rob_dist  = rob_id_wb  - head;

`ifdef LSUACC
  // EXACTLY the condition guarding the rd_data write at the lsu_complete site below.
  assign lsu_accept_o = lsu_complete && (lsu_rob_dist < num_entries)
                        && rob_entries[lsu_rob_id].valid
                        && !rob_entries[lsu_rob_id].complete
`ifdef ROB_GEN_TAG
                        && (lsu_rob_gen_eff == rob_entries[lsu_rob_id].gen)
`endif
                        ;
`endif

`ifdef ROBHEAD_WDOG
  // ⭐ 2026-08-04 ROB-HEAD STUCK WATCHDOG (diagnostic).
  // PROVEN by the ROB_DROP_INJECT red gate: a single discarded `lsu_complete` wedges the ROB head
  // forever and the core stops retiring SILENTLY -- no fault, no Oops, no output. That silence is
  // what made this failure so expensive to chase. This watchdog makes the freeze OBSERVABLE:
  // count cycles during which entries exist but nothing commits, and latch a sticky flag plus the
  // stuck head's PC. Sim prints it; on silicon the flag/PC can be read over JTAG after the hang,
  // turning "silent wedge" into "here is the exact instruction that never completed".
  logic [31:0] robhead_stuck_cnt;
  logic        robhead_stuck_q;
  logic [63:0] robhead_stuck_pc;
  always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n) begin
      robhead_stuck_cnt <= '0; robhead_stuck_q <= 1'b0; robhead_stuck_pc <= '0;
    end else if (commit || num_entries == 0) begin
      robhead_stuck_cnt <= '0;                       // progress (or empty): reset
    end else begin
      robhead_stuck_cnt <= robhead_stuck_cnt + 1'b1;
      if (robhead_stuck_cnt == 32'd65536 && !robhead_stuck_q) begin
        robhead_stuck_q  <= 1'b1;
        robhead_stuck_pc <= rob_entries[head].pc;
        $display("[ROBHEAD_WDOG] STUCK >65536 cyc: head=%0d pc=%h valid=%b complete=%b exc=%b is_store=%b rd=%0d",
                 head, rob_entries[head].pc, rob_entries[head].valid,
                 rob_entries[head].complete, rob_entries[head].exception,
                 rob_entries[head].is_store, rob_entries[head].rd);
      end
    end
  end
  final $display("[ROBHEAD_WDOG] tripped=%b stuck_pc=%h", robhead_stuck_q, robhead_stuck_pc);
`endif

`ifdef ROB_GEN_TAG
  assign gen_query_val = rob_entries[gen_query_id].gen;
`ifdef FWD_GEN_FIX
  assign gen_query2_val = rob_entries[gen_query2_id].gen;
`endif
`endif
`ifdef DFAULT_PRECISE
  // Block ONLY that store's own entry. Everything older retires normally; the store itself is
  // still held in MEM by dprecheck_hold, so dmmu_serve_mem persists and the walker keeps its
  // address (data_path.sv:2628) -- the walk cannot starve, which is what defeated the earlier
  // attempt at gating commit.
  wire head_blocked = precise_block && (head == precise_block_id) && rob_entries[head].valid;
`ifdef DFAULT_PRECISE_DBG
  // Deadlock / throughput probe: how long is the head ever held? A large max means the fix
  // risks stalling or wedging the machine, which is the main danger of gating retirement.
  integer hb_total, hb_run, hb_max;
  always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n) begin hb_total<=0; hb_run<=0; hb_max<=0; end
    else if (head_blocked) begin
      hb_total <= hb_total + 1; hb_run <= hb_run + 1;
      if (hb_run + 1 > hb_max) hb_max <= hb_run + 1;
    end else hb_run <= 0;
  end
  final $display("[HB] head_blocked cycles total=%0d  MAX CONSECUTIVE=%0d", hb_total, hb_max);
`endif
`else
  wire head_blocked = 1'b0;
`endif
`ifdef TRAPDROP_PROBE
  integer td_traps = 0, td_multi = 0, td_notathead = 0;
  final $display("[TRAPDROP] traps=%0d  with>1entry=%0d  TRAP-NOT-AT-HEAD=%0d", td_traps, td_multi, td_notathead);
`endif

`ifdef WBGUARD_PROBE
  integer wbg_total=0, wbg_oor=0, wbg_inval=0, wbg_dup=0, wbg_clobber=0;
  final $display("[WBGUARD] complete_wb=%0d out-of-range=%0d into-INVALID=%0d into-ALREADY-COMPLETE=%0d DATA-CLOBBER=%0d",
                 wbg_total, wbg_oor, wbg_inval, wbg_dup, wbg_clobber);
`endif
`ifdef SUPPRESS_PROBE
  // commit_reg = reg_write & ~exception => an entry carrying .exception commits with its
  // REGISTER WRITE THROWN AWAY; the register keeps its PREVIOUS COMMITTED value. Shipped pair
  // DFAULT_DEFER_EPC=1 / DFAULT_ATTRIB_FIX=0 forces rob_id_mem to rob_head on a deferred store
  // fault, stamping .exception on WHATEVER is at the head.
  integer sup_commits=0, sup_suppressed=0, sup_nonstore=0;
  final $display("[SUPPRESS] commits=%0d reg-write-SUPPRESSED=%0d of-which-NON-STORE=%0d",
                 sup_commits, sup_suppressed, sup_nonstore);
`endif

  logic commit;
`ifdef ROB_NO_RETIRE_EXC
  // A2 (2026-09-25): do NOT retire an excepting entry.
  // CVA6 commit_stage.sv:170-190 is an if/else -- `ex.valid` withholds BOTH commit_ack_o and
  // we_gpr_o; the instruction stays at the head until the controller takes the trap. BOOM
  // likewise throws at commit (rob.scala:587) and flushes. Concordia instead used
  // `commit_reg = reg_write & ~exception` on a commit that happened ANYWAY, so the entry POPPED
  // with its result silently dropped -- which is why a misattributed stamp destroyed state
  // instead of merely trapping (measured: auipc_pf.S, 2999 lost writes).
  //
  // Withholding `commit` is safe: the trap is driven by commit_exception, NOT by commit
  // (csr_file.sv:1386  trap = (take_interrupt | exception_i) & ~dont_trap, with
  // exception_i = commit_exception), and commit_exception is produced by the separate
  // commit-outputs block whose guard already includes `| rob_entries[head].exception`.
  // The entry is then removed by the existing whole-ROB trap flush (rob.sv trap_flush), not by
  // a commit. `dont_trap` is an external debug-halt input and does not depend on commit.
  assign commit = num_entries > 0
                  && rob_entries[head].valid
                  && ~rob_entries[head].exception
                  && (rob_entries[head].complete | (rob_entries[head].is_store && (`ROB_ST_READY | lsu_st_direct_valid) ))
                  && ~lsu_rob_stall
                  && ~head_blocked;
`else
  assign commit = num_entries > 0
                  && rob_entries[head].valid
                  && (rob_entries[head].complete | rob_entries[head].exception | (rob_entries[head].is_store && (`ROB_ST_READY | lsu_st_direct_valid) ))
                  && ~lsu_rob_stall
                  && ~head_blocked;
`endif

`ifdef ROBSTALL_CLASS
  // ==================== ROB STALL CLASSIFIER ====================
  // Makes the hardware NAME its own failure instead of costing one 90-minute bitstream cycle
  // per hypothesis. Same idea as the deadlock detector in MIT CSAIL's riscy-OOO ("instruction
  // stuck at the ROB head for too long") — this failure class is expected in an OOO core with
  // in-order commit, so the core should report it.
  //
  // Every signal used here already exists in this module, so there is no cross-module plumbing
  // that can silently fail to connect (the failure mode of the two previous debug taps).
  //
  //   1 = HEAD INVALID   — head entry not valid while num_entries > 0 (allocation bookkeeping)
  //   2 = STORE ORPHAN   — head is a store with no comp_q match and no MEM direct bypass:
  //                        it can NEVER retire (store_unit.sv:281 `do_enq` dropped it)
  //   3 = COMMQ DRAIN    — head store matched, but `lsu_rob_stall` (comm_q full, drain wedged)
  //   4 = MATCH LOGIC    — head store matched and not stalled, yet still not retiring
  //   5 = NO COMPLETION  — head is not a store and never completed (the load hypothesis)
  //   6 = STALL GATE     — head complete/exception but `lsu_rob_stall` holds commit off
  //   7 = unclassified
  //
  // Sticky: latches the FIRST diagnosis and holds it, so a halted core can be interrogated
  // long after the event.
  localparam int unsigned ROBSTALL_LIMIT = 32'd1048576;   // ~100 ms @ 10 MHz — far beyond any
                                                          // legitimate stall (worst real case is
                                                          // a DDR miss, O(100) cycles)
  logic [31:0] robstall_cnt_q;
  logic [7:0]  robstall_code_q;
  logic [63:0] robstall_pc_q;
  logic [31:0] robstall_info_q;
  logic [7:0]  disc_cnt_q;
  logic [15:0] disc_first_q;

  wire rs_occupied   = (num_entries > 0);
  wire rs_head_valid = rs_occupied && rob_entries[head].valid;
  wire rs_is_store   = rs_head_valid && rob_entries[head].is_store;
  wire rs_st_match   = `ROB_ST_READY | lsu_st_direct_valid;
  wire rs_done       = rs_head_valid && (rob_entries[head].complete | rob_entries[head].exception);

  logic [2:0] rs_reason;
  always_comb begin
    if      (!rs_head_valid)                 rs_reason = 3'd1;
    else if ( rs_is_store && !rs_st_match)   rs_reason = 3'd2;
    else if ( rs_is_store &&  lsu_rob_stall) rs_reason = 3'd3;
    else if ( rs_is_store)                   rs_reason = 3'd4;
    else if (!rs_done)                       rs_reason = 3'd5;
    else if ( lsu_rob_stall)                 rs_reason = 3'd6;
    else                                     rs_reason = 3'd7;
  end

  always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n) begin
      robstall_cnt_q  <= '0;
      robstall_code_q <= '0;
      robstall_pc_q   <= '0;
      robstall_info_q <= '0;
      disc_cnt_q      <= '0;
      disc_first_q    <= '0;
    end else if (commit || !rs_occupied) begin
      robstall_cnt_q  <= '0;                       // forward progress (or empty ROB) => re-arm
    end else if (robstall_cnt_q >= ROBSTALL_LIMIT) begin
      if (robstall_code_q == 8'd0) begin           // STICKY: keep the FIRST diagnosis
        // [7]=armed [6]=is_store [5]=st_match [4]=lsu_rob_stall [3]=0 [2:0]=reason
        robstall_code_q <= {1'b1, rs_is_store, rs_st_match, lsu_rob_stall, 1'b0, rs_reason};
        // Context for the FIRST wedge only: the PC of the instruction whose completion never
        // arrived, plus its rd and the ROB occupancy. Turns "a completion is missing" into
        // "THIS instruction's completion is missing", which names the producing unit.
        robstall_pc_q   <= rob_entries[head].pc;
        robstall_info_q <= {6'b0,
                            rob_entries[head].exception,      // [25]
                            rob_entries[head].complete,       // [24]
                            rob_entries[head].valid,          // [23]
                            rob_entries[head].is_store,       // [22]
                            2'b0,
                            rob_entries[head].rd[5:0],        // [19:14]
                            1'b0, num_entries[5:0],           // [13:7]
                            2'b0, head[4:0]};                 // [4:0]
        // Debug-only define; $display is ignored by synthesis, so no SIM_DEBUG dependency
        // (the TB's SIM_DEBUG block has a stale hierarchical ref and will not compile).
        $display("[%0t] ROBSTALL code=%0d head=%0d n=%0d is_store=%b st_match=%b stall=%b pc=%h",
                 $time, rs_reason, head, num_entries, rs_is_store, rs_st_match,
                 lsu_rob_stall, rob_entries[head].pc);
      end
    end else begin
      robstall_cnt_q <= robstall_cnt_q + 32'd1;
    end
  end

  assign rob_stall_code_o = robstall_code_q;
  assign rob_stall_pc_o   = robstall_pc_q;
  assign rob_stall_info_o = robstall_info_q;
  assign rob_disc_o       = {8'b0, disc_first_q, disc_cnt_q};
`endif

  // Count of actually-valid entries in [head, rob_id_mem] for use at flush time.
  // The naive (rob_id_mem - head + 1) overcounts when:
  //   (a) Earlier flushes already zeroed some entries in that range.
  //   (b) A commit fires in the same cycle as the flush — the head entry is valid
  //       pre-clock (so flush_valid_count_base counts it) but commit removes it.
  // We correct for (b) by subtracting 1 when commit fires simultaneously.
  logic [$clog2(DEPTH):0] flush_valid_count_base;
  logic [$clog2(DEPTH):0] flush_valid_count;
  always_comb begin
    flush_valid_count_base = '0;
    for (int fk = 0; fk < DEPTH; fk++) begin
      // Entry fk is in the kept range [head, rob_id_mem] iff its circular distance
      // from head is <= rob_id_mem's circular distance from head.
      if (((fk[PTR_WIDTH-1:0] - head) <= (rob_id_mem - head)) && rob_entries[fk].valid)
        flush_valid_count_base++;
    end
  end
  assign flush_valid_count = (commit && flush_valid_count_base > 0)
                             ? flush_valid_count_base - 1
                             : flush_valid_count_base;

  // ---------------- ROB Logic ----------------

  always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n) begin
      tail <= '0;
      num_entries <= '0;
      head <= '0;
      trap_flush_prev <= 1'b0;
`ifdef SIM_DEBUG
      dbg_cyc <= 0;
      ebreak_watch <= 0;
`endif
`ifdef ROB_GEN_TAG
      for (int g = 0; g < DEPTH; g++) slot_gen[g] <= 3'd0;
`endif
      for (int i = 0; i < DEPTH; i++) begin
        rob_entries[i] <= '0;
      end
    end else if (trap_flush) begin
`ifdef TRAPDROP_PROBE
      // TRAPDROP_PROBE (2026-09-25): a trap CLEARS THE WHOLE ROB (code below). That is only
      // safe if every instruction OLDER than the trapping one has already committed, i.e. the
      // trapping instruction is AT THE HEAD. If not, older instructions are discarded with
      // their register writes unperformed -> that register reverts to its PREVIOUS COMMITTED
      // value. Measure it: how many entries are discarded, and is the trap at the head?
      td_traps <= td_traps + 1;
      if (num_entries > 1) begin
        td_multi <= td_multi + 1;
        if (rob_id_mem != head) begin
          td_notathead <= td_notathead + 1;
          if (td_notathead < 8)
            $display("[TRAPDROP] trap NOT at head: rob_id_mem=%0d head=%0d num_entries=%0d -> %0d older/other entries DISCARDED",
                     rob_id_mem, head, num_entries, num_entries-1);
        end
      end
`endif
      // Full ROB reset on trap — clear all entries, reset pointers
      tail <= '0;
      num_entries <= '0;
      head <= '0;
`ifdef TRAPFLUSH_PREV_FIX
      // ⭐ THE SET SIDE of the fix (see the DEFECT note at the `trap_flush_prev` assignment below).
      // This is the trap cycle, so the NEXT cycle must have trap_flush_prev = 1 for the stale-MEM
      // suppression gate to do its job. Previously nothing set it here, and the only other
      // assignment was unreachable-when-true, so the flag was structurally stuck at 0.
      trap_flush_prev <= 1'b1;
`endif
      for (int i = 0; i < DEPTH; i++) begin
        rob_entries[i] <= '0;
      end
    end else begin
      // Insertion logic
      if (valid_id && !rob_full) begin
        rob_entries[tail].valid <= 1'b1;
        rob_entries[tail].complete <= 1'b0;
`ifdef ROB_GEN_TAG
        slot_gen[tail]          <= slot_gen[tail] + 3'd1;   // new generation for this slot
        rob_entries[tail].gen   <= slot_gen[tail] + 3'd1;
`endif
        rob_entries[tail].rd <= rd_id;
        rob_entries[tail].pc <= pc_id;
        rob_entries[tail].seq_next_pc <= seq_next_pc_id;
        rob_entries[tail].reg_write <= reg_write_id;
        rob_entries[tail].pc_select <= 1'b0;
        rob_entries[tail].exception <= 1'b0;
        rob_entries[tail].is_store  <= is_store_id;
        rob_entries[tail].is_atomic <= is_atomic_id;
`ifdef tracer
        rob_entries[tail].inst <= inst_id;
`endif
        tail <= (tail + 1) % DEPTH;
      end

      // Update ROB entry from memory stage (record flags for all cases)
      // Gate with !trap_flush_prev to suppress stale MEM signals one cycle after trap
`ifdef ROB_STALE_EXC_FIX
      // ⭐ STALE MEM-SIGNAL FIX (2026-09-05, additive, default-off).
      // `trap_flush_prev` already suppresses stale MEM signals for ONE cycle after a
      // trap, but it does not cover a MEM-stage signal whose ROB entry has ALREADY
      // been invalidated. MEASURED (silicon_tests/trapstore, S-mode page-fault
      // handler, flush trace #2113-2115):
      //   trig exc=1, rob_id_mem=0, rob_entries[0].valid=0,
      //   head=0 tail=1 num_entries=0 base=0 flush_cnt=0 commit=0
      // re-asserting every ~8 cycles forever. Because the entry is invalid,
      // flush_valid_count is legitimately 0, so num_entries stays 0; `commit`
      // (rob.sv:361) requires num_entries>0 and can NEVER fire, so the exception
      // never retires and re-signals indefinitely -> rob_read_stall held (191,565 of
      // 192,207 cycles) -> rob_stall_id -> pc_reg_en low -> PC frozen at 0x800001d0
      // while the I$ re-serves the same fetch ~156,000 times.
      // FIX: a MEM-stage flush/exception is only meaningful for a LIVE ROB entry.
      if ((pc_sel_mem | sfencevmaM | fenceiM | exception_mem | trap_mret_mem | trap_sret_mem)
          && !trap_flush_prev && rob_entries[rob_id_mem].valid) begin
`else
      if ((pc_sel_mem | sfencevmaM | fenceiM | exception_mem | trap_mret_mem | trap_sret_mem) && !trap_flush_prev) begin
`endif
        rob_entries[rob_id_mem].pc_select      <= pc_sel_mem;
        rob_entries[rob_id_mem].next_pc        <= next_pc_mem;
        rob_entries[rob_id_mem].exception      <= exception_mem;
        rob_entries[rob_id_mem].trap_mret      <= trap_mret_mem;
        rob_entries[rob_id_mem].trap_sret      <= trap_sret_mem;
        rob_entries[rob_id_mem].exception_code <= exception_code_mem;
        rob_entries[rob_id_mem].mtval_value    <= mtval_mem;
        // Flush ALL wrong-path entries (younger than rob_id_mem)
        // Entry i is younger if its circular distance from head > rob_id_mem's distance from head
        for (int i = 0; i < DEPTH; i++) begin
          if ((i[PTR_WIDTH-1:0] - head) > (rob_id_mem - head))
            rob_entries[i] <= '0;
        end
        tail <= (rob_id_mem + 1) % DEPTH;
        num_entries <= flush_valid_count;
      end
        

      // AMO: flip is_store on ROB entry when LSU signals AMO store phase
      if(lsu_amo_set_store) begin
        rob_entries[lsu_amo_rob_id].is_store  <= 1'b1;
      end

      // Completion logic from writeback stage
      if (complete_wb) begin
`ifdef STQ_ROBUST
        // STQ_ROBUST: complete_wb was the ONLY completion source with no guard -- lsu (763),
        // mul (775) and div (781) all carry {in-range, valid, !complete}. Measured on silicon:
        // 819k out-of-range, 822k into INVALID entries, 1.23M into ALREADY-COMPLETE, of 2.5M.
        if (({1'b0, wb_rob_dist} < num_entries) && rob_entries[rob_id_wb].valid
                                                && !rob_entries[rob_id_wb].complete) begin
            rob_entries[rob_id_wb].complete    <= 1'b1;
            rob_entries[rob_id_wb].rd_data     <= rd_data_wb;
        end
`else
`ifdef WBGUARD_PROBE
        wbg_total <= wbg_total + 1;
        if (!({1'b0, wb_rob_dist} < num_entries))  wbg_oor   <= wbg_oor + 1;
        else if (!rob_entries[rob_id_wb].valid)    wbg_inval <= wbg_inval + 1;
        else if (rob_entries[rob_id_wb].complete)  wbg_dup   <= wbg_dup + 1;
        if (rob_entries[rob_id_wb].valid && rob_entries[rob_id_wb].complete
            && ({1'b0, wb_rob_dist} < num_entries)
            && (rob_entries[rob_id_wb].rd_data != rd_data_wb))
          wbg_clobber <= wbg_clobber + 1;
`endif
        rob_entries[rob_id_wb].complete        <= 1'b1;
        rob_entries[rob_id_wb].rd_data         <= rd_data_wb;
`endif
      end

      // Completion logic from lsu TODO: exception info should also come from the lsu
      // STALE-COMPLETION FIX (2026-07-31): guard the load completion with the SAME
      // {in-range & valid & !complete} check the mul/div ports carry (below). A load orphaned by
      // a flush and completing late into a flushed/recycled slot is dropped here. (Primary defense
      // is the LSU-side source-kill in lsu.sv; this is belt-and-suspenders + catches double/late
      // completions into an invalid or already-complete slot.)
`ifdef ROBSTALL_CLASS
      // ===== COMPLETION-DISCARD WITNESS =====
      // This guard SILENTLY discards a load completion on any of four conditions. My own
      // ROB_DROP_INJECT red gate PROVED that ONE discarded completion wedges the ROB head forever
      // with no fault -- the exact silicon signature (classifier code 5). So if a LEGITIMATE
      // completion is ever rejected here, that is the bug. The `gen` compare is the newest and
      // least-proven term (added 2026-08-04; the wedge survived it).
      // Latch the FIRST discard (most likely the fatal one) + count them all -> CSR 0x7C5.
      if (lsu_complete && !((lsu_rob_dist < num_entries) &&
                            rob_entries[lsu_rob_id].valid &&
                            !rob_entries[lsu_rob_id].complete
`ifdef ROB_GEN_TAG
                            && (lsu_rob_gen_eff == rob_entries[lsu_rob_id].gen)
`endif
                           )) begin
        if (disc_cnt_q != 8'hff) disc_cnt_q <= disc_cnt_q + 8'd1;
        if (disc_cnt_q == 8'd0) begin          // STICKY: keep the FIRST discard's context
          disc_first_q <= { 3'b0,
                            (lsu_rob_dist >= num_entries),                // [12] out of range
                            ~rob_entries[lsu_rob_id].valid,               // [11] slot not valid
                            rob_entries[lsu_rob_id].complete,             // [10] already complete
`ifdef ROB_GEN_TAG
                            (lsu_rob_gen != rob_entries[lsu_rob_id].gen), // [9]  GEN MISMATCH
`else
                            1'b0,
`endif
                            1'b0, head[3:0], lsu_rob_id[4:0] };           // [8:0]
          $display("[%0t] LSUDISCARD rob_id=%0d head=%0d dist=%0d n=%0d valid=%b complete=%b",
                   $time, lsu_rob_id, head, lsu_rob_dist, num_entries,
                   rob_entries[lsu_rob_id].valid, rob_entries[lsu_rob_id].complete);
        end
      end
`endif
      if(lsu_complete && (lsu_rob_dist < num_entries) &&
         rob_entries[lsu_rob_id].valid && !rob_entries[lsu_rob_id].complete
`ifdef ROB_GEN_TAG
         && (lsu_rob_gen_eff == rob_entries[lsu_rob_id].gen)   // STALE completions rejected HERE...
`endif
         ) begin
        rob_entries[lsu_rob_id].complete      <= 1'b1;
        rob_entries[lsu_rob_id].rd_data       <= lsu_rd_data;
      end


      // Completion logic from multiply unit
      // Gate with valid-range check: mul/div are multi-cycle and may complete
      // after the instruction was flushed and the ROB entry re-allocated.
      // A stale completion must NOT mark a re-allocated entry as complete.
      if(mul_complete && (mul_rob_dist < num_entries) &&
         rob_entries[mul_rob_id].valid && !rob_entries[mul_rob_id].complete) begin
        rob_entries[mul_rob_id].complete      <= 1'b1;
        rob_entries[mul_rob_id].rd_data       <= mul_rd_data;
      end
      // Completion logic from div unit
      if(div_complete && (div_rob_dist < num_entries) &&
         rob_entries[div_rob_id].valid && !rob_entries[div_rob_id].complete) begin
        rob_entries[div_rob_id].complete      <= 1'b1;
        rob_entries[div_rob_id].rd_data       <= div_rd_data;
      end

      // Commit logic
      if (commit) begin
        rob_entries[head] <= '0;
        head <= (head + 1) % DEPTH;
      end else begin
        if(num_entries !=0 && ~rob_entries[head].valid) begin // head is pointing to flushed instruction should move onwards
          head <= (head + 1) % DEPTH;
        end
      end

      // Track trap_flush for one extra cycle to suppress stale MEM-stage signals
`ifdef TRAPFLUSH_PREV_FIX
      // ⭐ 2026-08-05 DEFECT: this assignment lives inside the `else` of `else if (trap_flush)`,
      // so `trap_flush` is PROVABLY 0 here and `trap_flush_prev` could NEVER be 1. The gate
      // `&& !trap_flush_prev` at ~line 502 was therefore PERMANENTLY TRUE and the intended
      // "suppress stale MEM-stage signals for one cycle after a trap" protection NEVER engaged --
      // leaving the stale-`rob_id_mem` FLUSH BOUNDARY (`tail <= rob_id_mem+1`) unprotected.
      // Vivado proved it: "[Synth 8-3333] propagating constant 0 across sequential element
      // (trap_flush_prev_reg)". Dead in sim AND silicon (structural, not a synthesis artifact).
      // FIX: clear it here (this branch means no trap this cycle); it is SET in the trap branch.
      trap_flush_prev <= 1'b0;
`else
      trap_flush_prev <= trap_flush;
`endif

`ifdef SIM_DEBUG
      dbg_cyc <= dbg_cyc + 1;
`endif

      // count logic (skip when flush or trap_flush sets num_entries directly)
      // Also skip when trap_flush_prev to prevent stale MEM signals from corrupting count
      // Must also skip on sfencevmaM/fenceiM which trigger the same flush path
      if(!(pc_sel_mem | exception_mem | trap_mret_mem | trap_sret_mem | sfencevmaM | fenceiM | trap_flush | trap_flush_prev)) begin
      if(commit) begin
        if(~valid_id | rob_full) begin
          num_entries <= num_entries - 1; // one out
        end
      end else begin
        if(num_entries !=0 && ~rob_entries[head].valid) begin
          if(~valid_id | rob_full) begin
            num_entries <= num_entries - 1; // one out
          end
        end else begin
          if(valid_id && !rob_full) begin
            num_entries <= num_entries + 1; // one in
          end // else no change
        end
      end
    end   // close count logic if
  end     // close else begin
end       // close always_ff



  assign rob_stall = rob_full;

  // Read logic for operands from decode stage
  always_comb begin
    rob_rs1_data  = rob_entries[rs1_rob_id].rd_data;
    rob_rs2_data  = rob_entries[rs2_rob_id].rd_data;
`ifdef FWD_GEN_FIX
    // gen mismatch => the slot was RECYCLED (producer committed; value is in the RF). Report
    // not-ready: the ID stage stalls ONE cycle, the RST flips to valid (in-RF), and the read
    // proceeds from the RF. Without this, a recycled slot with complete=1 serves FOREIGN data.
    rob_rs1_ready = rob_entries[rs1_rob_id].complete && (rob_entries[rs1_rob_id].gen == rs1_gen_i);
    rob_rs2_ready = rob_entries[rs2_rob_id].complete && (rob_entries[rs2_rob_id].gen == rs2_gen_i);
`else
    rob_rs1_ready = rob_entries[rs1_rob_id].complete;
    rob_rs2_ready = rob_entries[rs2_rob_id].complete;
`endif
  end 


`ifdef SUPPRESS_PROBE
  always_ff @(posedge clk) begin
    if (reset_n && commit) begin
      sup_commits <= sup_commits + 1;
      if (rob_entries[head].reg_write && rob_entries[head].exception) begin
        sup_suppressed <= sup_suppressed + 1;
        if (!rob_entries[head].is_store) begin
          sup_nonstore <= sup_nonstore + 1;
          if (sup_nonstore < 10)
            $display("[SUPPRESS] reg write THROWN AWAY: head=%0d rd=x%0d pc=%h complete=%b rd_data=%h",
                     head, rob_entries[head].rd, rob_entries[head].pc,
                     rob_entries[head].complete, rob_entries[head].rd_data);
        end
      end
    end
  end
`endif

  // Combinational logic for commit outputs
  always_comb begin
      // Commit logic
      if (num_entries > 0 && rob_entries[head].valid && (rob_entries[head].complete | rob_entries[head].exception | (rob_entries[head].is_store && (`ROB_ST_READY | lsu_st_direct_valid) )) && !head_blocked) begin

        // Commit to register file (suppress reg write on exception — no valid result)
        commit_reg            = rob_entries[head].reg_write & ~rob_entries[head].exception;
        commit_rd             = rob_entries[head].rd;
        commit_rob_id         = head;
        commit_data           = rob_entries[head].rd_data;
`ifdef tracer
          commit_inst         = rob_entries[head].inst;
          commit_rdata1       = rob_entries[head].reg_rdata1;
          commit_rdata2       = rob_entries[head].reg_rdata2;
          commit_rs1          = rob_entries[head].rs1;
          commit_rs2          = rob_entries[head].rs2;
          commit_pc           = rob_entries[head].pc;
`elsif HIWORDPROBE
          commit_pc           = rob_entries[head].pc;
`endif
        // logic for branches, jumps, traps
        commit_pc_select      = rob_entries[head].pc_select;
        commit_trap_mret      = rob_entries[head].trap_mret;
        commit_trap_sret      = rob_entries[head].trap_sret;
        commit_next_pc        = rob_entries[head].next_pc;
        commit_seq_next_pc    = rob_entries[head].seq_next_pc;
        commit_exception      = rob_entries[head].exception;
        commit_exception_code = rob_entries[head].exception_code;
        commit_exception_pc   = rob_entries[head].pc;
        commit_mtval          = rob_entries[head].mtval_value;
        commit_store          = rob_entries[head].is_store && (`ROB_ST_READY | lsu_st_direct_valid);
        commit_is_atomic      = rob_entries[head].is_atomic;
`ifdef INT_BOUNDARY_GATE
        rob_head_commit_o     = 1'b1; // AUDIT-FIX INT1/INT2: instruction-commit boundary
`endif

      end else begin
        commit_reg            = 'b0;
        commit_rd             = 'b0;
        commit_rob_id         = head;
        commit_data           = 'b0;
`ifdef tracer
          commit_inst         = 'b0;
          commit_rdata1       = 'b0;
          commit_rdata2       = 'b0;
          commit_rs1          = 'b0;
          commit_rs2          = 'b0;
          commit_pc           = 'b0;
`elsif HIWORDPROBE
          commit_pc           = 'b0;
`endif
        commit_pc_select      = 1'b0;
        commit_trap_mret      = 1'b0;
        commit_trap_sret      = 1'b0;
        commit_next_pc        = 64'b0;
        commit_seq_next_pc    = 64'b0;
        commit_exception      = 1'b0;
        commit_exception_code = 6'b0;
        commit_exception_pc   = 64'b0;
        commit_mtval          = 64'b0;
        commit_store          = 1'b0;
        commit_is_atomic      = 1'b0;
`ifdef INT_BOUNDARY_GATE
        rob_head_commit_o     = 1'b0; // AUDIT-FIX INT1/INT2: no commit this cycle
`endif
      end

  end
  
  // logic to dump the ROb enteries for waveform 
`ifdef tracer
    genvar i;
    generate
      for (i = 0; i < DEPTH; i++) begin : rob_dump
          // declare each field of the rob entry
          wire valid_;
          wire complete_;
          wire [5:0] rd_;
          wire [63:0] rd_data_;
          wire [63:0] pc_;
          wire pc_select_;
          wire [63:0] next_pc_;
          wire exception_;
          wire trap_mret_;
          wire trap_sret_;
          wire [5:0] exception_code_;
          wire is_store_;
          wire is_atomic_;
          wire reg_write_;
          wire [31:0] inst_;  
          wire [63:0] reg_rdata1_;
          wire [63:0] reg_rdata2_;
          wire [4:0] rs1_;
          wire [4:0] rs2_;
          assign valid_         = rob_entries[i].valid;
          assign complete_      = rob_entries[i].complete;
          assign rd_            = rob_entries[i].rd;
          assign rd_data_       = rob_entries[i].rd_data;
          assign pc_            = rob_entries[i].pc;
          assign pc_select_     = rob_entries[i].pc_select;
          assign next_pc_       = rob_entries[i].next_pc;
          assign exception_     = rob_entries[i].exception;
          assign trap_mret_     = rob_entries[i].trap_mret;
          assign trap_sret_     = rob_entries[i].trap_sret;
          assign exception_code_= rob_entries[i].exception_code;
          assign is_store_      = rob_entries[i].is_store;
          assign is_atomic_     = rob_entries[i].is_atomic;
          assign reg_write_     = rob_entries[i].reg_write;
          assign inst_          = rob_entries[i].inst;
          assign reg_rdata1_    = rob_entries[i].reg_rdata1;
          assign reg_rdata2_    = rob_entries[i].reg_rdata2;
          assign rs1_           = rob_entries[i].rs1;
          assign rs2_           = rob_entries[i].rs2; 
      end
    endgenerate
`endif

`ifdef LSU_STALE_ASSERT
  // ---- RED gate for the unguarded lsu_complete race (rob.sv:317) ----
  // mul/div completions (326-335) carry the guard {valid && !complete && dist<num_entries}
  // vs the flush+re-allocation race; lsu_complete (317) is UNGUARDED. This witness fires
  // whenever a load completes into a slot that guard WOULD have blocked (flushed / recycled /
  // already-complete / out-of-range). A non-zero total = the unguarded stale path is exercised.
  wire [PTR_WIDTH-1:0] lsu_rob_dist_dbg = lsu_rob_id - head;
  wire lsu_stale_completion_dbg = lsu_complete &&
       !( rob_entries[lsu_rob_id].valid && !rob_entries[lsu_rob_id].complete && (lsu_rob_dist_dbg < num_entries) );
  integer lsu_stale_cnt;
  always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n) lsu_stale_cnt <= 0;
    else if (lsu_stale_completion_dbg) begin
      lsu_stale_cnt <= lsu_stale_cnt + 1;
      $display("[LSU_STALE_ASSERT] t=%0t STALE lsu_complete id=%0d valid=%b complete=%b dist=%0d num=%0d head=%0d data=%h rd=%0d",
        $time, lsu_rob_id, rob_entries[lsu_rob_id].valid, rob_entries[lsu_rob_id].complete,
        lsu_rob_dist_dbg, num_entries, head, lsu_rd_data, rob_entries[lsu_rob_id].rd);
    end
  end
  final $display("[LSU_STALE_ASSERT] TOTAL stale lsu completions = %0d", lsu_stale_cnt);
`endif
`ifdef ROB_ASSERT   // was `FORMAL: that macro is ALSO used by soc/axi2wb_bridge/*.v,
                    // whose formal harness does not compile under Verilator, so these
                    // four ROB invariants could never be enabled. Own macro now.
  // ---- num_entries <-> head/tail coherence (the interface invariant AEP pointed at) ----
  // If this can be violated, the completion guard misjudges liveness: it either accepts a STALE
  // completion (corruption) or discards a LEGITIMATE one (the silent wedge).
  fml_occupancy_matches_pointers: assert property (
      @(posedge clk) disable iff (!reset_n)
      (num_entries <= DEPTH) && ((num_entries == 0) || (num_entries == DEPTH) ||
       (tail == ((head + num_entries) % DEPTH)))
  );
  // Every entry inside [head, head+num_entries) must be valid; nothing outside it may be.
  fml_valid_window: assert property (
      @(posedge clk) disable iff (!reset_n)
      (num_entries > 0) |-> rob_entries[head].valid
  );

  // ================= FORMAL PROPERTIES (VC Formal FPV) =================
  // THE property this whole hunt needs. My own RED gate proved that ONE discarded load
  // completion wedges the ROB head forever with no fault -- the exact silicon signature
  // (classifier code 5). So: if a completion arrives for an entry that is in-range, valid and
  // not already complete, that entry MUST become complete on the next cycle. If FPV finds a
  // counterexample, it hands back the precise cycle-by-cycle trace that causes a dropped
  // completion -- WITHOUT needing the rare event to reproduce on silicon (~90 min per attempt).
  wire fml_lsu_ok = lsu_complete
                  && (lsu_rob_dist < num_entries)
                  && rob_entries[lsu_rob_id].valid
                  && !rob_entries[lsu_rob_id].complete;

  fml_completion_never_dropped: assert property (
      @(posedge clk) disable iff (!reset_n)
      fml_lsu_ok |=> rob_entries[$past(lsu_rob_id)].complete
  );

  // Corollary: an entry that is complete must not silently revert to incomplete while it is
  // still the valid head -- that would strand it exactly as the silicon wedge does.
  fml_complete_is_sticky: assert property (
      @(posedge clk) disable iff (!reset_n)
      (num_entries > 0 && rob_entries[head].valid && rob_entries[head].complete && !commit)
      |=> (rob_entries[$past(head)].complete || !rob_entries[$past(head)].valid)
  );

  // ================= A1: EXCEPTION-STAMP ATTRIBUTION (2026-09-25) =================
  // The four properties above cover occupancy, the valid window and completion. NONE of them
  // covers WHICH entry an exception is stamped on -- measured: auipc_pf.S destroys 2999 register
  // writes with all four satisfied. These two close that gap.
  //
  // Reference: BOOM v4 rob.scala:436-440 stamps GetRowIdx(io.lxcpt.bits.uop.rob_idx) -- the
  // faulting uop's OWN index -- and asserts rob_unsafe on it. CVA6 scoreboard.sv:219 does the
  // same with trans_id. Concordia's data_path.sv drives .rob_id_mem(dfault_fire ? rob_head : ...)
  // for a DEFERRED memory fault, so the stamp can land on an unrelated older instruction whose
  // result is then discarded by rob.sv `commit_reg = reg_write & ~exception`.

  // A1a REMOVED 2026-09-25: false positive. It asserted `exception_mem |-> valid`, but the
  // stamp block at :653 is ALREADY guarded by `&& rob_entries[rob_id_mem].valid`
  // (LDORPHAN_ROBID_SCOPE, live in the baseline), so a stamp aimed at a dead entry is
  // deliberately IGNORED, not lost. The assertion fired in 5 ACT tests
  // (priv_ExceptionsS-00, priv_PMPSm_priority-00, priv_S_S-00, priv_SvPMP_sv39_pmp_on_pte_{S,U}mode)
  // on a D-side PMP load access fault -- all legitimate. Do not re-add it without the same guard.

  // A1b: BOOM's rob_unsafe invariant. A non-store entry that has already produced its result
  // cannot legitimately fault afterwards -- if it is complete, the fault belongs to some OTHER
  // instruction and stamping it here destroys a correct result. Stores are excluded: a store
  // legitimately completes its address phase and can still raise a deferred translation fault.
  a_exc_entry_unsafe: assert property (
      @(posedge clk) disable iff (!reset_n)
      (exception_mem && !rob_entries[rob_id_mem].is_store)
      |-> !rob_entries[rob_id_mem].complete
  );
`endif









`ifdef STDBG
  // dispatch: one count per store instruction entering the ROB
  wire rob_st_alloc  = valid_id && !rob_full && is_store_id;
  // commit: one count per store instruction leaving the ROB normally
  wire rob_st_commit = commit && (num_entries > 0) && rob_entries[head].valid
                       && rob_entries[head].is_store;
  logic [31:0] rob_stdisp_q, rob_stcmt_q;
  always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n) begin rob_stdisp_q <= '0; rob_stcmt_q <= '0; end
    else begin
      if (rob_st_alloc)  rob_stdisp_q <= rob_stdisp_q + 32'd1;
      if (rob_st_commit) rob_stcmt_q  <= rob_stcmt_q  + 32'd1;
    end
  end
  assign rob_stcnt_o = {rob_stdisp_q, rob_stcmt_q};
`ifdef STDBG_SIM
  final $display("[STCHAIN] rob_stores_dispatched=%0d rob_stores_committed=%0d (difference = wrong-path stores killed by flush)",
                 rob_stdisp_q, rob_stcmt_q);
`endif
`endif

`ifdef STQ_ROBUST
  // per-slot generation, incremented on every allocation of that slot
  logic [`ROB_GEN_W-1:0] rb_gen [DEPTH];
  logic [`ROB_GEN_W-1:0] rb_ent_gen [DEPTH];   // the gen of the instance currently in the slot
  assign rb_next_gen_o = rb_gen[tail] + {{(`ROB_GEN_W-1){1'b0}}, 1'b1};
  // A carried (id,gen) is live iff the slot still holds that instance AND the entry is valid.
  assign rb_live_o = rob_entries[rb_live_id_i].valid && (rb_ent_gen[rb_live_id_i] == rb_live_gen_i);
`ifdef ROBLIVEDBG
  // Why is a store at MEM reported DEAD? Print the carried gen against the slot's gen.
  integer rl_n = 0;
  always @(posedge clk) if (reset_n && !rb_live_o && rob_entries[rb_live_id_i].valid && rl_n < 40) begin
      rl_n <= rl_n + 1;
      $display("[RBLIVE] t=%0t id=%0d carried_gen=%0d slot_gen=%0d valid=%b head=%0d tail=%0d n=%0d",
               $time, rb_live_id_i, rb_live_gen_i, rb_ent_gen[rb_live_id_i],
               rob_entries[rb_live_id_i].valid, head, tail, num_entries);
  end
  integer ra_n = 0;
  always @(posedge clk) if (reset_n && valid_id && !rob_full && ra_n < 80) begin
      ra_n <= ra_n + 1;
      $display("[RBALLOC] t=%0t tail=%0d assigned_gen=%0d rb_next_gen_o=%0d",
               $time, tail, rb_gen[tail] + 1, rb_next_gen_o);
  end
`endif
  assign rb_head_gen_o = rb_ent_gen[head];
  always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n) begin
      for (int g = 0; g < DEPTH; g++) begin rb_gen[g] <= '0; rb_ent_gen[g] <= '0; end
    end else begin
      if (valid_id && !rob_full) begin
        rb_gen[tail]     <= rb_gen[tail] + {{(`ROB_GEN_W-1){1'b0}}, 1'b1};
        rb_ent_gen[tail] <= rb_gen[tail] + {{(`ROB_GEN_W-1){1'b0}}, 1'b1};
      end
    end
  end
`endif

endmodule
