// TB-only: attach q8_uc_mon to the core's data_path (+define+Q8_MON).
`ifdef Q8_MON
bind data_path q8_uc_mon #(.RB($clog2(ROB_DEPTH))) u_q8_uc_mon (
    .clk(clk), .reset_n(reset_n),
    .uc_state_q(uc_state_q), .uc_is_write_q(uc_is_write_q), .uc_addr_q(uc_addr_q),
    .uc_ack_q(uc_ack_q),
    .arvalid(uncached_axi_arvalid_o), .arready(uncached_axi_arready_i),
    .flush_rst(flush_rst), .trap(trap),
    .rob_id_mem(rob_id_mem), .rob_head(rob_head), .rob_head_commit(rob_head_commit),
    .uncached_rd_req(uncached_rd_req), .int_boundary_ok(int_boundary_ok), .take_int(is_interrupt_w),
    .lsu_mem_read(core_mem_read));
`endif
