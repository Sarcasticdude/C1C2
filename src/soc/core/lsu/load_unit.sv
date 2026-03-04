// ----------------------------------------------
// Load Unit with Simple Queue
// ----------------------------------------------
// - Enqueue side: from MEM stage (load instruction)
// - Dequeue side: to LSU controller / memory request
// ----------------------------------------------
module load_unit #(
    parameter int XLEN      = 32,
    parameter int ROB_BITS  = 6,
    parameter int DEPTH     = 8                // entries in load queue
) (
    input  logic                 clk,
    input  logic                 rst_n,

    // -----------------------------
    // Flush interface (from ROB/pipeline flush)
    // -----------------------------
        input  logic                 flush_i,      // flush all load queue entries

    // -----------------------------
    // Enqueue interface (from MEM stage)
    // -----------------------------
        input  logic                 ld_valid_i,   // this cycle we have a load to enqueue
        output logic                 ld_ready_o,   // load_unit can accept it (not full)
    
        input  logic [ROB_BITS-1:0]  ld_rob_id_i,  // ROB id for this load
        input  logic [XLEN-1:0]      ld_addr_i,    // effective address
        input  logic [2:0]           ld_funct3_i,  // size / sign info (funct3)
        input  logic [4:0]           ld_rd_i,      // destination register  
        input  logic [7:0]           st_fwd_bsel_i,    // byte select for this load
        input  logic [XLEN-1:0]      st_fwd_data_i,   // store data for load-store forwarding
        
        // AMO support
        // input  logic                 is_amo_i,
        // input  logic [4:0]           amo_op_i,
        // input  logic [XLEN-1:0]      rs2_data_i,
    
        // -----------------------------
        // Dequeue / issue interface (to LSU controller)
        // -----------------------------
        // "I have something": queue not empty
        output logic                 ld_has_entry_o,
        
    
        // Controller asks us to unqueue one entry
        input  logic                 ld_unqueue_i,
    
        // Current head entry (combinational view)
        output logic [ROB_BITS-1:0]  ld_rob_id_o,
        output logic [XLEN-1:0]      ld_addr_o,
        output logic [2:0]           ld_funct3_o,
        output logic [7:0]           ld_bsel_o,
        output logic [XLEN-1:0]      fwd_data_o,
    
        // // AMO head output
        // output logic                 is_amo_o,
        // output logic [4:0]           amo_op_o,
        // output logic [XLEN-1:0]      amo_data_o,
        // output logic                 any_amo_active_o,
    
        // Hazard detection forwarding interface
        input logic  [4:0]           ld_rs1_i,
        input logic  [4:0]           ld_rs2_i,
        output logic                 load_hazard_o,
        // -----------------------------
        // Status flags
        // -----------------------------
        output logic                 empty_o,      // queue is empty
        output logic                 full_o        // queue is full (busy)
    );
    
        // -----------------------------
        // Queue entry type
        // -----------------------------
        typedef struct packed {
            logic [ROB_BITS-1:0] rob_id;
            logic [4:0]          rd;
            logic [XLEN-1:0]     addr;
            logic [2:0]          funct3;
            logic [7:0]          bsel; // indicate which of the bytes are already forwarded if any
            logic [XLEN-1:0]     data; // data pre forwarded from store unit
            logic                valid;
            // logic                is_amo;
            // logic [4:0]          amo_op;
            // logic [XLEN-1:0]     amo_data; // rs2 data for AMOs
        } ld_entry_t;
    
        // -----------------------------
        // Storage & pointers
        // -----------------------------
        ld_entry_t                ld_q [DEPTH];
    
        logic [$clog2(DEPTH)-1:0] head_ptr;
        logic [$clog2(DEPTH)-1:0] tail_ptr;
        logic [$clog2(DEPTH):0]   count;  // can count up to DEPTH
        
    
        logic [4:0]          ld_rd_o;
    
        // -----------------------------
        // Status
        // -----------------------------
        assign empty_o        = (count == 0);
        assign full_o         = (count == DEPTH);
        assign ld_ready_o     = !full_o;
        assign ld_has_entry_o = !empty_o;
    
        // TODO: need to check why vivado behave stupidly with assign and work with always_comb
        // assign ld_rob_id_o    = ld_q[head_ptr].rob_id;
        // assign ld_addr_o      = ld_q[head_ptr].addr;
        // assign ld_funct3_o    = ld_q[head_ptr].funct3;
        always_comb begin
            ld_rob_id_o  = ld_q[head_ptr].rob_id;
            ld_addr_o    = ld_q[head_ptr].addr;
            ld_funct3_o  = ld_q[head_ptr].funct3;
            ld_bsel_o    = ld_q[head_ptr].bsel;
            fwd_data_o   = ld_q[head_ptr].data;
            ld_rd_o      = ld_q[head_ptr].rd;
            // is_amo_o     = ld_q[head_ptr].is_amo;
            // amo_op_o     = ld_q[head_ptr].amo_op;
            // amo_data_o   = ld_q[head_ptr].amo_data;
        end
    
        // // Check if any valid entry in the queue is an AMO
        // always_comb begin
        //     any_amo_active_o = 1'b0;
        //     for (int k = 0; k < DEPTH; k++) begin
        //         if (ld_q[k].valid && ld_q[k].is_amo) begin
        //             any_amo_active_o = 1'b1;
        //         end
        //     end
        // end
    
            // -----------------------------
            // Enqueue + Dequeue conditions
            // -----------------------------
            // Enqueue when producer has a valid load and we are ready.
            logic do_enq;
            // Track last enqueued ROB ID to prevent duplicate enqueues
            logic [ROB_BITS-1:0] last_enq_rob_id;
            logic                last_enq_valid;
            logic                is_duplicate;
        
            assign is_duplicate = last_enq_valid && (ld_rob_id_i == last_enq_rob_id);
            assign do_enq = ld_valid_i && ld_ready_o && !is_duplicate;    
        // Dequeue when:
        //  - controller selected us (ld_unqueue_i)
        //  - we are not empty
        logic do_deq;
        assign do_deq = ld_unqueue_i && !empty_o;
    
        integer i;
    
        // -----------------------------
        // Pointers & count update
        // -----------------------------
        always_ff @(posedge clk or negedge rst_n) begin
            if (!rst_n) begin
                head_ptr <= '0;
                tail_ptr <= '0;
                count    <= '0;
                last_enq_rob_id <= '0;
                last_enq_valid  <= 1'b0;
                for (i = 0; i < DEPTH; i++) begin
                    ld_q[i] <= '0;
                end
            end else if (flush_i) begin
                // On pipeline flush (branch mispredict/exception), only clear duplicate tracking.
                // Do NOT clear the load queue itself — all loads in the queue are from
                // pre-branch instructions (in-order issue guarantees post-branch loads
                // haven't reached MEM yet). They should complete to update their ROB entries.
                last_enq_rob_id <= '0;
                last_enq_valid  <= 1'b0;
            end else begin
                if (do_enq) begin
                    last_enq_rob_id <= ld_rob_id_i;
                    last_enq_valid  <= 1'b1;
                end else if (ld_valid_i && (ld_rob_id_i != last_enq_rob_id)) begin
                     last_enq_valid <= 1'b0;
                end
                
                unique case ({do_enq, do_deq})
                    2'b10: begin
                        // Enqueue only
                        ld_q[tail_ptr] <= '{
                            rob_id : ld_rob_id_i,
                            rd     : ld_rd_i,
                            addr   : ld_addr_i,
                            funct3 : ld_funct3_i,
                            bsel   : st_fwd_bsel_i,
                            data   : st_fwd_data_i,
                            valid  : 1'b1
                            // ,is_amo : is_amo_i,
                            // amo_op : amo_op_i,
                            // amo_data : rs2_data_i
    
                        };
                        tail_ptr <= tail_ptr + 1'b1;
                        count    <= count + 1'b1;
                    end
    
                    2'b01: begin
                        // Dequeue only
                        head_ptr <= head_ptr + 1'b1;
                        count    <= count - 1'b1;
                        ld_q[head_ptr].valid <= 1'b0;
                    end
    
                    2'b11: begin
                        // Enqueue and dequeue in same cycle
                        // (queue depth unchanged)
                        ld_q[tail_ptr] <= '{
                            rob_id : ld_rob_id_i,
                            rd     : ld_rd_i,
                            addr   : ld_addr_i,
                            funct3 : ld_funct3_i,
                            bsel   : st_fwd_bsel_i,
                            data   : st_fwd_data_i,
                            valid  : 1'b1
                            // ,is_amo : is_amo_i,
                            // amo_op : amo_op_i,
                            // amo_data : rs2_data_i
                        };
                        tail_ptr <= tail_ptr + 1'b1;
                        head_ptr <= head_ptr + 1'b1;
                        ld_q[head_ptr].valid <= 1'b0;
                        // count unchanged
    
                    end
    
                    default: begin
                        // 2'b00 -> no change
                    end
                endcase
            end
        end


    // logic to detect load-use hazard

    // check for rs1 or rs2 match for all entries in the load queue from the head all the way till tail -1 pointer
    logic rs1_exe_zero;
    logic rs2_exe_zero;

    assign rs1_exe_zero = (ld_rs1_i == 5'd0);
    assign rs2_exe_zero = (ld_rs2_i == 5'd0);

    // genvar j;
    // generate 
    //     assign load_hazard_o = 1'b0;  
    //     for (j = 0; j < DEPTH; j=j+1) begin : GEN_LD_HAZARD_CHECK
    //         assign load_hazard_o = load_hazard_o || ((ld_q[j].rd == ld_rs1_i && !rs1_exe_zero & ld_q[j].valid) || (ld_q[j].rd == ld_rs2_i && !rs2_exe_zero & ld_q[j].valid));              
    //     end
    // endgenerate

    assign load_hazard_o = ld_q[0].rd == ld_rs1_i && !rs1_exe_zero & ld_q[0].valid ||
                           ld_q[0].rd == ld_rs2_i && !rs2_exe_zero & ld_q[0].valid ||
                           ld_q[1].rd == ld_rs1_i && !rs1_exe_zero & ld_q[1].valid ||
                           ld_q[1].rd == ld_rs2_i && !rs2_exe_zero & ld_q[1].valid ||
                           ld_q[2].rd == ld_rs1_i && !rs1_exe_zero & ld_q[2].valid ||
                           ld_q[2].rd == ld_rs2_i && !rs2_exe_zero & ld_q[2].valid ||
                           ld_q[3].rd == ld_rs1_i && !rs1_exe_zero & ld_q[3].valid ||
                           ld_q[3].rd == ld_rs2_i && !rs2_exe_zero & ld_q[3].valid ||
                           ld_q[4].rd == ld_rs1_i && !rs1_exe_zero & ld_q[4].valid ||
                           ld_q[4].rd == ld_rs2_i && !rs2_exe_zero & ld_q[4].valid ||
                           ld_q[5].rd == ld_rs1_i && !rs1_exe_zero & ld_q[5].valid ||
                           ld_q[5].rd == ld_rs2_i && !rs2_exe_zero & ld_q[5].valid ||
                           ld_q[6].rd == ld_rs1_i && !rs1_exe_zero & ld_q[6].valid ||
                           ld_q[6].rd == ld_rs2_i && !rs2_exe_zero & ld_q[6].valid ||
                           ld_q[7].rd == ld_rs1_i && !rs1_exe_zero & ld_q[7].valid ||
                           ld_q[7].rd == ld_rs2_i && !rs2_exe_zero & ld_q[7].valid || 
                           ld_rd_i == ld_rs1_i && !rs1_exe_zero & do_enq ||
                           ld_rd_i == ld_rs2_i && !rs2_exe_zero & do_enq ;


                        
    // dumping for debugging 
    genvar n;
    generate 
        for(n = 0; n < DEPTH; n = n + 1) begin : GEN_DUMP_LOAD
           logic [ROB_BITS-1:0] ld_q_rob_id;
           logic [XLEN-1:0]     ld_q_addr;
           logic [2:0]          ld_q_funct3;
           logic [7:0]          ld_q_bsel;
           logic [XLEN-1:0]     ld_q_data;
           logic                ld_q_valid;
        //    logic                ld_q_is_amo;
        //    logic [4:0]          ld_q_amo_op;
        //    logic [XLEN-1:0]     ld_q_amo_data;
           
           assign ld_q_rob_id  = ld_q[n].rob_id;
           assign ld_q_addr    = ld_q[n].addr;
           assign ld_q_funct3  = ld_q[n].funct3;
           assign ld_q_bsel    = ld_q[n].bsel;
           assign ld_q_data    = ld_q[n].data;
           assign ld_q_valid   = ld_q[n].valid;
        //    assign ld_q_is_amo  = ld_q[n].is_amo;
        //    assign ld_q_amo_op  = ld_q[n].amo_op;
        //    assign ld_q_amo_data= ld_q[n].amo_data;
        end
    endgenerate
endmodule
