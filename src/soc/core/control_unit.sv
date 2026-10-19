`ifndef ROB_ID_W
    `define ROB_ID_W 5
`endif
`default_nettype wire
module control_unit(
    input logic [6:0] opcode_id,
    input logic [6:0] fun7_exe,
    input logic [2:0] fun3_exe, fun3_mem,
    input logic zero_mem,
    input logic [1:0] alu_op_exe,
    input logic jump_mem, 
    input logic branch_mem,
    
    // outputs from the decode controller
    output logic reg_write_id, 
    output logic mem_write_id, 
    output logic mem_to_reg_id, 
    output logic branch_id, 
    output logic alu_src_id,
    output logic jump_id, 
    output logic lui_id,
    output logic auipc_id, 
    output logic jal_id,
    output logic r_type_id,
    output logic [1:0] alu_op_id,
    output logic sys_inst_id,
    output logic is_atomic_id,
    output logic illegal_inst_id,
    output logic is_montgomery_id,
    output logic is_word_id,
    // output logic is_fence, // TODO: logic to be added 

    // alu_controller output
    output [9:0] alu_ctrl_exe,

    // branch controller output 
    output wire pc_sel_mem,
`ifdef BP_PLUMB
    input  wire bp_redirect_mem,   // mispredict in MEM: the only branch flush with a predictor
`endif

    // forwarding unit stuff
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
    input wire [4:0] mul_rd_wb,
    input wire reg_write_exe,
    input wire reg_write_mem,
    input wire reg_write_wb,
    input wire mem_to_reg_pipl_mem, // Pipelined mem_to_reg from exe_mem register (blocks MEM forwarding for loads)
    input wire mem_to_reg_wb, // Added input
    input wire is_atomic_wb, // Added input
    input wire rst_rs1_valid,
    input wire rst_rs2_valid,

    // ROB ID signals for WB forwarding guard
    input wire [`ROB_ID_W-1:0] rob_id_wb,
    input wire [`ROB_ID_W-1:0] rs1_rob_id,
    input wire [`ROB_ID_W-1:0] rs2_rob_id,

    output wire [2:0] forward_rd1_id,
    output wire [2:0] forward_rd2_id,
    output wire [1:0] forward_rd1_exe,
    output wire [1:0] forward_rd2_exe,
    output wire forward_rd2_mem,


    // hazard handler data required from the data path
    input wire mem_to_reg_exe,

    // signals to control the flow of the pipeline
    output logic if_id_reg_clr, 
    output logic id_exe_reg_clr,
    output logic exe_mem_reg_clr,
    output logic mem_wb_reg_clr,

    output logic if_id_reg_en, 
    output logic id_exe_reg_en,
    output logic exe_mem_reg_en,
    output logic mem_wb_reg_en,
    output logic pc_reg_en,

    input logic stall_pipl,
    input logic trap,
    input logic trap_ret,
    input logic lsu_stall,
    input logic atomic_unit_stall,
    input logic is_atomic_mem,
    input logic is_mul_exe,
    input logic is_montgomery_exe,
    input logic div_busy,
    input logic mul_busy,
    input logic core_halted,
    input logic core_running,
    input logic dbg_ret,
    input logic rob_stall_id,
    input logic load_hazard, 
    
    output logic flush_div,
    input logic is_div_exe,
    input logic div_ready,
    input logic mul_ready, 
    input logic inst_valid_mem,
    input logic inst_valid_wb,
    input logic [4:0] div_rd,
    input logic [4:0] mul_rd_stage2, mul_rd_stage3, mul_rd_stage4, mul_rd,
    input logic icache_stall,
    input logic icache_stall_pc,
    input logic trap_ret_delay,  // 1-cycle delayed trap_ret: stalls IF during MRET/SRET privilege update
    input logic sfencevmaM,      // SFENCE.VMA in MEM stage
`ifdef BARE_PMP_EXE
    input logic csr_bar_mem,     // mstatus/PMP write in MEM: flush younger like sfence (data_path)
`endif
    input logic fenceiM,         // FENCE.I in MEM stage
    // PMU diagnostics (docs/PERF_COUNTERS.md event set 4):
    // {div_conflict, div_hazard, mul_rd_exe_only, mul_hazard, load_hazard (LSU), load_hazard_id}
    output logic [5:0] pmu_haz
);

    decode_control dec_ctrl_inst (
        .opcode(opcode_id),
        .reg_write(reg_write_id),
        .mem_write(mem_write_id),
        .mem_to_reg(mem_to_reg_id),
        .branch(branch_id),
        .alu_src(alu_src_id),
        .jump(jump_id),
        .alu_op(alu_op_id),
        .lui(lui_id),
        .auipc(auipc_id),
        .jal(jal_id),
        .r_type(r_type_id),
        .sys_inst(sys_inst_id),
        .is_atomic(is_atomic_id),
        .illegal_inst(illegal_inst_id),
        .is_montgomery(is_montgomery_id),
        .is_word(is_word_id),
        .misc_mem(misc_mem_id)
    );

    wire exe_use_rs1_id;
    wire exe_use_rs2_id;

    assign exe_use_rs1_id = ~(auipc_id | lui_id);
    assign exe_use_rs2_id = r_type_id | branch_id | is_atomic_id | is_montgomery_id | mem_write_id;

    alu_control alu_controller_inst (
        .fun3(fun3_exe),
        .fun7(fun7_exe),
        .rs2(rs2_exe),
        .alu_op(alu_op_exe),
        .alu_ctrl(alu_ctrl_exe)
    );

    branch_controller branch_controller_inst (
        .fun3(branch_t'(fun3_mem)),
        .branch(branch_mem),
        .jump(jump_mem),
        .zero(zero_mem),
        .pc_sel(pc_sel_mem)
    );

    // 
    forwarding_unit forwarding_unit_inst(
        .*
    );

    // detect if there is load hazard
    wire branch_hazard;
    wire atomic_unit_hazard;
    logic mul_hazard;
    logic mem_read_exe;
    logic div_hazard;
    logic div_conflict;
    assign mem_read_exe = mem_to_reg_exe;
    
    hazard_controller hazard_handler_inst (
        .*,
        .load_hazard(load_hazard_id)
    );

    pipeline_controller pipeline_controller_inst(
`ifdef BARE_PMP_EXE
        .sfencevmaM(sfencevmaM | csr_bar_mem),
`endif
        .*
    );

    // PMU: hazard terms. mul_rd_exe_only = mul_hazard asserted ONLY because of its first term,
    // which compares rd_exe with the ID sources without checking that the EXE instruction is a
    // multiply (hazard_controller.sv). Stalls counted here are the ones a MUL-qualified term
    // would not have caused (minus genuine load-use, which load_hazard_id covers separately).
    wire pmu_mul_t_exe   = (rd_exe != 0) & ((rd_exe == rs2_id) | (rd_exe == rs1_id));
    wire pmu_mul_t_other = ((mul_rd_stage2 != 0) & ((mul_rd_stage2 == rs2_id) | (mul_rd_stage2 == rs1_id)))
                         | ((mul_rd_stage3 != 0) & ((mul_rd_stage3 == rs2_id) | (mul_rd_stage3 == rs1_id)))
                         | ((mul_rd_stage4 != 0) & ((mul_rd_stage4 == rs2_id) | (mul_rd_stage4 == rs1_id)))
                         | ((mul_rd        != 0) & ((mul_rd        == rs2_id) | (mul_rd        == rs1_id)))
                         | ((mul_rd_wb     != 0) & ((mul_rd_wb     == rs2_id) | (mul_rd_wb     == rs1_id)))
                         | (is_mul_exe & mul_busy);
    wire pmu_mul_exe_only = pmu_mul_t_exe & ~is_mul_exe & ~pmu_mul_t_other & ~load_hazard_id;
    assign pmu_haz = {div_conflict, div_hazard, pmu_mul_exe_only, mul_hazard, load_hazard, load_hazard_id};

endmodule
