module forwarding_unit #(
    parameter ROB_DEPTH = 32
)(
    input wire [4:0] rs1_id,
    input wire [4:0] rs2_id,
    input wire [4:0] rs1_exe,
    input wire [4:0] rs2_exe,
    input wire [4:0] rs2_mem,
    input wire [4:0] rd_exe,
    input wire [4:0] rd_mem,
    input wire [4:0] rd_wb,
    input wire [4:0] commit_rd,
    input wire commit_reg,
    input wire reg_write_exe,
    input wire reg_write_mem,
    input wire reg_write_wb,
`ifdef EXEFWD_VALID_FIX
    // 2026-08-06: stage-validity qualifiers. FWDSEL proved (silicon, promote-at-commit) that the
    // ID stage reads the CORRECT base register while the committed MEM address is computed from a
    // STALE one -- the EXE-stage bypass below matched a RETAINED (stall-held / bubble) MEM/WB
    // pipeline register on rd alone and overrode the correct ID operand. Qualify every match
    // with "an instruction is actually THERE".
    input logic inst_valid_mem,
    input logic inst_valid_wb,
`endif
    input wire mem_to_reg_exe,      // NEW: blocks EXE forwarding for loads (address not data)
    input wire mem_to_reg_pipl_mem, // Pipelined mem_to_reg from exe_mem register (blocks MEM forwarding for loads)
    input wire mem_to_reg_wb, // Added input
    input wire is_atomic_wb, // Added input
    input wire rst_rs1_valid,
    input wire rst_rs2_valid,
    input wire mul_hazard,
    input wire mul_ready,
    input wire exe_use_rs1_id,  // Instruction uses rs1 (0 for LUI, AUIPC)
    input wire exe_use_rs2_id,  // Instruction uses rs2

    // ROB ID signals for WB forwarding guard
    input wire [$clog2(ROB_DEPTH)-1:0] rob_id_wb,
    input wire [$clog2(ROB_DEPTH)-1:0] rs1_rob_id,
    input wire [$clog2(ROB_DEPTH)-1:0] rs2_rob_id,

    output logic [2:0] forward_rd1_id,
    output logic [2:0] forward_rd2_id,
    output wire [1:0] forward_rd1_exe,
    output wire [1:0] forward_rd2_exe,
    output wire forward_rd2_mem
);

//  Forwarding to ID stage - includes EXE, MEM, WB, and ROB forwarding
//  Priority: EXE > MEM > WB > ROB (if !rst_valid) > Register File
//  Encoding: 000=RegFile, 001=EXE, 010=MEM, 011=WB, 100=ROB
//
//  FIX: When EXE/MEM has a LOAD writing to the same register, the loaded
//  data is NOT available yet (EXE has the address, MEM has enqueued to LSU).
//  In these cases, force the ROB path (3'b100) so rob_read_stall will hold
//  the pipeline until the load completes. This prevents stale WB values
//  from being forwarded when a newer load to the same register is pending.

    // Forwarding for rs1 at ID stage
`ifdef NO_FWD
    // NO_FWD (2026-09-24, BISECTION): disable every bypass path and route all in-flight
    // dependencies through the ROB (3'b100). data_path.sv:1943 rob_read_stall already
    // holds the consumer until rob_rsX_ready, so this converts the machine from
    // bypass-forwarding to stall-on-dependency using only pre-existing, correct logic.
    // Purpose: bisect whether the ld.so corruption lives in the forwarding network.
    // See docs/NO_FWD_BISECTION_PLAN.md.
    always_comb begin
        if (!exe_use_rs1_id)
            forward_rd1_id = 3'b000;
        else if ((reg_write_exe & (rs1_id == rd_exe) & (rd_exe != 0))
              |  (reg_write_mem & (rs1_id == rd_mem) & (rd_mem != 0))
              |  (reg_write_wb  & (rs1_id == rd_wb ) & (rd_wb  != 0)))
            forward_rd1_id = 3'b100;
        else if (!rst_rs1_valid & (rs1_id != 0))
            forward_rd1_id = 3'b100;
        else
            forward_rd1_id = 3'b000;
    end
    always_comb begin
        if (!exe_use_rs2_id)
            forward_rd2_id = 3'b000;
        else if ((reg_write_exe & (rs2_id == rd_exe) & (rd_exe != 0))
              |  (reg_write_mem & (rs2_id == rd_mem) & (rd_mem != 0))
              |  (reg_write_wb  & (rs2_id == rd_wb ) & (rd_wb  != 0)))
            forward_rd2_id = 3'b100;
        else if (!rst_rs2_valid & (rs2_id != 0))
            forward_rd2_id = 3'b100;
        else
            forward_rd2_id = 3'b000;
    end
`else
    always_comb begin
        if (!exe_use_rs1_id) begin
            forward_rd1_id = 3'b000;  // Instruction doesn't use rs1 (LUI, AUIPC)
        end else if (reg_write_exe & (rs1_id == rd_exe) & (rd_exe != 0)) begin
            if (~mem_to_reg_exe)
                forward_rd1_id = 3'b001;  // Forward from EXE stage (non-load: ALU result ready)
            else
                forward_rd1_id = 3'b100;  // Load in EXE: force ROB path (data not available, only address)
        end else if (reg_write_mem & (rs1_id == rd_mem) & (rd_mem != 0)) begin
            if (~mem_to_reg_pipl_mem)
                forward_rd1_id = 3'b010;  // Forward from MEM stage (non-load: result ready)
            else
                forward_rd1_id = 3'b100;  // Load in MEM: force ROB path (data still in LSU queue)
        end else if (reg_write_wb & ~mem_to_reg_wb & ~is_atomic_wb & (rs1_id == rd_wb) & (rd_wb != 0) & (rs1_rob_id == rob_id_wb)) begin
            // Guard: only forward from WB if this is actually the latest writer.
            // When mul/div bypasses the pipeline, the WB stage may hold an OLDER
            // instruction for the same rd. The RST rob_id tells us who the latest
            // writer is; we only forward from WB if it matches.
            forward_rd1_id = 3'b011;  // WB IS the latest writer, forward safely
        end else if (!rst_rs1_valid & (rs1_id != 0)) begin
            forward_rd1_id = 3'b100;  // Forward from ROB (data not yet in register file)
        end else begin
            forward_rd1_id = 3'b000;  // Use register file (no forwarding needed)
        end
    end

    // Forwarding for rs2 at ID stage
    always_comb begin
        if (!exe_use_rs2_id) begin
            forward_rd2_id = 3'b000;  // Instruction doesn't use rs2
        end else if (reg_write_exe & (rs2_id == rd_exe) & (rd_exe != 0)) begin
            if (~mem_to_reg_exe)
                forward_rd2_id = 3'b001;  // Forward from EXE stage (non-load: ALU result ready)
            else
                forward_rd2_id = 3'b100;  // Load in EXE: force ROB path (data not available, only address)
        end else if (reg_write_mem & (rs2_id == rd_mem) & (rd_mem != 0)) begin
            if (~mem_to_reg_pipl_mem)
                forward_rd2_id = 3'b010;  // Forward from MEM stage (non-load: result ready)
            else
                forward_rd2_id = 3'b100;  // Load in MEM: force ROB path (data still in LSU queue)
        end else if (reg_write_wb & ~mem_to_reg_wb & ~is_atomic_wb & (rs2_id == rd_wb) & (rd_wb != 0) & (rs2_rob_id == rob_id_wb)) begin
            // Guard: same as rs1 - only forward from WB if it's the latest writer
            forward_rd2_id = 3'b011;  // WB IS the latest writer, forward safely
        end else if (!rst_rs2_valid & (rs2_id != 0)) begin
            forward_rd2_id = 3'b100;  // Forward from ROB (data not yet in register file)
        end else begin
            forward_rd2_id = 3'b000;  // Use register file (no forwarding needed)
        end
    end
`endif
//  Forwarding to exe stage
`ifdef NO_FWD_EXE
    // NO_FWD_EXE: escalation of NO_FWD -- also remove the EXE/MEM-stage bypasses that
    // catch producers completing AFTER the consumer left ID. RISKIER than NO_FWD alone
    // (correctness then relies entirely on rob_read_stall having held the ID capture),
    // so it is a SEPARATE flag: run NO_FWD first, escalate only if needed.
    assign forward_rd1_exe = 2'b00;
    assign forward_rd2_exe = 2'b00;
    assign forward_rd2_mem = 1'b0;
`else
`ifdef EXEFWD_VALID_FIX
    assign forward_rd1_exe[0] = reg_write_mem & inst_valid_mem & (rs1_exe == rd_mem) & (rd_mem!=0);
    assign forward_rd1_exe[1] = reg_write_wb  & inst_valid_wb  & (rs1_exe == rd_wb ) & (rd_wb!=0 ) & ~forward_rd1_exe[0];
    assign forward_rd2_exe[0] = reg_write_mem & inst_valid_mem & (rs2_exe == rd_mem) & (rd_mem!=0);
    assign forward_rd2_exe[1] = reg_write_wb  & inst_valid_wb  & (rs2_exe == rd_wb ) & (rd_wb!=0 ) & ~forward_rd2_exe[0];
`else
    assign forward_rd1_exe[0] = reg_write_mem & (rs1_exe == rd_mem) & (rd_mem!=0);
    assign forward_rd1_exe[1] = reg_write_wb  & (rs1_exe == rd_wb ) & (rd_wb!=0 ) & ~forward_rd1_exe[0];
    assign forward_rd2_exe[0] = reg_write_mem & (rs2_exe == rd_mem) & (rd_mem!=0);
    assign forward_rd2_exe[1] = reg_write_wb  & (rs2_exe == rd_wb ) & (rd_wb!=0 ) & ~forward_rd2_exe[0];
`endif
//  Forwarding to mem stage
`ifdef EXEFWD_VALID_FIX
    assign forward_rd2_mem    = reg_write_wb  & inst_valid_wb  & (rs2_mem == rd_wb ) & (rd_wb!=0 );
`else
    assign forward_rd2_mem    = reg_write_wb  & (rs2_mem == rd_wb ) & (rd_wb!=0 );
`endif
`endif


endmodule