module lsu_controller (

    input logic clk, 
    input logic reset_n,
    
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

    // AMO interface
    input logic amo_calc_done_i, // AMO calculation done (from amo_unit)
    input logic amo_write_req_i, // Controller sees this as a request to start write phase
    // output logic amo_write_en_o, // Tell top-level to enable write phase signals
    
    // control signals to load/store units & pipeline controller 
    output logic ld_unqueue_o,
    output logic st_unqueue_o,
    output logic lsu_stall_o,

    // control signal to the mux 
    output logic sel_ld_trans_o, 
    output logic sel_st_trans_o,
    output logic sel_amo_trans_o,

    input logic st_fwd_hit
);

    logic transaction_in_progress;
    logic store_in_progress;
    logic load_in_progress;
    logic amo_read_in_progress;
    logic amo_write_in_progress;

    // FSM to track load/store/AMO transaction in progress
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            store_in_progress       <= 1'b0;
            load_in_progress        <= 1'b0;
            amo_read_in_progress    <= 1'b0;
            amo_write_in_progress   <= 1'b0;
        end else begin
            if(!transaction_in_progress) begin
                // Priority: AMO Write > Load > Store
                // AMO Read is handled as part of Load logic in top-level, but tracked here?
                // Actually, Load Unit handles the Read request.
                // We need to know if the current Load is an AMO Read.
                // But lsu.sv handles that by checking is_amo_head.
                // Here, we just see ld_has_entry. 
                
                // If amo_calc_done_i comes, it means we are ready to write.
                // But we need to arbitrate.
                
                if(amo_write_req_i) begin
                     amo_write_in_progress <= 1'b1;
                end else if(ld_has_entry_i && !st_fwd_hit && !mem_write_i) begin // Don't start load if there's a pending store from MEM stage (program order?) - actually handled by stall
                    // Normal load
                    load_in_progress <= 1'b1;
                end else if (st_has_entry_i && !mem_read_i) begin
                    store_in_progress <= 1'b1;
                end
            end else if(mem_ack_i || mem_err_i) begin
                store_in_progress       <= 1'b0;
                load_in_progress        <= 1'b0;
                amo_read_in_progress    <= 1'b0;
                amo_write_in_progress   <= 1'b0;
            end
        end
    end

    assign transaction_in_progress = load_in_progress | store_in_progress | amo_read_in_progress | amo_write_in_progress;

    // Mux select logic
    always_comb begin
        sel_amo_trans_o = amo_write_in_progress; 
        sel_ld_trans_o  = load_in_progress;
        sel_st_trans_o  = store_in_progress;
    end
    
    // assign amo_write_en_o = amo_write_in_progress; // Enable write signals in top level

    // Logic to unqueue load/store operations
    always_comb begin
        if (amo_write_in_progress) begin
            // AMO Write completion.
            // When ACK comes, we are done with the whole AMO.
            // We need to unqueue the Load Queue entry that started this.
            // Note: lsu.sv handles the unqueue logic combining this signal.
            ld_unqueue_o    = mem_ack_i | mem_err_i; 
            st_unqueue_o    = 1'b0;
        end else if(load_in_progress) begin
            ld_unqueue_o    = mem_ack_i | mem_err_i;
            st_unqueue_o    = 1'b0;
        end else if (store_in_progress) begin
            ld_unqueue_o    = 1'b0;
            st_unqueue_o    = mem_ack_i | mem_err_i;
        end else begin
            ld_unqueue_o    = 1'b0;
            st_unqueue_o    = 1'b0;
        end
    end

    // Stall LSU if there is a valid memory operation but neither load nor store unit is ready
    assign lsu_stall_o = (mem_read_i && !ld_ready_i) || (mem_write_i && !st_ready_i);

endmodule
