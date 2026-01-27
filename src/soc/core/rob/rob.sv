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
    input logic                      exception_code_mem, 
    
    // signals from the writeback stage
    input logic                      complete_wb,
    input logic [$clog2(DEPTH) -1:0] rob_id_wb,
    input logic [63:0]               rd_data_wb,

    // signals from the lsu for load/store completion
    // input logic                      lsu_is_atomic_ld, // TODO: not needed (to capture data)
    // input logic                      lsu_is_atomic_st, // to commit store and reg
    // input logic                      lsu_amo_complete, // TODO: not needed
    input logic                      lsu_complete,
    input logic [$clog2(DEPTH) -1:0] lsu_rob_id,
    input logic [63:0]               lsu_rd_data,
    input logic                      lsu_rob_stall,

    // signals from the multiply unit for direct completion
    input logic                      mul_complete,
    input logic [$clog2(DEPTH) -1:0] mul_rob_id,
    input logic [63:0]               mul_rd_data,
    
    // signals from the div unit for direct completion
    input logic                      div_complete,
    input logic [$clog2(DEPTH) -1:0] div_rob_id,
    input logic [63:0]               div_rd_data,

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

    // rob read from the decode stage (for operands)

    input logic [$clog2(DEPTH) -1:0] rs1_rob_id,
    input logic [$clog2(DEPTH) -1:0] rs2_rob_id,
    output logic                     rob_rs1_ready,
    output logic                     rob_rs2_ready,
    output logic [63:0]               rob_rs1_data,
    output logic [63:0]               rob_rs2_data,

    output logic [4:0]                flush_reg_id, // to flush the rst entry (set the valid bit from 0 to 1)
    output logic                      flush_rst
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
    logic          is_store;          // is this a store instruction?`
    logic          is_atomic;          // is this an amo instruction?`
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
  // ---------------- ROB Storage ----------------
  rob_entry_t rob_entries [DEPTH];    
  logic [PTR_WIDTH-1:0] head, tail;
  logic [$clog2(DEPTH):0] num_entries; // number of valid entries in the ROB
  assign rob_full        = (num_entries == DEPTH);
  assign rob_empty       = (num_entries == 0);
  assign next_rob_id     = tail;
  assign flush_reg_id    = rob_entries[(rob_id_mem+1) % DEPTH].rd; // rd of the instruction after the branch/exception
  assign flush_rst       = pc_sel_mem | trap_mret_mem | trap_sret_mem;


  logic commit;
  logic flush_active;
  logic commit_exception_flush; // flush ROB on exception commit
  assign flush_active = pc_sel_mem | trap_mret_mem | trap_sret_mem; // exceptions handled at commit, not MEM stage
  assign commit = num_entries > 0
                  && rob_entries[head].valid
                  && (rob_entries[head].complete | rob_entries[head].is_store & ~rob_entries[head].is_atomic)
                  && ~lsu_rob_stall;
  assign commit_exception_flush = commit && rob_entries[head].exception;
  // ---------------- ROB Logic ----------------
  always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n) begin
      tail <= '0;
      num_entries <= '0;
      head <= '0;
      for (int i = 0; i < DEPTH; i++) begin
        rob_entries[i] <= '0;
      end
    end else begin
      // Insertion logic (block allocation during flush or exception commit)
      if (valid_id && !rob_full && !flush_active && !commit_exception_flush) begin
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
      if (pc_sel_mem | exception_mem | trap_mret_mem | trap_sret_mem) begin
        rob_entries[rob_id_mem].pc_select      <= pc_sel_mem;
        rob_entries[rob_id_mem].next_pc        <= next_pc_mem;
        rob_entries[rob_id_mem].exception      <= exception_mem;
        rob_entries[rob_id_mem].trap_mret      <= trap_mret_mem;
        rob_entries[rob_id_mem].trap_sret      <= trap_sret_mem;
        rob_entries[rob_id_mem].exception_code <= exception_code_mem;
      end

      // MEM-stage flush: only for branches and trap returns (pipeline is also flushed by pipeline_controller)
      if (flush_active) begin
        // Flush ALL entries from rob_id_mem+1 to tail (circular range)
        for (int i = 0; i < DEPTH; i++) begin
          if (((rob_id_mem + 1) % DEPTH <= tail) ?
              (i[PTR_WIDTH-1:0] >= (rob_id_mem + 1) % DEPTH && i[PTR_WIDTH-1:0] < tail) :
              (i[PTR_WIDTH-1:0] >= (rob_id_mem + 1) % DEPTH || i[PTR_WIDTH-1:0] < tail))
            rob_entries[i] <= '0;
        end
        tail <= (rob_id_mem + 1) % DEPTH;
      end


      // Completion logic from writeback stage
      if (complete_wb) begin
        rob_entries[rob_id_wb].complete        <= 1'b1;
        rob_entries[rob_id_wb].rd_data         <= rd_data_wb;
      end

      // Atomic intructions will be left to store only after execution, so their status is changed from atomic to store
      // Completion logic from lsu TODO: exception info should also come from the lsu
      if(lsu_complete) begin
        rob_entries[lsu_rob_id].complete      <= ~rob_entries[lsu_rob_id].is_atomic; // don't complete incase of atomic (amo op or store pending)
        rob_entries[lsu_rob_id].is_atomic     <= 1'b0;
        rob_entries[lsu_rob_id].is_store      <= rob_entries[lsu_rob_id].is_atomic;
        rob_entries[lsu_rob_id].rd_data       <= lsu_rd_data; // only save old mem data (incase of atomic)
      end

      // if(lsu_is_atomic_st) begin
      //   rob_entries[lsu_rob_id].complete      <= 1'b1; // complete after amo_op to mem write
      // end

      // Completion logic from multiply unit
      if(mul_complete) begin
        rob_entries[mul_rob_id].complete      <= 1'b1;
        rob_entries[mul_rob_id].rd_data       <= mul_rd_data;
      end
      // Completion logic from div unit
      if(div_complete) begin
        rob_entries[div_rob_id].complete      <= 1'b1;
        rob_entries[div_rob_id].rd_data       <= div_rd_data;
      end

      // Commit logic
      if (commit) begin
        rob_entries[head] <= '0;
        head <= (head + 1) % DEPTH;

        // Exception commit: flush all subsequent ROB entries (trap signal from CSR flushes the pipeline)
        if (rob_entries[head].exception) begin
          for (int i = 0; i < DEPTH; i++) begin
            if (((head + 1) % DEPTH <= tail) ?
                (i[PTR_WIDTH-1:0] >= (head + 1) % DEPTH && i[PTR_WIDTH-1:0] < tail) :
                (i[PTR_WIDTH-1:0] >= (head + 1) % DEPTH || i[PTR_WIDTH-1:0] < tail))
              rob_entries[i] <= '0;
          end
          tail <= (head + 1) % DEPTH;
        end
      end else begin
        if(num_entries !=0 && ~rob_entries[head].valid) begin // head is pointing to flushed instruction, should move onwards
          head <= (head + 1) % DEPTH;
        end
      end

    end

    // count logic
    if (commit_exception_flush) begin
      // Exception commit: everything after head is flushed, head itself is committed
      num_entries <= 0;
    end else if (flush_active) begin
      // MEM-stage flush: recalculate num_entries = entries from effective head to rob_id_mem (inclusive)
      // If commit or head-skip also fires this cycle, head advances by 1
      if (commit || (num_entries != 0 && ~rob_entries[head].valid))
        num_entries <= ((rob_id_mem - head) + DEPTH) % DEPTH;       // (head+1) to rob_id_mem inclusive
      else
        num_entries <= ((rob_id_mem - head) + DEPTH) % DEPTH + 1;   // head to rob_id_mem inclusive
    end else if(commit) begin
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
  end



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
      // Commit logic // (rob_entries[head].is_store & ~rob_entries[head].reg_write) in case of atomic??
      if (num_entries > 0 && rob_entries[head].valid && (rob_entries[head].complete | (rob_entries[head].is_store & ~rob_entries[head].is_atomic))) begin

        // Commit to register file
        commit_reg            = rob_entries[head].reg_write;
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
        commit_store          = rob_entries[head].is_store;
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