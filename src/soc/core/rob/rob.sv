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

    // ROB head pointer — exposed for LSU selective comp_q flush
    output logic [PTR_WIDTH-1:0]      rob_head_o,
    // ROB current occupancy — exposed so LSU can validate store rob_ids are live
    output logic [$clog2(DEPTH):0]    rob_n_o,
    // Head-is-store signal: 1 when ROB head is a valid store (not yet committed)
    output logic                      rob_head_is_store_o,
    // Direct valid from LSU: store is at MEM and matches ROB head (bypass comp_q case)
    input  logic                      lsu_st_direct_valid
);



  // ---------------- ROB Entry definition ----------------
  typedef struct packed {
    logic          valid;
    logic          complete;

    logic [5:0]    rd;
    logic [63:0]   rd_data;

    logic [63:0]   pc;

    logic          pc_select;         // 1 => needs redirect
    logic [63:0]   next_pc;           // target if branch/exception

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
`ifdef ILA_COMMIT
  (* mark_debug = "true" *)
`endif
  rob_entry_t rob_entries [DEPTH];
`ifdef ILA_COMMIT
  (* mark_debug = "true" *)
`endif
  logic [PTR_WIDTH-1:0] head, tail;
  logic [$clog2(DEPTH):0] num_entries; // number of valid entries in the ROB
  assign rob_full        = (num_entries == DEPTH);
  assign rob_empty       = (num_entries == 0);
  assign next_rob_id     = tail;
  assign flush_reg_id    = rob_entries[(rob_id_mem+1) % DEPTH].rd; // rd of the instruction after the branch/exception
  assign flush_rst       = pc_sel_mem | trap_mret_mem | trap_sret_mem | sfencevmaM | fenceiM;
  assign rob_head_o           = head;
  assign rob_n_o              = num_entries;
  assign rob_head_is_store_o  = (num_entries > 0) && rob_entries[head].valid && rob_entries[head].is_store;

  // Distance from head for mul/div completion validation.
  // Explicit PTR_WIDTH to prevent Verilog width promotion (the comparison
  // with 7-bit num_entries would otherwise widen the subtraction to 7 bits,
  // breaking the modular wrap-around arithmetic).
  wire [PTR_WIDTH-1:0] mul_rob_dist = mul_rob_id - head;
  wire [PTR_WIDTH-1:0] div_rob_dist = div_rob_id - head;

  logic commit;
  assign commit = num_entries > 0
                  && rob_entries[head].valid
                  && (rob_entries[head].complete | rob_entries[head].exception | (rob_entries[head].is_store && ((lsu_st_rob_id == head && lsu_st_comp_valid) | lsu_st_direct_valid) ))
                  && ~lsu_rob_stall;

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
      for (int i = 0; i < DEPTH; i++) begin
        rob_entries[i] <= '0;
      end
    end else if (trap_flush) begin
      // Full ROB reset on trap — clear all entries, reset pointers
      tail <= '0;
      num_entries <= '0;
      head <= '0;
      for (int i = 0; i < DEPTH; i++) begin
        rob_entries[i] <= '0;
      end
    end else begin
      // Insertion logic
      if (valid_id && !rob_full) begin
        rob_entries[tail].valid <= 1'b1;
        rob_entries[tail].complete <= 1'b0;
        rob_entries[tail].rd <= rd_id;
        rob_entries[tail].pc <= pc_id;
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
      if ((pc_sel_mem | sfencevmaM | fenceiM | exception_mem | trap_mret_mem | trap_sret_mem) && !trap_flush_prev) begin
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
        rob_entries[rob_id_wb].complete        <= 1'b1;
        rob_entries[rob_id_wb].rd_data         <= rd_data_wb;
      end

      // Completion logic from lsu TODO: exception info should also come from the lsu
      if(lsu_complete) begin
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
      trap_flush_prev <= trap_flush;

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
    rob_rs1_ready = rob_entries[rs1_rob_id].complete;
    rob_rs2_ready = rob_entries[rs2_rob_id].complete;
  end 


  // Combinational logic for commit outputs
  always_comb begin
      // Commit logic
      if (num_entries > 0 && rob_entries[head].valid && (rob_entries[head].complete | rob_entries[head].exception | (rob_entries[head].is_store && ((lsu_st_rob_id == head && lsu_st_comp_valid) | lsu_st_direct_valid) ))) begin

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
        `endif
        // logic for branches, jumps, traps
        commit_pc_select      = rob_entries[head].pc_select;
        commit_trap_mret      = rob_entries[head].trap_mret;
        commit_trap_sret      = rob_entries[head].trap_sret;
        commit_next_pc        = rob_entries[head].next_pc;
        commit_exception      = rob_entries[head].exception;
        commit_exception_code = rob_entries[head].exception_code;
        commit_exception_pc   = rob_entries[head].pc;
        commit_mtval          = rob_entries[head].mtval_value;
        commit_store          = rob_entries[head].is_store && ((lsu_st_rob_id == head && lsu_st_comp_valid) | lsu_st_direct_valid);
        commit_is_atomic      = rob_entries[head].is_atomic;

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
        commit_exception      = 1'b0;
        commit_exception_code = 6'b0;
        commit_exception_pc   = 64'b0;
        commit_mtval          = 64'b0;
        commit_store          = 1'b0;
        commit_is_atomic      = 1'b0;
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
endmodule 