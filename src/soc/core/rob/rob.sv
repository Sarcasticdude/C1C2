// Flag policy: a define present in BOTH src/filelist_ver.f and the shipped bitstream's
// synthesis defines is unconditional here. Only divergent flags stay behind `ifdef:
// simulation-only instrumentation (ROB_ASSERT, tracer, *_PROBE) and non-shipped configs.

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
    // PMU: instruction class captured at dispatch (docs/PERF_COUNTERS.md section 6).
    input logic [3:0]  iclass_id,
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
`endif
    // signals back to the decode stage
    output logic [$clog2(DEPTH) -1:0] next_rob_id,
    output logic       rob_stall, 
    output logic       rob_empty,

    // signals from the memory stage 
    input logic                      pc_sel_mem, 
`ifdef BP_PLUMB
    input logic                      bp_redirect_mem,  // MEM mispredict: the branch flush (pc_sel_mem = actual taken)
`endif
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
    input logic [$clog2(DEPTH) -1:0] lsu_st_rob_id,  // always comp_q head rob_id; used for store commit check
    input logic [63:0]               lsu_rd_data,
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

    output logic [4:0]                flush_reg_id, // to flush the rst entry (set the valid bit from 0 to 1)
    output logic                      flush_rst,

    // Head-hold: keep a store's own entry at the head until its MEM-stage translation
    // pre-check resolves, so a late page fault still has a live entry to attach to.
    // An instruction must not be marked safe to retire while it can still fault.
    input logic                      precise_block,
    input logic [PTR_WIDTH-1:0]      precise_block_id,
    // Liveness query for a deferred store page fault: is the faulting store's entry still
    // live? If so data_path stamps the fault there; if it has already retired it falls back
    // to rob_head.
    input  logic [PTR_WIDTH-1:0]      dfault_q_id,
    output logic                      dfault_q_live,
    // ROB head pointer — exposed for LSU selective comp_q flush
    output logic [PTR_WIDTH-1:0]      rob_head_o,
    // ROB current occupancy — exposed so LSU can validate store rob_ids are live
    output logic [$clog2(DEPTH):0]    rob_n_o,
    // Head-is-store signal: 1 when ROB head is a valid store (not yet committed)
    output logic                      rob_head_is_store_o,
    // Real instruction-commit boundary: head is valid AND retiring this cycle. An async
    // interrupt may only be taken on this edge, so mepc/sepc latch the committing head's PC
    // instead of 0.
    output logic                      rob_head_commit_o,
    // Direct valid from LSU: store is at MEM and matches ROB head (bypass comp_q case)
    input  logic                      lsu_st_direct_valid,

    // PMU observation (docs/PERF_COUNTERS.md). Pure observation: nothing here feeds back
    // into the ROB's own control.
    output logic                      retire_o,          // = commit: an instruction retires this cycle
    output logic [3:0]                retire_iclass_o,   // class of the retiring head
    output logic                      retire_redirect_o, // retiring head redirected the PC (taken branch / jump)
    output logic                      retire_rvc_o,      // retiring head is a 16-bit instruction
    output logic                      head_valid_o,      // num_entries>0 & head entry valid
    output logic                      head_complete_o,
    output logic [3:0]                head_iclass_o,
    output logic                      head_blocked_o     // precise-fault pre-check is holding the head
);

  // ---------------- ROB Entry definition ----------------
  typedef struct packed {
    logic          valid;
    logic          complete;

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
    logic [3:0]    iclass;            // PMU instruction class (written at dispatch)
`ifdef tracer
    logic [31:0]   inst;              // instruction (for tracing/debugging)
    logic [63:0]   reg_rdata1;
    logic [63:0]   reg_rdata2;
    logic [4:0]    rs1;
    logic [4:0]    rs2;
`endif
  } rob_entry_t;

`ifdef ROB_CLR_CTRL
`ifndef ROB_ALLOC_FREE
  `error "ROB_CLR_CTRL requires ROB_ALLOC_FREE (it zeroes mtval_value in the tail payload write)"
`endif
  // ROB_CLR_CTRL (2026-10-12): trap_flush / younger-flush / commit clear only the control bits.
  // Every payload field is read only under .valid (or exception/pc_select), and the payload of a
  // newly allocated entry is written by the ROB_ALLOC_FREE tail write (mtval_value zeroed there).
  // trap_mret/sret are not re-initialised at dispatch, so they stay in the clear set. Cuts the
  // trap/commit nets from ~22k flop loads to ~400 (150 MHz family F2).
  `define ROB_CLR_CTRL_ENTRY(ix) begin \
      rob_entries[ix].valid <= 1'b0;     rob_entries[ix].complete  <= 1'b0; \
      rob_entries[ix].pc_select <= 1'b0; rob_entries[ix].exception <= 1'b0; \
      rob_entries[ix].trap_mret <= 1'b0; rob_entries[ix].trap_sret <= 1'b0; \
  end
`endif


  logic rob_full;
  logic commit_store_ff;
  logic trap_flush_prev; // 1-cycle delayed trap_flush to suppress stale MEM signals

  // ---------------- ROB Storage ----------------
  rob_entry_t rob_entries [DEPTH];
  logic [PTR_WIDTH-1:0] head, tail;
  logic [$clog2(DEPTH):0] num_entries; // number of valid entries in the ROB
  assign rob_full        = (num_entries == DEPTH);
  assign rob_empty       = (num_entries == 0);
  assign next_rob_id     = tail;
  assign flush_reg_id    = rob_entries[(rob_id_mem+1) % DEPTH].rd; // rd of the instruction after the branch/exception
`ifdef BP_PLUMB
  // With branch prediction a correctly predicted taken branch has no wrong path to flush.
  assign flush_rst       = bp_redirect_mem | trap_mret_mem | trap_sret_mem | sfencevmaM | fenceiM;
`else
  assign flush_rst       = pc_sel_mem | trap_mret_mem | trap_sret_mem | sfencevmaM | fenceiM;
`endif
  assign rob_head_o           = head;
  // Same in-window test the lsu_complete guard uses (rob.sv lsu_accept_o): an entry is live
  // iff it is valid AND its circular distance from head is inside the occupied window.
  wire [PTR_WIDTH-1:0] dfault_q_dist = dfault_q_id - head;
  assign dfault_q_live = rob_entries[dfault_q_id].valid && (dfault_q_dist < num_entries);
  assign rob_n_o              = num_entries;
  assign rob_head_is_store_o  = (num_entries > 0) && rob_entries[head].valid && rob_entries[head].is_store;

  // Distance from head, for completion validation. Explicit PTR_WIDTH: comparing against
  // the wider num_entries would promote the subtraction and break the modular wrap-around.
  wire [PTR_WIDTH-1:0] mul_rob_dist = mul_rob_id - head;
  wire [PTR_WIDTH-1:0] div_rob_dist = div_rob_id - head;
  // Loads are multi-cycle too (miss / HPTW / uncached MMIO), so a trap flush can orphan one
  // and it completes late into a recycled rob_id. lsu_complete therefore carries the same
  // {in-range & valid & !complete} check the mul/div ports use. NOTE: complete_wb is the one
  // completion source with NO such guard.
  wire [PTR_WIDTH-1:0] lsu_rob_dist = lsu_rob_id - head;

  // Block only that store's own entry; everything older retires normally. The store stays in
  // MEM under dprecheck_hold, so dmmu_serve_mem persists and the walker keeps its address --
  // the walk cannot starve.
  wire head_blocked = precise_block && (head == precise_block_id) && rob_entries[head].valid;


  logic commit;
  // Do NOT retire an excepting entry -- it stays at the head until the trap is taken.
  // The previous `reg_write & ~exception` let the entry pop with its result silently dropped,
  // so a misattributed stamp destroyed state instead of merely trapping.
  //
  // Safe because the trap is driven by commit_exception, not by commit (csr_file.sv),
  // and the entry is removed by the whole-ROB trap_flush rather than by a commit.
  assign commit = num_entries > 0
                  && rob_entries[head].valid
                  && ~rob_entries[head].exception
                  && (rob_entries[head].complete | (rob_entries[head].is_store && (`ROB_ST_READY | lsu_st_direct_valid) ))
                  && ~lsu_rob_stall
                  && ~head_blocked;


  // Valid entries in [head, rob_id_mem] at flush time. The naive (rob_id_mem - head + 1)
  // overcounts when earlier flushes already zeroed entries in the range, or when a commit
  // fires in the same cycle (head is valid pre-clock but commit removes it) -- hence the -1.
  logic [$clog2(DEPTH):0] flush_valid_count_base;
  logic [$clog2(DEPTH):0] flush_valid_count;
  always_comb begin
    flush_valid_count_base = '0;
    for (int fk = 0; fk < DEPTH; fk++) begin
      // In range iff fk's circular distance from head <= rob_id_mem's.
      if (((fk[PTR_WIDTH-1:0] - head) <= (rob_id_mem - head)) && rob_entries[fk].valid)
        flush_valid_count_base++;
    end
  end
  assign flush_valid_count = (commit && flush_valid_count_base > 0)
                             ? flush_valid_count_base - 1
                             : flush_valid_count_base;

  // A MEM-stage branch/trap outcome flushes the younger entries only for a LIVE entry, and not in
  // the cycle after a trap flush (stale MEM signals). The occupancy update below uses the same term.
`ifdef BP_PLUMB
  // Two jobs, split: RECORD the actual outcome on the entry (pc_select/next_pc feed the interrupt
  // EPC and PMU "taken" events, so a correctly predicted taken branch must still record it), and
  // FLUSH the younger entries (only on a mispredict or a real redirect).
  wire mem_record_fires = (pc_sel_mem | sfencevmaM | fenceiM | exception_mem | trap_mret_mem | trap_sret_mem)
                          && !trap_flush_prev && rob_entries[rob_id_mem].valid;
  wire mem_flush_fires  = (bp_redirect_mem | sfencevmaM | fenceiM | exception_mem | trap_mret_mem | trap_sret_mem)
                          && !trap_flush_prev && rob_entries[rob_id_mem].valid;
`else
  wire mem_flush_fires = (pc_sel_mem | sfencevmaM | fenceiM | exception_mem | trap_mret_mem | trap_sret_mem)
                         && !trap_flush_prev && rob_entries[rob_id_mem].valid;
  wire mem_record_fires = mem_flush_fires;
`endif

  // ---------------- ROB state machine ----------------
  // One sequential block, three arms: reset, whole-ROB trap flush, and normal operation.
  // Normal operation, in order: dispatch (tail++) -> MEM-stage update and wrong-path flush ->
  // completion from WB / LSU / MUL / DIV -> commit (head++). num_entries is adjusted once at
  // the end from the combination of dispatch, flush and commit that fired this cycle.
  always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n) begin
      tail <= '0;
      num_entries <= '0;
      head <= '0;
      trap_flush_prev <= 1'b0;
      for (int i = 0; i < DEPTH; i++) begin
        rob_entries[i] <= '0;
      end
    end else if (trap_flush) begin
      // Full ROB reset on trap — clear all entries, reset pointers
      tail <= '0;
      num_entries <= '0;
      head <= '0;
      for (int i = 0; i < DEPTH; i++) begin
`ifdef ROB_CLR_CTRL
        `ROB_CLR_CTRL_ENTRY(i)
`else
        rob_entries[i] <= '0;
`endif
      end
    end else begin
      // --- Dispatch: allocate the tail entry, mark valid & incomplete ---
`ifdef ROB_ALLOC_FREE
      // ROB_ALLOC_FREE (2026-10-09): write the payload into the free tail slot whenever the ROB is
      // not full, independent of valid_id (= rob_insert_id, which carries id_exe_reg_en and so the
      // whole stall network). The slot is not valid until valid_id allocates it, every reader is
      // qualified by .valid / num_entries, and later statements in this block (flush, commit)
      // still win. Takes the stall -> 132-fanout payload clock enable off the critical path.
      if (!rob_full) begin
`ifdef ROB_CLR_CTRL
        rob_entries[tail].mtval_value <= '0;   // no longer zeroed by the clears; an interrupt reads it
`endif
        rob_entries[tail].rd <= rd_id;
        rob_entries[tail].pc <= pc_id;
        rob_entries[tail].seq_next_pc <= seq_next_pc_id;
        rob_entries[tail].reg_write <= reg_write_id;
        rob_entries[tail].is_store  <= is_store_id;
        rob_entries[tail].is_atomic <= is_atomic_id;
        rob_entries[tail].iclass    <= iclass_id;   // PMU class (perf/fetch-pipeline merge)
`ifdef tracer
        rob_entries[tail].inst <= inst_id;
`endif
      end
      if (valid_id && !rob_full) begin
        rob_entries[tail].valid <= 1'b1;
        rob_entries[tail].complete <= 1'b0;
        rob_entries[tail].pc_select <= 1'b0;
        rob_entries[tail].exception <= 1'b0;
        tail <= (tail + 1) % DEPTH;
      end
`else
      if (valid_id && !rob_full) begin
        rob_entries[tail].valid <= 1'b1;
        rob_entries[tail].complete <= 1'b0;
        rob_entries[tail].rd <= rd_id;
        rob_entries[tail].pc <= pc_id;
        rob_entries[tail].seq_next_pc <= seq_next_pc_id;
        rob_entries[tail].reg_write <= reg_write_id;
        rob_entries[tail].pc_select <= 1'b0;
        rob_entries[tail].exception <= 1'b0;
        rob_entries[tail].is_store  <= is_store_id;
        rob_entries[tail].is_atomic <= is_atomic_id;
        rob_entries[tail].iclass    <= iclass_id;
`ifdef tracer
        rob_entries[tail].inst <= inst_id;
`endif
        tail <= (tail + 1) % DEPTH;
      end
`endif

      // --- MEM stage: record branch/trap outcome on the instruction's own entry ---
      // Requires a LIVE entry, and is skipped for one cycle after a trap (trap_flush_prev),
      // so a stale MEM signal cannot write a recycled or dead slot. Without the live check an
      // exception aimed at an invalid entry re-signalled forever: flush_valid_count is 0 so
      // num_entries stays 0, `commit` needs num_entries>0 and never fires, the PC freezes and
      // the I$ re-serves one fetch indefinitely.
      if (mem_record_fires) begin
        rob_entries[rob_id_mem].pc_select      <= pc_sel_mem;
        rob_entries[rob_id_mem].next_pc        <= next_pc_mem;
        rob_entries[rob_id_mem].exception      <= exception_mem;
        rob_entries[rob_id_mem].trap_mret      <= trap_mret_mem;
        rob_entries[rob_id_mem].trap_sret      <= trap_sret_mem;
        rob_entries[rob_id_mem].exception_code <= exception_code_mem;
        rob_entries[rob_id_mem].mtval_value    <= mtval_mem;
      end
      if (mem_flush_fires) begin
        // Flush ALL wrong-path entries (younger than rob_id_mem)
        // Entry i is younger if its circular distance from head > rob_id_mem's distance from head
        for (int i = 0; i < DEPTH; i++) begin
          if ((i[PTR_WIDTH-1:0] - head) > (rob_id_mem - head))
`ifdef ROB_CLR_CTRL
            `ROB_CLR_CTRL_ENTRY(i)
`else
            rob_entries[i] <= '0;
`endif
        end
        tail <= (rob_id_mem + 1) % DEPTH;
        num_entries <= flush_valid_count;
      end
        

      // --- AMO: the read phase dispatched as a load; flip to store for its write phase ---
      if(lsu_amo_set_store) begin
        rob_entries[lsu_amo_rob_id].is_store  <= 1'b1;
      end

      // --- Completion: writeback ---
      if (complete_wb) begin
        rob_entries[rob_id_wb].complete        <= 1'b1;
        rob_entries[rob_id_wb].rd_data         <= rd_data_wb;
      end

      // Completion logic from lsu TODO: exception info should also come from the lsu
      // Guard the load completion with the SAME
      // {in-range & valid & !complete} check the mul/div ports carry (below). A load orphaned by
      // a flush and completing late into a flushed/recycled slot is dropped here. (Primary defense
      // is the LSU-side source-kill in lsu.sv; this is belt-and-suspenders + catches double/late
      // completions into an invalid or already-complete slot.)
      if(lsu_complete && (lsu_rob_dist < num_entries) &&
         rob_entries[lsu_rob_id].valid && !rob_entries[lsu_rob_id].complete
         ) begin
        rob_entries[lsu_rob_id].complete      <= 1'b1;
        rob_entries[lsu_rob_id].rd_data       <= lsu_rd_data;
      end


      // --- Completion: multiply (multi-cycle, so range/valid-checked) ---
      // Gate with valid-range check: mul/div are multi-cycle and may complete
      // after the instruction was flushed and the ROB entry re-allocated.
      // A stale completion must NOT mark a re-allocated entry as complete.
      if(mul_complete && (mul_rob_dist < num_entries) &&
         rob_entries[mul_rob_id].valid && !rob_entries[mul_rob_id].complete) begin
        rob_entries[mul_rob_id].complete      <= 1'b1;
        rob_entries[mul_rob_id].rd_data       <= mul_rd_data;
      end
      // --- Completion: divide ---
      if(div_complete && (div_rob_dist < num_entries) &&
         rob_entries[div_rob_id].valid && !rob_entries[div_rob_id].complete) begin
        rob_entries[div_rob_id].complete      <= 1'b1;
        rob_entries[div_rob_id].rd_data       <= div_rd_data;
      end

      // --- Commit: retire the head entry ---
      if (commit) begin
`ifdef ROB_CLR_CTRL
        `ROB_CLR_CTRL_ENTRY(head)
`else
        rob_entries[head] <= '0;
`endif
        head <= (head + 1) % DEPTH;
      end else begin
        if(num_entries !=0 && ~rob_entries[head].valid) begin // head is pointing to flushed instruction should move onwards
          head <= (head + 1) % DEPTH;
        end
      end

      // Track trap_flush for one extra cycle to suppress stale MEM-stage signals
      trap_flush_prev <= trap_flush;


      // count logic (skip when flush or trap_flush sets num_entries directly)
      // Also skip when trap_flush_prev to prevent stale MEM signals from corrupting count
      // Must also skip on sfencevmaM/fenceiM which trigger the same flush path
      // Skipped exactly when the MEM-stage flush above set num_entries. A MEM event aimed at an
      // already-flushed entry (a wrong-path jump behind an excepting instruction) does not flush;
      // skipping the count then too lost that cycle's commit/dispatch (DEFECT_LOG F4).
      // NOTE trap_flush_prev is constant 0 (it is assigned only in this non-flush arm, where
      // trap_flush = 0; DEFECT_LOG F5), so the term below changes no behaviour. It is kept because
      // Vivado (-retiming) builds this form smallest: original 16183, without the term 16653, this
      // form 15691 LUTs out of context (docs/FETCH_PIPELINE_PLAN.md §8.2).
      if(!(mem_flush_fires | trap_flush_prev)) begin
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

  // ---------------- PMU observation ----------------
  assign retire_o          = commit;
  assign retire_iclass_o   = rob_entries[head].iclass;
  assign retire_redirect_o = rob_entries[head].pc_select;
  assign retire_rvc_o      = (rob_entries[head].seq_next_pc - rob_entries[head].pc) == 64'd2;
  assign head_valid_o      = (num_entries > 0) && rob_entries[head].valid;
  assign head_complete_o   = rob_entries[head].complete;
  assign head_iclass_o     = rob_entries[head].iclass;
  assign head_blocked_o    = head_blocked;

  // Operand read for decode: forward rd_data out of the ROB entry, with a ready bit so
  // ID stalls until the producer completes.
  always_comb begin
    rob_rs1_data  = rob_entries[rs1_rob_id].rd_data;
    rob_rs2_data  = rob_entries[rs2_rob_id].rd_data;
    rob_rs1_ready = rob_entries[rs1_rob_id].complete;
    rob_rs2_ready = rob_entries[rs2_rob_id].complete;
  end 

  // Commit outputs for the rest of the core. The condition differs from `commit` above:
  // it ALSO fires on .exception so the trap is reported (commit_exception) even though the
  // entry is not retired. commit_reg is suppressed on exception -- no valid result.
  always_comb begin
      // Commit logic
`ifdef ROB_XRET_UNBLK
      // ROB_XRET_UNBLK (2026-10-12): head_blocked (the MEM store awaiting its pre-check) gates only
      // the RETIRE outputs (commit_reg/store/is_atomic, rob_head_commit_o). The trap-side fire
      // fields (trap_mret/sret, pc_select, exception) and the data fields are driven from the head
      // whenever it is ready: a blocked head is that store, which is never an xRET, never a
      // redirect and never excepting (pb_exc_q / dfault_delivered_q release the block on the edge
      // the stamp lands) -- a_headblk_plain below. Data fields reach the CSRs only through
      // trap / rob_head_commit_o, both 0 while blocked. Cuts precheck -> precise_block ->
      // head_blocked out of commit -> xRET -> irq -> trap (152.9 MHz family D).
      if (num_entries > 0 && rob_entries[head].valid && (rob_entries[head].complete | rob_entries[head].exception | (rob_entries[head].is_store && (`ROB_ST_READY | lsu_st_direct_valid) ))) begin
        commit_reg            = rob_entries[head].reg_write & ~rob_entries[head].exception & ~head_blocked;
`else
      if (num_entries > 0 && rob_entries[head].valid && (rob_entries[head].complete | rob_entries[head].exception | (rob_entries[head].is_store && (`ROB_ST_READY | lsu_st_direct_valid) )) && !head_blocked) begin

        // Commit to register file (suppress reg write on exception — no valid result)
        commit_reg            = rob_entries[head].reg_write & ~rob_entries[head].exception;
`endif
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
`ifdef ROB_XRET_UNBLK
        commit_store          = rob_entries[head].is_store && (`ROB_ST_READY | lsu_st_direct_valid) && ~head_blocked;
        commit_is_atomic      = rob_entries[head].is_atomic & ~head_blocked;
        rob_head_commit_o     = ~head_blocked; // interrupt may be taken on this edge
`else
        commit_store          = rob_entries[head].is_store && (`ROB_ST_READY | lsu_st_direct_valid);
        commit_is_atomic      = rob_entries[head].is_atomic;
        rob_head_commit_o     = 1'b1; // interrupt may be taken on this edge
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
        rob_head_commit_o     = 1'b0; // AUDIT-FIX INT1/INT2: no commit this cycle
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
  // ---- Witness for the unguarded lsu_complete race ----
  // mul/div completions carry the guard {valid && !complete && dist<num_entries} against the
  // flush+re-allocation race; lsu_complete does not. This witness fires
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
  // trap_flush_prev never asserts (DEFECT_LOG F5), so its intended one-cycle suppression after a
  // trap flush does not exist. Check that it is not needed: the cycle after a trap flush is quiet
  // (nothing dispatches into or commits from the just-emptied ROB). Uses its own registered copy.
  logic fml_trap_flush_q;
  always_ff @(posedge clk or negedge reset_n)
    if (!reset_n) fml_trap_flush_q <= 1'b0; else fml_trap_flush_q <= trap_flush;
  fml_post_trap_quiet: assert property (
      @(posedge clk) disable iff (!reset_n)
      fml_trap_flush_q |-> !(valid_id && !rob_full) && !commit
  );

`ifdef ROB_XRET_UNBLK
`ifndef SYNTHESIS
  // The fields ROB_XRET_UNBLK no longer gates with head_blocked must be 0 on a blocked head.
  a_headblk_plain: assert property (@(posedge clk) disable iff (!reset_n)
      (head_blocked && num_entries > 0) |-> !(rob_entries[head].trap_mret | rob_entries[head].trap_sret
                                             | rob_entries[head].pc_select | rob_entries[head].exception));
`endif
`endif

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

  // ================= EXCEPTION-STAMP ATTRIBUTION =================
  // The properties above cover occupancy, the valid window and completion. None of them covers
  // WHICH entry an exception is stamped on -- register writes can be destroyed with all of them
  // satisfied. These two close that gap.
  //
  // An exception must be stamped on the FAULTING instruction's own index. data_path.sv drives
  // .rob_id_mem(dfault_fire ? rob_head : ...) for a DEFERRED memory fault, so the stamp can
  // land on an unrelated older instruction whose result is then discarded.

  // An `exception_mem |-> valid` assertion was tried and removed: the stamp block is already
  // guarded by `rob_entries[rob_id_mem].valid`, so a stamp aimed at a dead entry is deliberately
  // ignored rather than lost, and the assertion fired on legitimate D-side PMP load access
  // faults. Do not re-add it without the same guard.

  // A non-store entry that has already produced its result
  // cannot legitimately fault afterwards -- if it is complete, the fault belongs to some OTHER
  // instruction and stamping it here destroys a correct result. Stores are excluded: a store
  // legitimately completes its address phase and can still raise a deferred translation fault.
  a_exc_entry_unsafe: assert property (
      @(posedge clk) disable iff (!reset_n)
      (exception_mem && !trap_flush && !rob_entries[rob_id_mem].is_store)   // trap_flush wins over the stamp (F17)
      |-> !rob_entries[rob_id_mem].complete
  );
`endif



endmodule
