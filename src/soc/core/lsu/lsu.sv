module lsu #(
    parameter ADDR_WIDTH = 64,
    parameter DATA_WIDTH = 64, 
    parameter ROB_BITS    = 6,
    parameter LOAD_QUEUE_DEPTH  = 8,
    parameter STORE_QUEUE_DEPTH = 8

) (
    input logic clk,
    input logic reset_n,
    
    // interface to MEM stage for loads/stores
    input logic [ADDR_WIDTH-1:0] mem_addr_mem_i,
    input logic [DATA_WIDTH-1:0] mem_wdata_mem_i,
    input logic [2:0]            mem_fun3_mem_i,
    input logic                  mem_read_i,
    input logic                  mem_write_i,
    input logic [ROB_BITS-1:0]   mem_rob_id_mem_i,

    // interface to memory system
    output logic [ADDR_WIDTH-1:0] mem_addr_mem_o,
    output logic [DATA_WIDTH-1:0] mem_wdata_mem_o,
    output logic [2:0]            mem_fun3_mem_o,
    output logic                  mem_read_mem_o,
    output logic                  mem_write_mem_o,
    input  logic                  mem_ack_mem_i,
    input  logic                  mem_err_mem_i,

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
    output logic                 lsu_stall_o
);

    logic ld_has_entry;
    logic ld_ready;
    logic ld_unqueue;
    logic [ROB_BITS-1:0]  ld_rob_id_o;
    logic [ADDR_WIDTH-1:0] ld_addr_o;
    logic [2:0]            ld_funct3_o;

    logic st_has_entry;
    logic st_ready;
    logic st_unqueue;
    logic [ROB_BITS-1:0]  st_rob_id_o;
    logic [ADDR_WIDTH-1:0] st_addr_o;
    logic [ADDR_WIDTH-1:0] st_data_o;
    logic [2:0]            st_funct3_o;
    logic                  st_valid_o;

    logic sel_ld_o;
    logic sel_st_o;

    // Forwarding from store_unit
    wire                 st_fwd_hit;
    wire [DATA_WIDTH-1:0]st_fwd_data;

    // Instantiate load unit
    load_unit #(
        .XLEN(ADDR_WIDTH),
        .ROB_BITS(ROB_BITS),
        .DEPTH(LOAD_QUEUE_DEPTH)
    ) load_unit_inst (
        .clk(clk),
        .rst_n(reset_n),
        .ld_valid_i(mem_read_i),
        .ld_ready_o(ld_ready),
        .ld_rob_id_i(mem_rob_id_mem_i),
        .ld_addr_i(mem_addr_mem_i),
        .ld_funct3_i(mem_fun3_mem_i),
        .ld_has_entry_o(ld_has_entry), 
        .ld_unqueue_i(ld_unqueue), // unqueue on load ack or store forward hit
        .ld_rob_id_o(ld_rob_id_o),
        .ld_addr_o(ld_addr_o),
        .ld_funct3_o(ld_funct3_o),
        .empty_o(),
        .full_o()
    );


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
        
        .st_valid_i(mem_write_i),
        .st_ready_o(st_ready),

        .st_rob_id_i(mem_rob_id_mem_i),
        .st_addr_i(mem_addr_mem_i),
        .st_data_i(mem_wdata_mem_i),
        .st_funct3_i(mem_fun3_mem_i),

        .commit_valid_i(rob_commit_valid_i),
        .commit_rob_id_i(rob_commit_rob_id_i),
        
        .st_has_entry_o(st_has_entry),
        .st_rob_id_o(st_rob_id_o),
        .st_addr_o(st_addr_o),
        .st_data_o(st_data_o),
        .st_funct3_o(st_funct3_o),
        .st_unqueue_i(st_unqueue),
        .empty_o(),
        .full_o(),

        // forwarding logic 
        .fwd_check_i    (ld_has_entry),     // or more strictly: ld_has_entry && selecting load
        .fwd_addr_i     (ld_addr_o),
        .fwd_hit_o      (st_fwd_hit),
        .fwd_data_o     (st_fwd_data)
    );


    // Instantiate LSU controller
    lsu_controller lsu_controller_inst (
        .ld_has_entry_i(ld_has_entry),
        .ld_ready_i(ld_ready),
        .st_has_entry_i(st_has_entry),
        .st_ready_i(st_ready),
        .mem_read_i(mem_read_i),
        .mem_write_i(mem_write_i),
        .mem_ack_i(mem_ack_mem_i),
        .ld_unqueue_o(ld_unqueue),
        .st_unqueue_o(st_unqueue),
        .lsu_stall_o(lsu_stall_o),
        .sel_ld_trans_o(sel_ld_o),
        .sel_st_trans_o(sel_st_o),
        .st_fwd_hit(st_fwd_hit )
    );


    // Mux load/store signals to memory system
    always_comb begin
        if (sel_ld_o) begin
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

    assign lsu_rob_complete_o = st_fwd_hit | mem_ack_mem_i;
    assign lsu_rob_id_o       = sel_st_o ? st_rob_id_o : ld_rob_id_o;
    assign lsu_rob_data_o     = st_fwd_hit ? st_fwd_data : mem_rdata_mem_i;

endmodule