module hazard_controller (
    input wire pc_sel_mem,
    input wire bp_redirect_mem,
    input wire exe_use_rs1_id, //
    input wire exe_use_rs2_id, // why are they used here?
    input wire [4:0] rs1_id,
    input wire [4:0] rs2_id,
    input wire [4:0] rs1_exe,
    input wire [4:0] rs2_exe,
    input wire mem_read_exe,
    input wire [4:0] rd_exe,
    input wire [4:0] rd_mem,
    input wire is_atomic_mem,
    input wire atomic_unit_stall,
    input wire is_mul_exe,
    input wire mul_busy,
    input wire is_montgomery_exe,

    input wire [4:0] mul_rd_wb,
    input wire mul_ready,
    input wire is_div_exe,
    input wire div_busy,
    input wire div_ready,
    input wire [4:0] div_rd,
    input wire reg_write_mem,

    output wire branch_hazard,
    output wire atomic_unit_hazard,
    output wire mul_hazard,
    
    output wire div_hazard,
    output wire flush_div,
    output wire div_conflict,

    input wire [4:0] mul_rd_stage2, mul_rd_stage3, mul_rd_stage4, mul_rd,
    output wire load_hazard
);

    // with branch prediction only a MISPREDICT flushes; a correctly predicted taken branch does not
    assign branch_hazard        = bp_redirect_mem;
    assign load_hazard          =   (mem_read_exe  &  (rd_exe !=0)) 
                                &   (((rd_exe == rs1_id) & exe_use_rs1_id) | ((rd_exe == rs2_id) & exe_use_rs2_id));
    
    assign atomic_unit_hazard   =   (is_atomic_mem  &  ~atomic_unit_stall & (rd_mem !=0)) 
                                &   ((rd_mem == rs2_exe) | (rd_mem == rs1_exe));
    
`ifdef EXE_ID_FWD
    // EXE_ID_FWD: the EXE term only stalls for a MULTIPLY in EXE (its result is not ready).
    // Unqualified, it stalls every instruction in ID that reads the EXE instruction's rd,
    // which makes the EXE->ID ALU forward (forward_rd*_id = 3'b001) unreachable: the
    // dependent waits a cycle and takes the value from MEM instead.
    assign mul_hazard           =   ((rd_exe !=0) & is_mul_exe
                                &   ((rd_exe == rs2_id) | (rd_exe == rs1_id)))
`else
    assign mul_hazard           =   ((rd_exe !=0)
                                &   ((rd_exe == rs2_id) | (rd_exe == rs1_id)))
`endif
                                |   ((mul_rd_stage2 !=0) 
                                &   ((mul_rd_stage2 == rs2_id) | (mul_rd_stage2 == rs1_id)))
                                |   ((mul_rd_stage3 !=0) 
                                &   ((mul_rd_stage3 == rs2_id) | (mul_rd_stage3 == rs1_id))) 
                                |   ((mul_rd_stage4 !=0) 
                                &   ((mul_rd_stage4 == rs2_id) | (mul_rd_stage4 == rs1_id)))
                                |   ((mul_rd !=0) 
                                &   ((mul_rd == rs2_id) | (mul_rd == rs1_id)))
                                |   ((mul_rd_wb !=0) 
                                &   ((mul_rd_wb == rs2_id) | (mul_rd_wb == rs1_id)))
                                |   (is_mul_exe & mul_busy); 

    assign div_hazard           = ((is_div_exe & (rd_exe !=0))  
                                &   (((rd_exe == rs1_id) & exe_use_rs1_id) | ((rd_exe == rs2_id))))
                                | (((div_busy | div_ready) & (div_rd !=0))  
                                &   (((div_rd == rs1_id) & exe_use_rs1_id) | ((div_rd == rs2_id))));

    assign div_conflict         = is_div_exe & div_busy;
    assign flush_div            = div_busy & (rd_mem == div_rd) & reg_write_mem;       

endmodule : hazard_controller