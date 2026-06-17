module lsu #(
    parameter ADDR_WIDTH = 64,
    parameter DATA_WIDTH = 64,
    parameter ROB_BITS    = 5,
    parameter LOAD_QUEUE_DEPTH  = 4,
    parameter STORE_QUEUE_DEPTH = 4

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

    // AMO support from MEM stage
    input logic                  is_amo_mem_i,
    input logic [4:0]            amo_op_mem_i,
    input logic [DATA_WIDTH-1:0] rs2_data_mem_i,

    // interface to memory system
    output logic [ADDR_WIDTH-1:0] mem_addr_mem_o,
    output logic [DATA_WIDTH-1:0] mem_wdata_mem_o,
    output logic [2:0]            mem_fun3_mem_o,
    output logic                  mem_read_mem_o,
    output logic                  mem_write_mem_o,
    output logic [7:0]            mem_wsel_mem_o,
    input  logic                  mem_ack_mem_i,
    input  logic                  mem_err_mem_i,

    // Hold: prevents starting a memory transaction when D-cache will suppress it
    input  logic                  mem_hold_i,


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
    output logic [ROB_BITS-1:0]   lsu_st_rob_id_o,   // always comp_q head rob_id (for store commit check)
    output logic [DATA_WIDTH-1:0] lsu_rob_data_o,

    // AMO → ROB: signal to flip is_store bit (no longer used, kept for interface compat)
    output logic                  lsu_amo_set_store_o,
    output logic [ROB_BITS-1:0]   lsu_amo_rob_id_o,

    // interface from ROB for commit
    input logic                  rob_commit_valid_i,
    input logic [ROB_BITS-1:0]   rob_commit_rob_id_i,

    // inteface from ROB for flush
    input logic                  rob_flush_i,
    input logic [ROB_BITS-1:0]   rob_flush_rob_id_i,
    input logic [ROB_BITS-1:0]   rob_head_i,          // ROB head pointer for selective comp_q flush
    input logic                  trap_i,   // trap-only flush for comp_q
    // output to the pipeline controller to stall
    output logic                 lsu_stall_o,
    output logic                 lsu_rob_stall_o,
    output logic                 lsu_st_comp_valid_o,
    // Direct commit valid: store at MEM matches ROB head and can bypass comp_q
    output logic                 lsu_st_direct_valid_o,
    input  logic                 rob_head_is_store_i,
    input  logic [ROB_BITS:0]    rob_n_i
`ifdef SFENCE_DRAIN_FIX
    // SFENCE_DRAIN_FIX (2026-06-17): expose "store queue fully drained" (both the
    // completed_q and committed_q empty) so data_path can stall sfence.vma in MEM
    // until all prior committed stores are globally visible (page-table PTE writes
    // must be visible before the post-sfence implicit HPTW walk reads them).
    , output logic               store_drained_o
`endif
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

    // Forwarding from store_unit
    wire                  st_fwd_hit;
    wire [DATA_WIDTH-1:0] st_fwd_data, st_fwd_data_o;
    logic [7:0] fwd_bsel, st_fwd_bsel_o;


    wire  [7:0]  ld_bsel;
    wire  [7:0]  st_bsel;
    logic [63:0] mem_wdata_aligned;
    logic [63:0] lsu_rob_data;

    // AMO signals from load queue head
    logic        ld_is_amo;
    logic [4:0]  ld_amo_op;
    logic [DATA_WIDTH-1:0] ld_amo_data; // rs2 data

    // AMO controller signals
    logic amo_active;
    logic amo_load_issue;
    logic amo_compute_en;
    logic amo_store_issue;
    logic amo_complete;

    // AMO unit signals
    logic        amo_unit_done;
    logic        amo_mem_write_req;
    logic [DATA_WIDTH-1:0] amo_wdata;
    logic [DATA_WIDTH-1:0] amo_result;
    logic        amo_is_word;
    logic [DATA_WIDTH-1:0] amo_addr_out;

    // Store unit queue empty signals
    logic comm_empty;

    // Latched memory read data for AMO — mem_rdata_mem_i is only valid on mem_ack cycle,
    // but amo_unit needs it one cycle later in AMO_COMPUTE
    logic [DATA_WIDTH-1:0] amo_rdata_latched;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            amo_rdata_latched <= '0;
        else if (mem_ack_mem_i && amo_load_issue)
            amo_rdata_latched <= mem_rdata_mem_i;
    end

    // Latched AMO write data — amo_unit's wdata_o is only valid on the done cycle,
    // but we need it in AMO_STORE_WRITE (one cycle later)
    logic [DATA_WIDTH-1:0] amo_wdata_latched;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            amo_wdata_latched <= '0;
        else if (amo_unit_done)
            amo_wdata_latched <= amo_wdata;
    end

    // AMO byte select and aligned data for store
    wire [7:0]  amo_st_bsel;
    logic [63:0] amo_st_aligned_data;

    // AMO LR/SC detection from load queue head
    localparam AMO_LR = 5'b00010;
    localparam AMO_SC = 5'b00011;
    wire amo_is_lr = (ld_amo_op == AMO_LR);
    // SC fails when amo_unit says no memory write needed (mem_write_req=0 for SC fail)
    wire amo_sc_fail = (ld_amo_op == AMO_SC) && !amo_mem_write_req;

    // Store byte select from store_unit (used for normal stores)
    logic [7:0] st_bsel_out;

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

    // Byte select decoder for AMO store (uses load queue head funct3/addr)
    load_bsel_decoder amo_st_bsel_decoder_inst (
        .funct3(ld_funct3_o),
        .addr(ld_addr_o[2:0]),
        .bsel(amo_st_bsel)
    );

    // AMO store data alignment (use latched data, stable during AMO_STORE_WRITE)
    store_aligner amo_store_alignment_unit(
        .wdata(amo_wdata_latched),
        .store_type(store_t'(ld_funct3_o)),
        .addr(ld_addr_o[2:0]),
        .mem_write(1'b1),
        .wsel(),  // we use amo_st_bsel from decoder above
        .aligned_data(amo_st_aligned_data)
    );

    store_aligner store_alignment_unit(
        .wdata(mem_wdata_mem_i),
        .store_type(store_t'(mem_fun3_mem_i)),
        .addr(mem_addr_mem_i[2:0]),
        .mem_write(mem_write_i),
        .wsel(st_bsel),
        .aligned_data(mem_wdata_aligned)
    );


    // Instantiate load unit — gate enqueue with amo_active
    load_unit #(
        .XLEN(ADDR_WIDTH),
        .ROB_BITS(ROB_BITS),
        .DEPTH(LOAD_QUEUE_DEPTH)
    ) load_unit_inst (
        .clk(clk),
        .rst_n(reset_n),
        .flush_i(rob_flush_i),
        .flush_rob_id_i(rob_flush_rob_id_i),
        .rob_head_i(rob_head_i),
        .ld_valid_i(mem_read_i & ~amo_active),
        .ld_ready_o(ld_ready),
        .ld_rob_id_i(mem_rob_id_mem_i),
        .ld_addr_i(mem_addr_mem_i),
        .ld_funct3_i(mem_fun3_mem_i),
        .st_fwd_bsel_i(fwd_bsel),
        .st_fwd_data_i(st_fwd_data),
        // AMO metadata
        .is_amo_i(is_amo_mem_i),
        .amo_op_i(amo_op_mem_i),
        .rs2_data_i(rs2_data_mem_i),
        // AMO head outputs
        .is_amo_o(ld_is_amo),
        .amo_op_o(ld_amo_op),
        .amo_data_o(ld_amo_data),

        .ld_has_entry_o(ld_has_entry),
        .ld_unqueue_i(ld_unqueue | (st_fwd_hit & ~amo_active)), // unqueue on load ack or store forward hit (not during AMO)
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


    // Instantiate store unit — gate enqueue with amo_active
    // AMO stores bypass the store queue entirely (written directly to memory by FSM)
    store_unit #(
        .XLEN(ADDR_WIDTH),
        .ROB_BITS(ROB_BITS),
        .DEPTH(STORE_QUEUE_DEPTH)
    ) store_unit_inst (
        .clk(clk),
        .rst_n(reset_n),

        .flush_i(rob_flush_i),
        .flush_rob_id_i(rob_flush_rob_id_i),
        .rob_head_i(rob_head_i),
        .rob_n_i(rob_n_i),
        .rob_head_is_store_i(rob_head_is_store_i),
        .trap_i(trap_i),

        .st_valid_i(mem_write_i & ~amo_active),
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
        .st_bsel_o(st_bsel_out),
        .st_unqueue_i(st_unqueue),
`ifdef SFENCE_DRAIN_FIX
        .empty_o(store_drained_o),  // both comp_q + comm_q empty == all stores drained
`else
        .empty_o(),
`endif
        .full_o(),

        // forwarding logic
        .fwd_check_i    (mem_read_i),     // check for forwrding when a load enters the lsu
        .fwd_addr_i     (mem_addr_mem_i),
        .fwd_ld_bsel_i  (ld_bsel),
        .fwd_rob_id_i   (mem_rob_id_mem_i),   // load's ROB ID — for store-age ordering check
        .fwd_data_o     (st_fwd_data),
        .fwd_bsel_o     (fwd_bsel),
        .fwd_comp_o     (), // unused at LSU level
        .fwd_hit_o      (), // unused at LSU level
        .st_rob_stall_o (lsu_rob_stall_o),
        .st_comp_has_entry_o(lsu_st_comp_valid_o),

        // AMO store enqueue — disabled, AMO stores go directly to memory
        .amo_st_valid_i  (1'b0),
        .amo_st_rob_id_i ('0),
        .amo_st_addr_i   ('0),
        .amo_st_data_i   ('0),
        .amo_st_bsel_i   ('0),
        .amo_st_funct3_i ('0),

        .comm_empty_o    (comm_empty)
    );


    // Instantiate amo_unit
    amo_unit #(
        .DATA_WIDTH(DATA_WIDTH)
    ) amo_unit_inst (
        .clk(clk),
        .rst_n(reset_n),
        .enable_i(amo_compute_en),
        .amo_op_i(ld_amo_op),
        .amo_funct3_i(ld_funct3_o),
        .rdata_i(amo_rdata_latched),
        .rs2_data_i(ld_amo_data),
        .addr_i(ld_addr_o),
        // F-A3 (2026-06-06): invalidate LR/SC reservation on any ROB flush or trap.
        .flush_i(rob_flush_i | trap_i),
        .is_word_o(amo_is_word),
        .addr_o(amo_addr_out),
        .mem_write_req_o(amo_mem_write_req),
        .wdata_o(amo_wdata),
        .result_o(amo_result),
        .done_o(amo_unit_done)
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
        .mem_hold_i(mem_hold_i),
        .ld_unqueue_o(ld_unqueue),
        .st_unqueue_o(st_unqueue),
        .lsu_stall_o(lsu_stall_o),
        .sel_ld_trans_o(sel_ld_o),
        .sel_st_trans_o(sel_st_o),
        .load_in_progress_o(load_in_progress),
        .store_in_progress_o(store_in_progress),
        .st_fwd_hit(st_fwd_hit),
        // AMO interface
        .amo_at_head_i(ld_is_amo),
        .amo_unit_done_i(amo_unit_done),
        .amo_is_lr_i(amo_is_lr),
        .amo_sc_fail_i(amo_sc_fail),
        .amo_mem_write_req_i(amo_mem_write_req),
        .comm_empty_i(comm_empty),
        .amo_active_o(amo_active),
        .amo_load_issue_o(amo_load_issue),
        .amo_compute_en_o(amo_compute_en),
        .amo_store_issue_o(amo_store_issue),
        .amo_complete_o(amo_complete)
    );


    // Mux load/store/AMO signals to memory system
    always_comb begin
        if (amo_load_issue) begin
            // AMO load phase: read from load queue head address
            mem_addr_mem_o   = ld_addr_o;
            mem_wdata_mem_o  = '0;
            mem_fun3_mem_o   = ld_funct3_o;
            mem_read_mem_o   = 1'b1;
            mem_write_mem_o  = 1'b0;
        end else if (amo_store_issue) begin
            // AMO store phase: write result directly to memory
            mem_addr_mem_o   = ld_addr_o;
            mem_wdata_mem_o  = amo_st_aligned_data;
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

    // Mux byte select: AMO store uses amo_st_bsel, normal stores use store_unit's bsel
    assign mem_wsel_mem_o = amo_store_issue ? amo_st_bsel : st_bsel_out;

    // fwd — disable store-forwarding during AMO and for AMO entries
    assign st_fwd_hit = ((st_fwd_bsel_o & head_ld_bsel) == head_ld_bsel) & ld_has_entry & ~amo_active & ~ld_is_amo;

    // ROB completion: normal loads OR AMO completion
    assign lsu_rob_complete_o = (mem_ack_mem_i & load_in_progress) | (st_fwd_hit & ~amo_active) | amo_complete;
    assign lsu_comm_rob_id_o  = (load_in_progress | st_fwd_hit | amo_complete) ? ld_rob_id_o : st_comm_rob_id_o;
    assign lsu_rob_id_o       = (load_in_progress | st_fwd_hit | amo_complete) ? ld_rob_id_o : st_rob_id_o;
    assign lsu_st_rob_id_o    = st_rob_id_o;  // always comp_q head; not overridden by in-progress load

    // ROB data: normal load path or AMO result
    assign lsu_rob_data[7:0]       =  st_fwd_bsel_o[0] ? st_fwd_data_o[7:0]   : mem_rdata_mem_i[7:0]  ;
    assign lsu_rob_data[15:8]      =  st_fwd_bsel_o[1] ? st_fwd_data_o[15:8]  : mem_rdata_mem_i[15:8] ;
    assign lsu_rob_data[23:16]     =  st_fwd_bsel_o[2] ? st_fwd_data_o[23:16] : mem_rdata_mem_i[23:16];
    assign lsu_rob_data[31:24]     =  st_fwd_bsel_o[3] ? st_fwd_data_o[31:24] : mem_rdata_mem_i[31:24];
    assign lsu_rob_data[39:32]     =  st_fwd_bsel_o[4] ? st_fwd_data_o[39:32] : mem_rdata_mem_i[39:32];
    assign lsu_rob_data[47:40]     =  st_fwd_bsel_o[5] ? st_fwd_data_o[47:40] : mem_rdata_mem_i[47:40];
    assign lsu_rob_data[55:48]     =  st_fwd_bsel_o[6] ? st_fwd_data_o[55:48] : mem_rdata_mem_i[55:48];
    assign lsu_rob_data[63:56]     =  st_fwd_bsel_o[7] ? st_fwd_data_o[63:56] : mem_rdata_mem_i[63:56];

    // Normal load alignment
    logic [DATA_WIDTH-1:0] lsu_rob_data_normal;
    load_aligner load_alignment_unit (
        .addr(ld_addr_o[2:0]),
        .fun3(ld_funct3_o),
        .rdata(lsu_rob_data),
        .aligned_data(lsu_rob_data_normal)
    );

    // Select between normal load result and AMO result
    assign lsu_rob_data_o = amo_complete ? amo_result : lsu_rob_data_normal;

    // AMO → ROB: no longer used (AMO stores bypass store queue)
    assign lsu_amo_set_store_o = 1'b0;
    assign lsu_amo_rob_id_o    = '0;

    // Direct commit: store is at MEM stage, comp_q is FULL (deadlock scenario).
    // Only fire when comp_q is full (!st_ready) AND the store isn't already in comp_q.
    // This allows the older store to bypass comp_q and go straight to comm_q.
    // Must NOT fire when comp_q has space — let the store enqueue normally.
    assign lsu_st_direct_valid_o = mem_write_i && !amo_active && !st_ready
                                   && (mem_rob_id_mem_i == rob_head_i);

endmodule
