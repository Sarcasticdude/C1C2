module lsu_controller (

    input logic clk, 
    input logic reset_n,
    
    // flush interface
    input logic flush_i,
    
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

    // registered signals for completion tracking
    output logic load_in_progress_o,
    output logic store_in_progress_o,

    // indicates a flushed load is still in-flight (stale ACK pending)
    output logic flushed_load_in_progress_o,

    input logic st_fwd_hit
);

    logic transaction_in_progress;
    logic store_in_progress;
    logic load_in_progress;
    logic flushed_load_in_progress;

    // Mux select logic
    always_comb begin
        sel_ld_trans_o = (ld_has_entry_i & ~st_fwd_hit) & !store_in_progress;
        sel_st_trans_o = (st_has_entry_i & ~st_fwd_hit) & !load_in_progress;
    end

    // FSM to track load/store transaction in progress
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            store_in_progress       <= 1'b0;
            load_in_progress        <= 1'b0;
            flushed_load_in_progress <= 1'b0;
        end else begin
            // Normal transaction start/complete
            if(~transaction_in_progress) begin 
                if(sel_ld_trans_o)
                    load_in_progress        <= 1'b1;
                else if (sel_st_trans_o)    
                    store_in_progress       <= 1'b1;
            end else if(mem_ack_i || mem_err_i) begin
                store_in_progress       <= 1'b0;
                load_in_progress        <= 1'b0;
                flushed_load_in_progress <= 1'b0;
            end

            // No longer mark in-flight loads as flushed.
            // In this in-order-issue pipeline, all loads in the queue/in-flight
            // are from pre-branch instructions and should complete normally.
        end
    end

    assign transaction_in_progress = load_in_progress | store_in_progress;

    // Expose registered progress signals for completion tracking
    assign load_in_progress_o  = load_in_progress;
    assign store_in_progress_o = store_in_progress;
    assign flushed_load_in_progress_o = flushed_load_in_progress;

    // Logic to unqueue load/store operations
    // Loads always complete normally (no flushed_load suppression needed)
    always_comb begin
        if(store_in_progress) begin
            ld_unqueue_o    = 1'b0;
            st_unqueue_o    = mem_ack_i | mem_err_i;
        end else if (load_in_progress) begin
            ld_unqueue_o    = mem_ack_i | mem_err_i;
            st_unqueue_o    = 1'b0;
        end else begin
            ld_unqueue_o    = 1'b0;
            st_unqueue_o    = 1'b0;
        end
    end

    // Stall LSU if there is a valid memory operation but neither load nor store unit is ready
    assign lsu_stall_o = (mem_read_i  && !ld_ready_i) ||
                         (mem_write_i && !st_ready_i);









endmodule 