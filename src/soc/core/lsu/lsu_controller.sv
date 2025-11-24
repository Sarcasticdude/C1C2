module lsu_controller (
    
    // from load unit
    input logic ld_has_entry_i, 
    input logic ld_ready_i, 
    
    // from store unit
    input logic st_has_entry_i,
    input logic st_ready_i,

    // from mem stage 
    input logic mem_read_i,
    input logic mem_write_i,

    // from the memory system 
    input logic mem_ack_i,
    input logic mem_err_i,
    
    // control signals to load/store units & pipeline controller 
    output logic ld_unqueue_o,
    output logic st_unqueue_o,
    output logic lsu_stall_o,

    // control signal to the mux 
    output logic sel_ld_trans_o, 
    output logic sel_st_trans_o,

    input logic st_fwd_hit
);

    // Simple priority: loads over stores
    always_comb begin
        // if (ld_has_entry_i) begin
        ld_unqueue_o = 1'b0;
        st_unqueue_o = 1'b0;
        if (ld_has_entry_i & ~st_fwd_hit) begin
            sel_ld_trans_o = 1'b1;
            sel_st_trans_o = 1'b0;
            if(mem_ack_i | st_fwd_hit) begin
                ld_unqueue_o = 1'b1;
                st_unqueue_o = 1'b0;
            end
        end else if (st_has_entry_i & ~st_fwd_hit) begin
            sel_ld_trans_o = 1'b0;
            sel_st_trans_o = 1'b1;
            if(mem_ack_i) begin
                ld_unqueue_o = 1'b0;
                st_unqueue_o = 1'b1;
            end
        end else begin
            sel_ld_trans_o = 1'b0;
            sel_st_trans_o = 1'b0;
            ld_unqueue_o   = 1'b0;
            st_unqueue_o   = 1'b0;
        end
    end

    // Stall LSU if there is a valid memory operation but neither load nor store unit is ready
    assign lsu_stall_o = (mem_read_i  && !ld_ready_i) ||
                         (mem_write_i && !st_ready_i);

endmodule 