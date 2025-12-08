module data_mem_cache #(
    parameter AXI_ID = 0,
    parameter MEM_BYTES = (1 << 14)
)(
  // 32 bit WISHBONE bus slave interface
  input  wire        clk_i,         // clock
  input  wire        rst_i,         // reset (synchronous active high)
  input  wire        cyc_i,         // cycle
  input  wire        stb_i,         // strobe
  input  wire [31:0] adr_i,         // address
  input  wire        we_i,          // write enable
  input  wire [7:0]  sel_i,
  input  wire [63:0] dat_i,         // data input
  output reg  [63:0] dat_o,         // data output
  output reg         ack_o          // normal bus termination

);
    
       
logic wb_acc;
logic mem_write, mem_read;

assign wb_acc = cyc_i & stb_i;
assign mem_write = wb_acc &  we_i;
assign mem_read  = wb_acc & ~we_i;

always_ff @(posedge clk_i) ack_o = wb_acc & ~ack_o; // delayed acknoledge

 //----------------------------------------------------------------------
    // CONNECT TO CACHE_AXI (CPU <-> cache core interface)
    //----------------------------------------------------------------------
    logic [63:0] cache_rdata;
    logic cache_accept;
    logic cache_ack;
    logic cache_error;

    // Cache read/write strobes (8-bit)
    wire [7:0] wb_wstrb = mem_write ? sel_i : 8'h00;

    cache_axi #(
        .AXI_ID(AXI_ID),
        .MEM_BYTES(MEM_BYTES)
    ) u_cache_axi (
        .clk_i(clk_i),
        .rst_i(rst_i),

        // CPU/Wishbone -> cache core
        .cpu_addr_i  (adr_i),
        .cpu_wdata_i (dat_i),
        .cpu_rd_i    (mem_read),
        .cpu_wr_i    (wb_wstrb),
        .cpu_rdata_o (cache_rdata),
        .cpu_accept_o(cache_accept),
        .cpu_ack_o   (cache_ack),
        .cpu_error_o (cache_error)
    );

    //----------------------------------------------------------------------
    // OUTPUT READ DATA FROM CACHE
 //   always @(posedge rst_i)
 //   begin
 //       if (cache_ack)
   //         dat_o <= cache_rdata;
 //   end    //----------------------------------------------------------------------


    always_ff @(posedge clk_i)
    begin
        if (cache_ack)
            dat_o <= cache_rdata;
    end

endmodule




