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
    // Enqueue interface (from MEM stage)
    // -----------------------------
    input  logic                 ld_valid_i,   // this cycle we have a load to enqueue
    output logic                 ld_ready_o,   // load_unit can accept it (not full)

    input  logic [ROB_BITS-1:0]  ld_rob_id_i,  // ROB id for this load
    input  logic [XLEN-1:0]      ld_addr_i,    // effective address
    input  logic [2:0]           ld_funct3_i,  // size / sign info (funct3)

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
        logic [XLEN-1:0]     addr;
        logic [2:0]          funct3;
    } ld_entry_t;

    // -----------------------------
    // Storage & pointers
    // -----------------------------
    ld_entry_t                 ld_q [DEPTH];

    logic [$clog2(DEPTH)-1:0] head_ptr;
    logic [$clog2(DEPTH)-1:0] tail_ptr;
    logic [$clog2(DEPTH):0]   count;  // can count up to DEPTH

    // -----------------------------
    // Status
    // -----------------------------
    assign empty_o        = (count == 0);
    assign full_o         = (count == DEPTH);
    assign ld_ready_o     = !full_o;
    assign ld_has_entry_o = !empty_o;

    // Head entry (combinational read)
    assign ld_rob_id_o    = ld_q[head_ptr].rob_id;
    assign ld_addr_o      = ld_q[head_ptr].addr;
    assign ld_funct3_o    = ld_q[head_ptr].funct3;
    // -----------------------------
    // Enqueue + Dequeue conditions
    // -----------------------------
    // Enqueue when producer has a valid load and we are ready.
    logic do_enq;
    assign do_enq = ld_valid_i && ld_ready_o;

    // Dequeue when:
    //  - controller selected us (ld_unqueue_i)
    //  - we are not empty
    logic do_deq;
    assign do_deq = ld_unqueue_i && !empty_o;

    // -----------------------------
    // Pointers & count update
    // -----------------------------
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            head_ptr <= '0;
            tail_ptr <= '0;
            count    <= '0;
        end else begin
            unique case ({do_enq, do_deq})
                2'b10: begin
                    // Enqueue only
                    ld_q[tail_ptr] <= '{
                        rob_id : ld_rob_id_i,
                        addr   : ld_addr_i,
                        funct3 : ld_funct3_i
                    };
                    tail_ptr <= tail_ptr + 1'b1;
                    count    <= count + 1'b1;
                end

                2'b01: begin
                    // Dequeue only
                    head_ptr <= head_ptr + 1'b1;
                    count    <= count - 1'b1;
                end

                2'b11: begin
                    // Enqueue and dequeue in same cycle
                    // (queue depth unchanged)
                    ld_q[tail_ptr] <= '{
                        rob_id : ld_rob_id_i,
                        addr   : ld_addr_i,
                        funct3 : ld_funct3_i
                    };
                    tail_ptr <= tail_ptr + 1'b1;
                    head_ptr <= head_ptr + 1'b1;
                    // count unchanged
                end

                default: begin
                    // 2'b00 -> no change
                end
            endcase
        end
    end

endmodule
