`timescale 1ns/1ps

module cache_axi_32
#(
    parameter AXI_ID     = 0,
    parameter MEM_BYTES  = (1 << 14)
)(
    input  logic clk_i,
    input  logic rst_i,

    // CPU/Wishbone → cache core interface
    // (internal use only — wrapper does NOT expose outward)
    input  logic [31:0]  cpu_addr_i,
    input  logic [31:0]  cpu_wdata_i,
    input  logic         SelHPTW,
    input  logic         cpu_rd_i,
    input  logic [3:0]   cpu_wr_i,
    output logic [31:0]  cpu_rdata_o,
    output logic         cpu_accept_o,
    output logic         cpu_ack_o,
    output logic         cpu_error_o
);

    // --------------------------------------------------------
    // L2 CACHE INSTANCE
    // --------------------------------------------------------
    logic          l2_awvalid;
    logic          l2_awready;
    logic [31:0]   l2_awaddr;
    logic [3:0]    l2_awid;
    logic [7:0]    l2_awlen;
    logic [1:0]    l2_awburst;

    logic          l2_wvalid;
    logic          l2_wready;
    logic [63:0]   l2_wdata;
    logic [7:0]    l2_wstrb;
    logic          l2_wlast;

    logic          l2_bvalid;
    logic          l2_bready;
    logic [1:0]    l2_bresp;
    logic [3:0]    l2_bid;

    logic          l2_arvalid;
    logic          l2_arready;
    logic [31:0]   l2_araddr;
    logic [3:0]    l2_arid;
    logic [7:0]    l2_arlen;
    logic [1:0]    l2_arburst;

    logic          l2_rvalid;
    logic          l2_rready;
    logic [63:0]   l2_rdata;
    logic [1:0]    l2_rresp;
    logic [3:0]    l2_rid;
    logic          l2_rlast;

    // --------------------------------------------------------
    // Instantiate l2_cache (your modified version)
    // --------------------------------------------------------
    l2_cache_32 #(
        .AXI_ID(AXI_ID)
    )
    u_cache
    (
        .clk_i(clk_i),
        .rst_i(rst_i),
        .dbg_mode_i(1'b0),
`ifdef FENCEI_ICACHE_INVAL
        .icache_inval_i(1'b0),  // AUDIT FLUSH F-1: AXI wrapper is not the fetch path; tie off
`endif

        // CPU <-> cache core
        .SelHPTW (SelHPTW),
        .inport_addr_i(cpu_addr_i),
        .inport_data_wr_i(cpu_wdata_i),
        .inport_rd_i(cpu_rd_i),
        .inport_wr_i(cpu_wr_i),
        .inport_data_rd_o(cpu_rdata_o),
        .inport_accept_o(cpu_accept_o),
        .inport_ack_o(cpu_ack_o),
        .inport_error_o(cpu_error_o),

        // AXI master out (cache → memory)
        .outport_awvalid_o(l2_awvalid),
        .outport_awaddr_o(l2_awaddr),
        .outport_awid_o(l2_awid),
        .outport_awlen_o(l2_awlen),
        .outport_awburst_o(l2_awburst),
        .outport_wvalid_o(l2_wvalid),
        .outport_wdata_o(l2_wdata),
        .outport_wstrb_o(l2_wstrb),
        .outport_wlast_o(l2_wlast),
        .outport_bready_o(l2_bready),
        .outport_arvalid_o(l2_arvalid),
        .outport_araddr_o(l2_araddr),
        .outport_arid_o(l2_arid),
        .outport_arlen_o(l2_arlen),
        .outport_arburst_o(l2_arburst),
        .outport_rready_o(l2_rready),

        // AXI master in (memory → cache)
        .outport_awready_i(l2_awready),
        .outport_wready_i(l2_wready),
        .outport_bvalid_i(l2_bvalid),
        .outport_bresp_i(l2_bresp),
        .outport_bid_i(l2_bid),
        .outport_arready_i(l2_arready),
        .outport_rvalid_i(l2_rvalid),
        .outport_rdata_i(l2_rdata),
        .outport_rresp_i(l2_rresp),
        .outport_rid_i(l2_rid),
        .outport_rlast_i(l2_rlast)
    );

    // --------------------------------------------------------
    // AXI MEMORY SLAVE
    // --------------------------------------------------------
    axi_mem_slave #(
        .MEM_BYTES(MEM_BYTES)
    )
    u_mem
    (
        .clk(clk_i),
        .rst(rst_i),

        // AXI WRITE ADDRESS
        .awvalid(l2_awvalid),
        .awready(l2_awready),
        .awaddr(l2_awaddr),
        .awid(l2_awid),
        .awlen(l2_awlen),
        .awburst(l2_awburst),

        // AXI WRITE DATA
        .wvalid(l2_wvalid),
        .wready(l2_wready),
        .wdata(l2_wdata),
        .wstrb(l2_wstrb),
        .wlast(l2_wlast),

        // AXI WRITE RESPONSE
        .bvalid(l2_bvalid),
        .bready(l2_bready),
        .bresp(l2_bresp),
        .bid(l2_bid),

        // AXI READ ADDRESS
        .arvalid(l2_arvalid),
        .arready(l2_arready),
        .araddr(l2_araddr),
        .arid(l2_arid),
        .arlen(l2_arlen),
        .arburst(l2_arburst),
        // AXI READ DATA
        .rvalid(l2_rvalid),
        .rready(l2_rready),
        .rdata(l2_rdata),
        .rid(l2_rid),
        .rlast(l2_rlast),
        .rresp(l2_rresp)
    );

endmodule

