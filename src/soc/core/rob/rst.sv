// register status table 
module rst #(
    parameter ROB_DEPTH = 16
    )(
    input logic clk, 
    input logic reset_n,
    input logic [4:0] rs1_id,
    input logic [4:0] rs2_id,
    input logic [4:0] rd_id, 
    input logic valid_id,

    input logic [$clog2(ROB_DEPTH)-1:0] rob_id_id,
    input logic reg_write_id,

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

    rst_entry_t rst_entries [31:0]; // 32 integer registers
    integer i;
    
    // RST logic 
    always_ff @(negedge reset_n or posedge clk) begin
        if (!reset_n) begin
            for (i = 1; i < 32; i = i + 1) begin
                rst_entries[i].valid <= 1'b1;
                rst_entries[i].rob_id <= '0;
            end
        end else begin
            // on new instruction
            if (reg_write_id) begin
                rst_entries[rd_id].valid <= 1'b0;
                rst_entries[rd_id].rob_id <= rob_id_id;
            end

            // on commit set valid bit
            if (commit_reg & rst_entries[commit_rd].rob_id == commit_rob_id) begin
                rst_entries[commit_rd].valid <= 1'b1;
            end

            // on flush reset the RST entries
            if (flush_rst) begin
                rst_entries[flush_reg_id].valid <= 1'b1;
            end
            
        end
    end

    // read logic
    always_comb begin
        rs1_rob_id = rst_entries[rs1_id].rob_id;
        rs2_rob_id = rst_entries[rs2_id].rob_id;
        rs1_valid = rst_entries[rs1_id].valid;
        rs2_valid = rst_entries[rs2_id].valid;
    end

    assign rst_entries[0].valid = 1'b1; // x0 is always valid
    assign rst_entries[0].rob_id = '0;
endmodule 