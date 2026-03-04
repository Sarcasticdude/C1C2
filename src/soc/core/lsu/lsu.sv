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
    input logic [4:0]            mem_rd_mem_i,
    input logic                  mem_read_i,
    input logic                  mem_write_i,
    input logic [ROB_BITS-1:0]   mem_rob_id_mem_i,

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
    output logic [ROB_BITS-1:0]   lsu_comm_rob_id_o,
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
    output logic                 lsu_rob_stall_o,
    output logic                 lsu_st_comp_valid_o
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
    logic [ROB_BITS-1:0]  st_comm_rob_id_o;
    logic [ADDR_WIDTH-1:0] st_addr_o;
    logic [ADDR_WIDTH-1:0] st_data_o;
    logic [2:0]            st_funct3_o;

    logic sel_ld_o;
    logic sel_st_o;
    logic load_in_progress;
    logic store_in_progress;
    logic flushed_load_in_progress;

    // Forwarding from store_unit
    wire                  st_fwd_hit;
    wire [DATA_WIDTH-1:0] st_fwd_data, st_fwd_data_o;
    logic [7:0] fwd_bsel, st_fwd_bsel_o;


    wire  [7:0]  ld_bsel;
    wire  [7:0]  st_bsel;
    logic [63:0] mem_wdata_aligned;
    logic [63:0] lsu_rob_data;






    load_bsel_decoder load_decoder_inst (
        .funct3(mem_fun3_mem_i),
        .addr(mem_addr_mem_i[2:0]),
        .bsel(ld_bsel)
    );
      // Byte select for load queue HEAD (for forwarding hit detection)
    wire [7:0] head_ld_bsel;

    load_bsel_decoder head_bsel_decoder_inst (
        .funct3(ld_funct3_o),    // from load queue head
        .addr(ld_addr_o[2:0]),   // from load queue head
        .bsel(head_ld_bsel)
    );


    store_aligner store_alignment_unit(
        .wdata(mem_wdata_mem_i),
        .store_type(store_t'(mem_fun3_mem_i)),
        .addr(mem_addr_mem_i[2:0]),
        .mem_write(mem_write_i),
        .wsel(st_bsel),
        .aligned_data(mem_wdata_aligned)
    );


    // Instantiate load unit
    load_unit #(
        .XLEN(ADDR_WIDTH),
        .ROB_BITS(ROB_BITS),
        .DEPTH(LOAD_QUEUE_DEPTH)
    ) load_unit_inst (
        .clk(clk),
        .rst_n(reset_n),
        .flush_i(rob_flush_i),
        .ld_valid_i(mem_read_i),
        .ld_ready_o(ld_ready),
        .ld_rob_id_i(mem_rob_id_mem_i),
        .ld_addr_i(mem_addr_mem_i),
        .ld_funct3_i(mem_fun3_mem_i),
        .st_fwd_bsel_i(fwd_bsel),
        .st_fwd_data_i(st_fwd_data),
        .ld_has_entry_o(ld_has_entry), 
        .ld_unqueue_i(ld_unqueue | st_fwd_hit), // unqueue on load ack or store forward hit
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
        .fwd_data_o(st_fwd_data_o)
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

        .st_funct3_i(mem_fun3_mem_i),
        .st_rob_id_i(mem_rob_id_mem_i),
        .st_addr_i(mem_addr_mem_i),
        .st_data_i(mem_wdata_aligned),
        .st_bsel_i(st_bsel),

        .commit_valid_i(rob_commit_valid_i),
        .commit_rob_id_i(rob_commit_rob_id_i),
        
        .st_funct3_o(st_funct3_o),
        .st_has_entry_o(st_has_entry),
        .st_comm_rob_id_o(st_comm_rob_id_o),
        .st_rob_id_o(st_rob_id_o),
        .st_addr_o(st_addr_o),
        .st_data_o(st_data_o),
        .st_bsel_o(mem_wsel_mem_o),
        .st_unqueue_i(st_unqueue),
        .empty_o(),
        .full_o(),

        // forwarding logic 
        .fwd_check_i    (mem_read_i),     // check for forwrding when a load enters the lsu
        .fwd_addr_i     (mem_addr_mem_i),
        .fwd_ld_bsel_i  (ld_bsel),
        .fwd_data_o     (st_fwd_data),
        .fwd_bsel_o     (fwd_bsel),
        .st_rob_stall_o (lsu_rob_stall_o),
        .st_comp_has_entry_o(lsu_st_comp_valid_o)
    );


    // Instantiate LSU controller
    lsu_controller lsu_controller_inst (
        .clk(clk),
        .reset_n(reset_n),
        .flush_i(rob_flush_i),
        .ld_has_entry_i(ld_has_entry),
        .ld_ready_i(ld_ready),
        .st_has_entry_i(st_has_entry),
        .st_ready_i(st_ready),
        .mem_read_i(mem_read_i),
        .mem_write_i(mem_write_i),
        .mem_ack_i(mem_ack_mem_i),
        .mem_err_i(mem_err_mem_i),
        .ld_unqueue_o(ld_unqueue),
        .st_unqueue_o(st_unqueue),
        .lsu_stall_o(lsu_stall_o),
        .sel_ld_trans_o(sel_ld_o),
        .sel_st_trans_o(sel_st_o),
        .load_in_progress_o(load_in_progress),
        .store_in_progress_o(store_in_progress),
        .flushed_load_in_progress_o(flushed_load_in_progress),
        .st_fwd_hit(st_fwd_hit)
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


    // fwd
    assign st_fwd_hit = ((st_fwd_bsel_o & head_ld_bsel) == head_ld_bsel) & ld_has_entry;
    // Use registered load_in_progress for completion (not combinational sel_ld_o)
    // to ensure correct completion when ACK arrives
    // Gate with ~flushed_load_in_progress to prevent stale loads from completing into reused ROB entries
    assign lsu_rob_complete_o      =  (mem_ack_mem_i & load_in_progress & ~flushed_load_in_progress) | st_fwd_hit;
    assign lsu_comm_rob_id_o       = (load_in_progress | st_fwd_hit) ? ld_rob_id_o : st_comm_rob_id_o;
    assign lsu_rob_id_o            = (load_in_progress | st_fwd_hit) ? ld_rob_id_o : st_rob_id_o;
    assign lsu_rob_data[7:0]       =  st_fwd_bsel_o[0] ? st_fwd_data_o[7:0]   : mem_rdata_mem_i[7:0]  ;
    assign lsu_rob_data[15:8]      =  st_fwd_bsel_o[1] ? st_fwd_data_o[15:8]  : mem_rdata_mem_i[15:8] ;
    assign lsu_rob_data[23:16]     =  st_fwd_bsel_o[2] ? st_fwd_data_o[23:16] : mem_rdata_mem_i[23:16];
    assign lsu_rob_data[31:24]     =  st_fwd_bsel_o[3] ? st_fwd_data_o[31:24] : mem_rdata_mem_i[31:24];
    assign lsu_rob_data[39:32]     =  st_fwd_bsel_o[4] ? st_fwd_data_o[39:32] : mem_rdata_mem_i[39:32];
    assign lsu_rob_data[47:40]     =  st_fwd_bsel_o[5] ? st_fwd_data_o[47:40] : mem_rdata_mem_i[47:40];
    assign lsu_rob_data[55:48]     =  st_fwd_bsel_o[6] ? st_fwd_data_o[55:48] : mem_rdata_mem_i[55:48];
    assign lsu_rob_data[63:56]     =  st_fwd_bsel_o[7] ? st_fwd_data_o[63:56] : mem_rdata_mem_i[63:56];

    load_aligner load_alignment_unit (
        .addr(ld_addr_o[2:0]),
        .fun3(ld_funct3_o),
        .rdata(lsu_rob_data),
        .aligned_data(lsu_rob_data_o)
    );


endmodule