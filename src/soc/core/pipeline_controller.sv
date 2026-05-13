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

    input logic icache_stall,
    input logic icache_stall_pc,
    input logic trap_ret_delay,   // 1-cycle delayed trap_ret: stalls IF during MRET/SRET privilege update
    input logic sfencevmaM,       // SFENCE.VMA in MEM stage: flush IF/ID/EXE and redirect PC
    input logic fenceiM,          // FENCE.I in MEM stage: flush IF/ID/EXE and redirect PC

    // MAX_FANOUT directive: previous synth saw fanout 355 on id_exe_reg_clr
    // (LUT id_exe_reg_clr → 355 pipeline-reg-clear inputs) contributing
    // ~1 ns route delay on the critical path. Vivado replicates the driver
    // LUT into ~7 copies, each driving ~50 fan-out, with shorter routing.
    (* MAX_FANOUT = 50 *) output logic if_id_reg_clr,
    (* MAX_FANOUT = 50 *) output logic id_exe_reg_clr,
    (* MAX_FANOUT = 50 *) output logic exe_mem_reg_clr,
    (* MAX_FANOUT = 50 *) output logic mem_wb_reg_clr,

    (* MAX_FANOUT = 50 *) output logic if_id_reg_en,
    (* MAX_FANOUT = 50 *) output logic id_exe_reg_en,
    (* MAX_FANOUT = 50 *) output logic exe_mem_reg_en,
    (* MAX_FANOUT = 50 *) output logic mem_wb_reg_en,
    (* MAX_FANOUT = 50 *) output logic pc_reg_en
);


    wire load_hazard_ = load_hazard | load_hazard_id;
    assign if_id_reg_clr   = dbg_ret       | core_halted | branch_hazard | sfencevmaM | fenceiM |                                                                  trap | trap_ret;
    assign id_exe_reg_clr  =                 core_halted | branch_hazard | sfencevmaM | fenceiM | (exe_mem_reg_en & (div_hazard | mul_hazard | load_hazard_id | rob_stall_id))   | trap | trap_ret;
    assign exe_mem_reg_clr = div_conflict  | core_halted | branch_hazard | sfencevmaM | fenceiM |                                                                  trap | trap_ret;
    assign mem_wb_reg_clr  =                 core_halted |                                                                                  trap;

    wire redirect_override = branch_hazard | trap | trap_ret | dbg_ret | sfencevmaM | fenceiM;

    assign if_id_reg_en   =  core_running & ~( rob_stall_id | div_conflict | div_hazard   | load_hazard_ | mul_hazard  | lsu_stall  | atomic_unit_stall | icache_stall | trap_ret_delay); // Stall IF during MRET/SRET privilege update cycle
    assign id_exe_reg_en  =  core_running & ~( rob_stall_id | div_conflict                | load_hazard_ | mul_hazard  | lsu_stall  | atomic_unit_stall | icache_stall);
    assign exe_mem_reg_en =  core_running & ~(                div_conflict                |                              lsu_stall  | atomic_unit_stall | (icache_stall & ~redirect_override));
    assign mem_wb_reg_en  =  core_running & ~(                                                                           lsu_stall  | atomic_unit_stall | (icache_stall & ~redirect_override));
    // assign mem_wb_reg_en  =  core_running & ~( (~exe_mem_reg_en & (forward_rd1_exe[1]     | (div_ready & inst_valid_wb) |       forward_rd2_exe[1]))   |                            | lsu_stall  | atomic_unit_stall);
    assign pc_reg_en      =  core_running & ~( rob_stall_id | div_conflict | div_hazard   | (load_hazard_ | mul_hazard)| lsu_stall  | atomic_unit_stall | icache_stall_pc);

endmodule 