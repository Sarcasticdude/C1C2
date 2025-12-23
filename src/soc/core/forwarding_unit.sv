module forwarding_unit (
    input wire [4:0] rs1_id,
    input wire [4:0] rs2_id,
    input wire [4:0] rs1_exe,
    input wire [4:0] rs2_exe,
    input wire [4:0] rs2_mem,
    input wire [4:0] rd_mem,
    input wire [4:0] rd_wb,
    input wire [4:0] commit_rd,
    input wire commit_reg,
    input wire reg_write_mem,
    input wire reg_write_wb,
    input wire mul_hazard,
    input wire mul_ready,

    output logic [1:0] forward_rd1_id,
    output logic [1:0] forward_rd2_id,
    output wire [1:0] forward_rd1_exe,
    output wire [1:0] forward_rd2_exe,
    output wire forward_rd2_mem
);

//  Forwarding to ID stage - now includes MEM stage forwarding
//  Priority: MEM > WB > ROB > Register File
//  Encoding: 00=RegFile, 01=MEM, 10=WB, 11=ROB

    // Forwarding for rs1 at ID stage
    always_comb begin
        if (reg_write_mem & (rs1_id == rd_mem) & (rd_mem != 0)) begin
            forward_rd1_id = 2'b01;  // Forward from MEM stage (highest priority)
        end else if (reg_write_wb & (rs1_id == rd_wb) & (rd_wb != 0)) begin
            forward_rd1_id = 2'b10;  // Forward from WB stage
        end else if (commit_reg & (rs1_id == commit_rd) & (commit_rd != 0)) begin
            forward_rd1_id = 2'b11;  // Forward from ROB
        end else begin
            forward_rd1_id = 2'b00;  // Use register file (no forwarding)
        end
    end

    // Forwarding for rs2 at ID stage
    always_comb begin
        if (reg_write_mem & (rs2_id == rd_mem) & (rd_mem != 0)) begin
            forward_rd2_id = 2'b01;  // Forward from MEM stage (highest priority)
        end else if (reg_write_wb & (rs2_id == rd_wb) & (rd_wb != 0)) begin
            forward_rd2_id = 2'b10;  // Forward from WB stage
        end else if (commit_reg & (rs2_id == commit_rd) & (commit_rd != 0)) begin
            forward_rd2_id = 2'b11;  // Forward from ROB
        end else begin
            forward_rd2_id = 2'b00;  // Use register file (no forwarding)
        end
    end
//  Forwarding to exe stage
    assign forward_rd1_exe[0] = reg_write_mem & (rs1_exe == rd_mem) & (rd_mem!=0);
    assign forward_rd1_exe[1] = reg_write_wb  & (rs1_exe == rd_wb ) & (rd_wb!=0 ) & ~forward_rd1_exe[0];
    assign forward_rd2_exe[0] = reg_write_mem & (rs2_exe == rd_mem) & (rd_mem!=0);
    assign forward_rd2_exe[1] = reg_write_wb  & (rs2_exe == rd_wb ) & (rd_wb!=0 ) & ~forward_rd2_exe[0];
//  Forwarding to mem stage
    assign forward_rd2_mem    = reg_write_wb  & (rs2_mem == rd_wb ) & (rd_wb!=0 );


endmodule