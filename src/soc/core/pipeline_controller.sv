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


    wire load_hazard_ = load_hazard | load_hazard_id;
    assign if_id_reg_clr   = dbg_ret       | core_halted | branch_hazard | sfencevmaM | fenceiM |                                                                  trap | trap_ret;
`ifdef DPRECHECK_FIX
    // DPRECHECK_FIX part 2 (2026-09-06): when EXE advances to MEM while ID is stalled by the
    // LSU load-queue hazard (`load_hazard`, a queued un-completed load's rd vs ID's rs1/rs2),
    // EXE must be bubbled exactly as for `load_hazard_id` — otherwise the EXE instruction is
    // DUPLICATED (exe==mem, both valid). The base never reaches that state (measured: 0
    // would-dup cycles); the MEM-stage pre-check's one-cycle hold release does, and the
    // duplicate load then re-enters the pre-check forever (silicon fix6 attempts 3+4: kernel
    // frozen in fdt_next_tag's epilogue; sim: silicon_tests/hiva -DCALLS, 0 calls).
    assign id_exe_reg_clr  =                 core_halted | branch_hazard | sfencevmaM | fenceiM | (exe_mem_reg_en & (div_hazard | mul_hazard | load_hazard_id | load_hazard | rob_stall_id))   | trap | trap_ret;
`else
    assign id_exe_reg_clr  =                 core_halted | branch_hazard | sfencevmaM | fenceiM | (exe_mem_reg_en & (div_hazard | mul_hazard | load_hazard_id | rob_stall_id))   | trap | trap_ret;
`endif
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