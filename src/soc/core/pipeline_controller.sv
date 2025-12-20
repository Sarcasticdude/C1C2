module pipeline_controller (
    input logic load_hazard,
    input logic load_hazard_id,
    input logic branch_hazard,
    input logic stall_pipl,
    input logic lsu_stall,
    input logic atomic_unit_stall,
    input logic atomic_unit_hazard,
    input logic mul_hazard,

    input logic div_hazard,
    input logic div_ready,
    input logic mul_ready, 
    input logic inst_valid_mem,
    input logic inst_valid_wb,
    input logic div_busy,
    input logic is_div_exe,
    input logic div_conflict,

    input logic trap,
    input logic trap_ret,
    input logic core_halted,
    input logic core_running,
    input logic dbg_ret,
    input logic rob_stall_id,
    input logic [1:0] forward_rd1_exe,
    input logic [1:0] forward_rd2_exe,

    output logic if_id_reg_clr, 
    output logic id_exe_reg_clr,
    output logic exe_mem_reg_clr,
    output logic mem_wb_reg_clr,

    output logic if_id_reg_en, 
    output logic id_exe_reg_en,
    output logic exe_mem_reg_en,
    output logic mem_wb_reg_en,
    output logic pc_reg_en
);


    assign load_hazard_ = load_hazard | load_hazard_id;
    assign if_id_reg_clr   = dbg_ret       | core_halted | branch_hazard |                                                                  trap | trap_ret;
    assign id_exe_reg_clr  = rob_stall_id  | core_halted | branch_hazard | (exe_mem_reg_en & (div_hazard | mul_hazard | load_hazard_))    | trap | trap_ret;
    assign exe_mem_reg_clr = div_conflict  | core_halted | branch_hazard |                                                                | trap | trap_ret;
    assign mem_wb_reg_clr  =                 core_halted |                                                                                | trap; 

    assign if_id_reg_en   =  core_running & ~( rob_stall_id | div_conflict | div_hazard   | (div_ready & inst_valid_wb) | (mul_ready & inst_valid_mem) | load_hazard_ | mul_hazard  | lsu_stall  | atomic_unit_stall); // TODO. (core_halted) no need to disable enable when clearing
    assign id_exe_reg_en  =  core_running & ~( rob_stall_id | div_conflict                | (div_ready & inst_valid_wb) | (mul_ready & inst_valid_mem) |                mul_hazard  | lsu_stall  | atomic_unit_stall);
    assign exe_mem_reg_en =  core_running & ~(                div_conflict                | (div_ready & inst_valid_wb) | (mul_ready & inst_valid_mem) |                            | lsu_stall  | atomic_unit_stall);
    assign mem_wb_reg_en  =  core_running & ~( (~exe_mem_reg_en & (                         (div_ready & inst_valid_wb)))   |                            | lsu_stall  | atomic_unit_stall);
    // assign mem_wb_reg_en  =  core_running & ~( (~exe_mem_reg_en & (forward_rd1_exe[1]     | (div_ready & inst_valid_wb) |       forward_rd2_exe[1]))   |                            | lsu_stall  | atomic_unit_stall);
    assign pc_reg_en      =  core_running & ~( rob_stall_id | div_conflict | div_hazard   | (div_ready & inst_valid_wb) | (mul_ready & inst_valid_mem) | (load_hazard_ | mul_hazard)| lsu_stall  | atomic_unit_stall);

endmodule 