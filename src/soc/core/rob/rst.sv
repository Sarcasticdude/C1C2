// register status table 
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
    input logic [$clog2(ROB_DEPTH)-1:0] rob_id_exe,
    input logic reg_write_exe,

    input logic commit_reg,
    input logic [4:0] commit_rd, 
    input logic [$clog2(ROB_DEPTH)-1:0] commit_rob_id,

    input logic flush_rst,
    input logic [4:0] flush_reg_id,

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

    assign insert_exe = reg_write_exe && valid_exe && rd_exe;
    
    // RST logic 
    always_ff @(negedge reset_n or posedge clk) begin
        if (!reset_n) begin
            for (i = 1; i < 32; i = i + 1) begin
                rst_entries[i].valid <= 1'b1;
                rst_entries[i].rob_id <= '0;
            end
        end else begin
            // on new instruction
            if (insert_exe) begin
                rst_entries[rd_exe].valid <= 1'b0;
                rst_entries[rd_exe].rob_id <= rob_id_exe;
            end

            // on commit set valid bit
            if (commit_reg && commit_rd && (rst_entries[commit_rd].rob_id == commit_rob_id) && ~(insert_exe && (rd_exe == commit_rd))) begin
                rst_entries[commit_rd].valid <= 1'b1;
            end

            // on flush: DO NOT unconditionally restore RST entries to valid.
            // Wrong-path instructions are blocked from updating RST by the
            // valid_exe_to_rst gating (exe_mem_reg_clr = branch_hazard = 1 in
            // the same cycle). So the RST correctly still points to the last
            // correct (pre-flush) instruction. Restoring valid here would clobber
            // a valid RST entry pointing to a pending in-order instruction,
            // causing the consumer to read stale register file data.
            // if (flush_rst && flush_reg_id) begin
            //     rst_entries[flush_reg_id].valid <= 1'b1;
            // end
            
        end
    end

    // read logic
    always_comb begin
        rs1_rob_id = rs1_id ? (insert_exe & (rs1_id == rd_exe) ? rob_id_exe : rst_entries[rs1_id].rob_id) : 'b0; 
        rs1_valid  = rs1_id ? (insert_exe & (rs1_id == rd_exe) ? 1'b0 : rst_entries[rs1_id].valid) : 'b1;
        rs2_rob_id = rs2_id ? (insert_exe & (rs2_id == rd_exe) ? rob_id_exe : rst_entries[rs2_id].rob_id) : 'b0;
        rs2_valid  = rs2_id ? (insert_exe & (rs2_id == rd_exe) ? 1'b0 : rst_entries[rs2_id].valid) : 'b1;
    end


    // dump rst enteries 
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