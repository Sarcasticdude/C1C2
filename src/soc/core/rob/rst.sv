// Register status table: for each architectural register, is its current value already in the
// register file, or still in flight in the ROB?
//   valid = 1 -> read the value from the RF
//   valid = 0 -> the producer is still in the ROB, at rob_id
// x0 is excluded (entries 31:1). ROB_DEPTH is overridden by the instantiating module.
module rst #(
    parameter ROB_DEPTH = 16
    )(
    input logic clk, 
    input logic reset_n,
    input logic [4:0] rs1_id,
    input logic [4:0] rs2_id,

    // input logic [4:0] rd_id, 
    // input logic valid_id,
    // input logic [$clog2(ROB_DEPTH)-1:0] rob_id_id,
    // input logic reg_write_id,

    input logic [4:0] rd_exe,
    input logic valid_exe,
`ifdef RST_BYP_EXE
    input logic valid_exe_byp,   // RST_BYP_EXE: valid_exe without the exe_mem_reg_en term
`endif
    input logic [$clog2(ROB_DEPTH)-1:0] rob_id_exe,
    input logic reg_write_exe,

    input logic commit_reg,
    input logic [4:0] commit_rd, 
    input logic [$clog2(ROB_DEPTH)-1:0] commit_rob_id,

    input logic flush_rst,
    input logic [4:0] flush_reg_id,
    input logic [$clog2(ROB_DEPTH)-1:0] flush_rob_id,  // ROB ID of the flushing instruction
    input logic [$clog2(ROB_DEPTH)-1:0] rob_head,      // ROB head for circular age comparison
    input logic trap_flush,  // Full RST reset on trap/exception

    output logic [$clog2(ROB_DEPTH)-1:0] rs1_rob_id,
    output logic [$clog2(ROB_DEPTH)-1:0] rs2_rob_id,
    output logic rs1_valid,
    output logic rs2_valid

    ); 


    typedef struct packed {
        logic valid;
        logic [$clog2(ROB_DEPTH)-1:0] rob_id;
    } rst_entry_t;

    rst_entry_t rst_entries [31:1]; // 32 integer registers
    integer i;

    logic insert_exe;
    localparam PTR_W = $clog2(ROB_DEPTH);

    assign insert_exe = reg_write_exe && valid_exe && rd_exe;

    // RST_BYP_EXE (2026-10-08): the read-port bypass only needs to be right when ID can
    // consume it, and every consumer (if_id/id_exe/pc enables, rob_insert_id, the
    // id_exe_reg_clr rob_stall_id term) is already off whenever exe_mem_reg_en=0
    // (pipeline_controller.sv:64-68; icache_stall_pc follows icache_stall when
    // ~redirect_override). Dropping that term takes icache_stall / lsu_stall /
    // atomic_unit_stall off rs*_rob_id -> forwarding -> rob_stall_id -> enables. The table
    // WRITE keeps insert_exe.
    logic byp_exe;
`ifdef RST_BYP_EXE
    assign byp_exe = reg_write_exe && valid_exe_byp && rd_exe;
`else
    assign byp_exe = insert_exe;
`endif

    // Age of the flushing instruction, measured from the ROB head. Explicit width so the
    // subtraction keeps its modular wrap-around instead of being promoted.
    wire [PTR_W-1:0] flush_dist = flush_rob_id - rob_head;

    // Reset and trap_flush make every register readable from the RF; normal operation then
    // handles dispatch (mark in-flight), commit (mark readable) and branch flush (undo the
    // marks belonging to wrong-path instructions).
    always_ff @(negedge reset_n or posedge clk) begin
        if (!reset_n) begin
            for (i = 1; i < 32; i = i + 1) begin
                rst_entries[i].valid <= 1'b1;
                rst_entries[i].rob_id <= '0;
            end
        end else if (trap_flush) begin
            // ROB is cleared, so every register is readable from the RF again.
            for (i = 1; i < 32; i = i + 1) begin
                rst_entries[i].valid <= 1'b1;
            end
        end else begin
            // Dispatch: rd now has an in-flight producer at rob_id_exe.
            if (insert_exe) begin
                rst_entries[rd_exe].valid <= 1'b0;
                rst_entries[rd_exe].rob_id <= rob_id_exe;
            end

            // Commit: the value reaches the RF, so rd is readable again -- but only if this
            // entry still points at the committing instruction. A younger producer may have
            // claimed rd since, and an insert in the same cycle takes precedence.
            if (commit_reg && commit_rd && (rst_entries[commit_rd].rob_id == commit_rob_id) && ~(insert_exe && (rd_exe == commit_rd))) begin
                rst_entries[commit_rd].valid <= 1'b1;
            end

            // Branch redirect: an entry whose producer is YOUNGER than the flushing
            // instruction is on the wrong path, so its mark is undone. Younger means a greater
            // circular distance from the ROB head.
            if (flush_rst) begin
                for (i = 1; i < 32; i = i + 1) begin
                    if (!rst_entries[i].valid) begin
                        if (PTR_W'(rst_entries[i].rob_id - rob_head) > flush_dist)
                            rst_entries[i].valid <= 1'b1;
                    end
                end
            end

        end
    end

    // Read ports. x0 always reads valid. A register written by the instruction dispatching
    // this cycle is reported as in-flight against the new rob_id, since the table itself does
    // not update until the clock edge.
    always_comb begin
        rs1_rob_id = rs1_id ? (byp_exe & (rs1_id == rd_exe) ? rob_id_exe : rst_entries[rs1_id].rob_id) : 'b0; 
        rs1_valid  = rs1_id ? (byp_exe & (rs1_id == rd_exe) ? 1'b0 : rst_entries[rs1_id].valid) : 'b1;
        rs2_rob_id = rs2_id ? (byp_exe & (rs2_id == rd_exe) ? rob_id_exe : rst_entries[rs2_id].rob_id) : 'b0;
        rs2_valid  = rs2_id ? (byp_exe & (rs2_id == rd_exe) ? 1'b0 : rst_entries[rs2_id].valid) : 'b1;
    end


    // Per-entry taps for the trace writer.
    `ifdef tracer 
        genvar j;
        generate
          for (j = 1; j < 32; j++) begin : rst_dump
               wire valid_;
                wire [$clog2(ROB_DEPTH)-1:0] rob_id_;
                assign valid_  = rst_entries[j].valid;
                assign rob_id_ = rst_entries[j].rob_id;
            end
        endgenerate
    `endif

endmodule 
