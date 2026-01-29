module lsu #(
    parameter ADDR_WIDTH = 64,
    parameter DATA_WIDTH = 64, 
    parameter ROB_BITS    = 6,
    parameter LOAD_QUEUE_DEPTH  = 32,
    parameter STORE_QUEUE_DEPTH = 32

) (
    input logic clk,
    input logic reset_n,
    
    // interface to MEM stage for loads/stores
    input logic [ADDR_WIDTH-1:0] mem_addr_mem_i,
    input logic [DATA_WIDTH-1:0] mem_wdata_mem_i,
    input logic [2:0]            mem_fun3_mem_i,
    input logic [4:0]            mem_rd_mem_i,
    input logic                  mem_read_i,
    input logic                  mem_write_i,
    input logic [ROB_BITS-1:0]   mem_rob_id_mem_i,

    // AMO support
    input logic                  is_amo_mem_i,
    input logic [4:0]            amo_op_mem_i,

    // interface to memory system
    output logic [ADDR_WIDTH-1:0] mem_addr_mem_o,
    output logic [DATA_WIDTH-1:0] mem_wdata_mem_o,
    output logic [2:0]            mem_fun3_mem_o,
    output logic                  mem_read_mem_o,
    output logic                  mem_write_mem_o,
    output logic [7:0]            mem_wsel_mem_o,
    input  logic                  mem_ack_mem_i,
    input  logic                  mem_err_mem_i,
    

    // hazard detection interface 
    input  logic [4:0]            rd_mem_i, 
    input  logic [4:0]            rs1_id_i,
    input  logic [4:0]            rs2_id_i,
    output logic                  load_hazard_o,


    input  logic [DATA_WIDTH-1:0]    mem_rdata_mem_i,

    // interface to ROB for completion 
    output logic                  lsu_rob_complete_o,
    output logic [ROB_BITS-1:0]   lsu_rob_id_o,
    output logic [DATA_WIDTH-1:0] lsu_rob_data_o,

    // exception to ROB (TODO: ignore for now)
    // output logic                  lsu_2_rob_exception_o,
    // output logic [5:0]            lsu_2_rob_exception_cause_o,

    // interface from ROB for commit
    input logic                  rob_commit_valid_i,
    input logic [ROB_BITS-1:0]   rob_commit_rob_id_i, // optional, for assertion only

    // inteface from ROB for flush 
    input logic                  rob_flush_i,
    input logic [ROB_BITS-1:0]   rob_flush_rob_id_i,
    // output to the pipeline controller to stall 
    output logic                 lsu_stall_o,
    output logic                 lsu_rob_stall_o
);

    logic ld_has_entry;
    logic ld_ready;
    logic ld_unqueue_ctrl, ld_unqueue_real;
    logic [ROB_BITS-1:0]  ld_rob_id_o;
    logic [ADDR_WIDTH-1:0] ld_addr_o;
    logic                  amo_str_is_word;
    logic [ADDR_WIDTH-1:0] amo_str_addr;
    logic [2:0]            ld_funct3_o;

    logic st_has_entry;
    logic st_ready, st_ready_gated;
    logic st_unqueue;
    logic [ROB_BITS-1:0]  st_rob_id_o;
    logic [ADDR_WIDTH-1:0] st_addr_o;
    logic [ADDR_WIDTH-1:0] st_data_o;
    logic [2:0]            st_funct3_o;

    logic sel_ld_o;
    logic sel_st_o;
    logic sel_amo_o;

    // Forwarding from store_unit
    wire                  st_fwd_hit;
    wire [DATA_WIDTH-1:0] st_fwd_data, st_fwd_data_o;
    logic [7:0] fwd_bsel, st_fwd_bsel_o;


    wire  [7:0]  ld_bsel;
    wire  [7:0]  st_bsel;
    logic [63:0] mem_wdata_aligned;
    logic [63:0] lsu_rob_data;

    // AMO signals
    logic is_amo_head;
    logic [4:0] amo_op_head;
    logic [DATA_WIDTH-1:0] amo_rs2_data_head;
    logic any_amo_active;
    logic amo_done;
    // logic amo_write_en;
    logic amo_str_write_req;
    logic [DATA_WIDTH-1:0] amo_wdata;
    logic [DATA_WIDTH-1:0] amo_result_data;
    logic amo_enable;



    load_bsel_decoder load_decoder_inst (
        .funct3(mem_fun3_mem_i),
        .addr(mem_addr_mem_i[2:0]),
        .bsel(ld_bsel)
    );


    store_aligner store_alignment_unit(
        .wdata(amo_str_write_req ? amo_wdata : mem_wdata_mem_i),
        .store_type(amo_str_write_req ? {1'b1, ~amo_str_is_word} : store_t'(mem_fun3_mem_i)),
        .addr(amo_str_write_req ? amo_str_addr[2:0] : mem_addr_mem_i[2:0]),
        .mem_write(amo_str_write_req | mem_write_i),
        .wsel(st_bsel),
        .aligned_data(mem_wdata_aligned)
    );

    // AMO Logic
    assign amo_enable = ld_unqueue_ctrl & is_amo_head;
    // Unqueue only if it's a normal load OR if it's an AMO completing its Write phase
    assign ld_unqueue_real = ld_unqueue_ctrl & (!is_amo_head | (is_amo_head & sel_amo_o));

    amo_unit #(
        .DATA_WIDTH(DATA_WIDTH)
    ) amo_unit_inst (
        .clk(clk),
        .rst_n(reset_n),
        .enable_i(amo_enable),
        .amo_op_i(amo_op_head),
        .amo_funct3_i(ld_funct3_o), // Use funct3 from load queue entry
        .rdata_i(mem_rdata_mem_i),
        .rs2_data_i(amo_rs2_data_head),
        .addr_i(ld_addr_o),
        .is_word_o(amo_str_is_word),
        .addr_o(amo_str_addr),
        .mem_write_req_o(amo_str_write_req),
        .wdata_o(amo_wdata),
        .result_o(amo_result_data),
        .done_o(amo_done)
    );


    // Instantiate load unit
    load_unit #(
        .XLEN(ADDR_WIDTH),
        .ROB_BITS(ROB_BITS),
        .DEPTH(LOAD_QUEUE_DEPTH)
    ) load_unit_inst (
        .clk(clk),
        .rst_n(reset_n),
        .ld_valid_i(mem_read_i | (is_amo_mem_i & ~(&amo_op_mem_i[1:0]))),
        .ld_ready_o(ld_ready),
        .ld_rob_id_i(mem_rob_id_mem_i),
        .ld_addr_i(mem_addr_mem_i),
        .ld_funct3_i(mem_fun3_mem_i),
        .st_fwd_bsel_i(fwd_bsel),
        .st_fwd_data_i(st_fwd_data),
        .ld_has_entry_o(ld_has_entry), 
        .ld_unqueue_i(ld_unqueue_real | st_fwd_hit), // unqueue on load ack (or amo done) or store forward hit
        .ld_rob_id_o(ld_rob_id_o),
        .ld_addr_o(ld_addr_o),
        .ld_funct3_o(ld_funct3_o),
        .ld_rd_i(rd_mem_i),
        .ld_rs1_i(rs1_id_i),
        .ld_rs2_i(rs2_id_i),
        .load_hazard_o(load_hazard_o),
        .empty_o(),
        .full_o(),
        .ld_bsel_o(st_fwd_bsel_o),
        .fwd_data_o(st_fwd_data_o),
        
        // AMO ports
        .is_amo_i(is_amo_mem_i),
        .amo_op_i(amo_op_mem_i),
        .rs2_data_i(mem_wdata_mem_i), // rs2 data is passed via wdata input
        .is_amo_o(is_amo_head),
        .amo_op_o(amo_op_head),
        .amo_data_o(amo_rs2_data_head),
        .any_amo_active_o(any_amo_active)
    );

    // Stall stores if any AMO is active in the load queue
    assign st_ready_gated = st_ready & !any_amo_active;


    // Instantiate store unit
    store_unit #(
        .XLEN(ADDR_WIDTH),
        .ROB_BITS(ROB_BITS),
        .DEPTH(STORE_QUEUE_DEPTH)
    ) store_unit_inst (
        .clk(clk),
        .rst_n(reset_n),

        .flush_i(rob_flush_i),
        .flush_rob_id_i(rob_flush_rob_id_i),
        
        .st_valid_i(mem_write_i | amo_str_write_req),
        .st_is_atomic_i(amo_str_write_req),
        .st_ready_o(st_ready),

        .st_rob_id_i(mem_rob_id_mem_i),
        .st_addr_i(amo_str_write_req ? amo_str_addr : mem_addr_mem_i),
        .st_data_i(mem_wdata_aligned),
        .st_bsel_i(st_bsel),
        .st_funct3_i(amo_str_write_req ? {2'b01, ~amo_str_is_word} : mem_fun3_mem_i), // Connected funct3 input

        .commit_valid_i(rob_commit_valid_i),
        .commit_rob_id_i(rob_commit_rob_id_i),
        
        .st_has_entry_o(st_has_entry),
        .st_rob_id_o(st_rob_id_o),
        .st_addr_o(st_addr_o),
        .st_data_o(st_data_o),
        .st_bsel_o(mem_wsel_mem_o),
        .st_funct3_o(st_funct3_o),    // Connected funct3 output
        .st_unqueue_i(st_unqueue),
        .empty_o(),
        .full_o(),

        // forwarding logic 
        .fwd_check_i    (mem_read_i),     // check for forwrding when a load enters the lsu
        .fwd_addr_i     (mem_addr_mem_i),
        .fwd_ld_bsel_i  (ld_bsel),
        .fwd_data_o     (st_fwd_data),
        .fwd_bsel_o     (fwd_bsel),
        .st_rob_stall_o (lsu_rob_stall_o)
    );


    // Instantiate LSU controller
    lsu_controller lsu_controller_inst (
        .clk(clk),
        .reset_n(reset_n),
        .ld_has_entry_i(ld_has_entry),
        .ld_ready_i(ld_ready),
        .st_has_entry_i(st_has_entry),
        .st_ready_i(st_ready_gated), // Use gated ready signal
        .mem_read_i(mem_read_i),
        .mem_write_i(mem_write_i),
        .mem_ack_i(mem_ack_mem_i),
        .mem_err_i(mem_err_mem_i),
        // .amo_calc_done_i(amo_done),
        .amo_write_req_i(amo_str_write_req), // Use amo_done to trigger write request in controller
        // .amo_write_en_o(amo_write_en),
        .ld_unqueue_o(ld_unqueue_ctrl), // Controller output, masked for real logic
        .st_unqueue_o(st_unqueue),
        .lsu_stall_o(lsu_stall_o),
        .sel_ld_trans_o(sel_ld_o),
        .sel_st_trans_o(sel_st_o),
        .sel_amo_trans_o(sel_amo_o),
        .st_fwd_hit(st_fwd_hit)
    );


    // Mux load/store/AMO signals to memory system
    always_comb begin
        if (sel_amo_o) begin
            mem_addr_mem_o   = ld_addr_o; // AMO uses Load Address
            mem_wdata_mem_o  = amo_wdata;
            mem_fun3_mem_o   = ld_funct3_o;
            mem_read_mem_o   = 1'b0;
            mem_write_mem_o  = 1'b1;
        end else if (sel_ld_o) begin
            mem_addr_mem_o   = ld_addr_o;
            mem_wdata_mem_o  = '0; // loads do not write data
            mem_fun3_mem_o   = ld_funct3_o;
            mem_read_mem_o   = 1'b1;
            mem_write_mem_o  = 1'b0;
        end else if (sel_st_o) begin
            mem_addr_mem_o   = st_addr_o;
            mem_wdata_mem_o  = st_data_o;
            mem_fun3_mem_o   = st_funct3_o;
            mem_read_mem_o   = 1'b0;
            mem_write_mem_o  = 1'b1;
        end else begin
            mem_addr_mem_o   = '0;
            mem_wdata_mem_o  = '0;
            mem_fun3_mem_o   = 3'b000;
            mem_read_mem_o   = 1'b0;
            mem_write_mem_o  = 1'b0;
        end
    end


    // fwd
    assign st_fwd_hit = (&st_fwd_bsel_o) & ld_has_entry;
    
    // ROB Complete: Load done (ACK & Read) OR Store Forward Hit OR AMO Done
    assign lsu_rob_complete_o      =  (mem_ack_mem_i & mem_read_mem_o & !is_amo_head) | st_fwd_hit | (sel_amo_o & mem_ack_mem_i);
    
    assign lsu_rob_id_o            = (sel_ld_o | st_fwd_hit | is_amo_head) ? ld_rob_id_o : st_rob_id_o;
    
    // ROB Data: 
    // If AMO, return original loaded data (or result? Standard says AMOs load original value to rd).
    // amo_result_data is the original value.
    assign lsu_rob_data[7:0]       =  is_amo_head      ? amo_result_data[7:0] :
                                      st_fwd_bsel_o[0] ? st_fwd_data_o[7:0]   : mem_rdata_mem_i[7:0]  ;
    assign lsu_rob_data[15:8]      =  is_amo_head      ? amo_result_data[15:8] :
                                      st_fwd_bsel_o[1] ? st_fwd_data_o[15:8]  : mem_rdata_mem_i[15:8] ;
    assign lsu_rob_data[23:16]     =  is_amo_head      ? amo_result_data[23:16] :
                                      st_fwd_bsel_o[2] ? st_fwd_data_o[23:16] : mem_rdata_mem_i[23:16];
    assign lsu_rob_data[31:24]     =  is_amo_head      ? amo_result_data[31:24] :
                                      st_fwd_bsel_o[3] ? st_fwd_data_o[31:24] : mem_rdata_mem_i[31:24];
    assign lsu_rob_data[39:32]     =  is_amo_head      ? amo_result_data[39:32] :
                                      st_fwd_bsel_o[4] ? st_fwd_data_o[39:32] : mem_rdata_mem_i[39:32];
    assign lsu_rob_data[47:40]     =  is_amo_head      ? amo_result_data[47:40] :
                                      st_fwd_bsel_o[5] ? st_fwd_data_o[47:40] : mem_rdata_mem_i[47:40];
    assign lsu_rob_data[55:48]     =  is_amo_head      ? amo_result_data[55:48] :
                                      st_fwd_bsel_o[6] ? st_fwd_data_o[55:48] : mem_rdata_mem_i[55:48];
    assign lsu_rob_data[63:56]     =  is_amo_head      ? amo_result_data[63:56] :
                                      st_fwd_bsel_o[7] ? st_fwd_data_o[63:56] : mem_rdata_mem_i[63:56];

    load_aligner load_alignment_unit (
        .addr(ld_addr_o[2:0]),
        .fun3(ld_funct3_o),
        .rdata(lsu_rob_data),
        .aligned_data(lsu_rob_data_o)
    );
endmodule
