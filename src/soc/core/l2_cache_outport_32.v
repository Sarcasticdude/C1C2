//-----------------------------------------------------------------
// Copyright (c) 2021, admin@ultra-embedded.com
// All rights reserved.
// 
// Redistribution and use in source and binary forms, with or without
// modification, are permitted provided that the following conditions 
// are met:
//   - Redistributions of source code must retain the above copyright
//     notice, this list of conditions and the following disclaimer.
//   - Redistributions in binary form must reproduce the above copyright
//     notice, this list of conditions and the following disclaimer 
//     in the documentation and/or other materials provided with the 
//     distribution.
//   - Neither the name of the author nor the names of its contributors 
//     may be used to endorse or promote products derived from this 
//     software without specific prior written permission.
// 
// THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS 
// "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT 
// LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR 
// A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE AUTHOR BE 
// LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR 
// CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF 
// SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR 
// BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF 
// LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
// (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF 
// THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF 
// SUCH DAMAGE.
//-----------------------------------------------------------------
module l2_cache_outport_32
//-----------------------------------------------------------------
// Params
//-----------------------------------------------------------------
#(
     parameter AXI_ID           = 0
)
//-----------------------------------------------------------------
// Ports
//-----------------------------------------------------------------
(
    // Inputs
     input           clk_i
    ,input           rst_i

    // Cache-side interface (256-bit wide)
    ,output          inport_accept_o
    ,output          inport_ack_o
    ,output          inport_error_o
    ,output [255:0]  inport_read_data_o
    ,input           inport_wr_i
    ,input           inport_rd_i
    ,input [ 31:0]   inport_addr_i
    ,input [255:0]   inport_write_data_i

    // AXI interface (64-bit wide, 4-beat bursts)
    ,input           outport_awready_i
    ,input           outport_wready_i
    ,input           outport_bvalid_i
    ,input  [  1:0]  outport_bresp_i
    ,input  [  3:0]  outport_bid_i
    ,input           outport_arready_i
    ,input           outport_rvalid_i
    ,input  [ 63:0]  outport_rdata_i
    ,input  [  1:0]  outport_rresp_i
    ,input  [  3:0]  outport_rid_i
    ,input           outport_rlast_i

    // Outputs
    ,output          outport_awvalid_o
    ,output [ 31:0]  outport_awaddr_o
    ,output [  3:0]  outport_awid_o
    ,output [  7:0]  outport_awlen_o
    ,output [  1:0]  outport_awburst_o
    ,output          outport_wvalid_o
    ,output [ 63:0]  outport_wdata_o
    ,output [  7:0]  outport_wstrb_o
    ,output          outport_wlast_o
    ,output          outport_bready_o
    ,output          outport_arvalid_o
    ,output [ 31:0]  outport_araddr_o
    ,output [  3:0]  outport_arid_o
    ,output [  7:0]  outport_arlen_o
    ,output [  1:0]  outport_arburst_o
    ,output          outport_rready_o
);

//-----------------------------------------------------------------
// Request FIFO
//-----------------------------------------------------------------
wire         req_valid_w;
wire [31:0]  request_addr_w;
wire [255:0] request_data_w;
wire         request_rd_w;
wire         req_accept_w;

l2_cache_outport_fifo2_32
#(
     .WIDTH(256+32+1)
    ,.DEPTH(2)
    ,.ADDR_W(1)
)
u_req
(
     .clk_i(clk_i)
    ,.rst_i(rst_i)
    
    ,.push_i(inport_wr_i | inport_rd_i)
    ,.data_in_i({inport_rd_i, inport_write_data_i, inport_addr_i})
    ,.accept_o(inport_accept_o)

    ,.valid_o(req_valid_w)
    ,.data_out_o({request_rd_w, request_data_w, request_addr_w})
    ,.pop_i(req_accept_w)
);

//-----------------------------------------------------------------
// Write Burst Logic - 4 beats of 64-bit data
//-----------------------------------------------------------------
reg        awvalid_q;
reg        write_active_q;      // Write burst in progress
reg [1:0]  write_beat_q;        // Current write beat (0-3)
reg        write_pending_q;     // Waiting for write response
reg [31:0] write_addr_q;
reg [255:0] write_data_q;       // Latched write data for burst

// Latch write address for hazard detection
always @ (posedge clk_i)
if (rst_i)
    write_addr_q <= 32'b0;
else if (req_valid_w && !request_rd_w && !write_active_q && !write_pending_q)
    write_addr_q <= request_addr_w;

// Latch write data when starting burst
always @ (posedge clk_i)
if (rst_i)
    write_data_q <= 256'b0;
else if (req_valid_w && !request_rd_w && !write_active_q && !write_pending_q)
    write_data_q <= request_data_w;

// Write active - burst in progress
always @ (posedge clk_i)
if (rst_i)
    write_active_q <= 1'b0;
else if (req_valid_w && !request_rd_w && !write_active_q && !write_pending_q)
    write_active_q <= 1'b1;
else if (write_active_q && outport_wready_i && outport_wvalid_o && (write_beat_q == 2'd3))
    write_active_q <= 1'b0;

// Write beat counter
always @ (posedge clk_i)
if (rst_i)
    write_beat_q <= 2'b0;
else if (!write_active_q)
    write_beat_q <= 2'b0;
else if (write_active_q && outport_wready_i && outport_wvalid_o)
    write_beat_q <= write_beat_q + 2'b1;

// Write pending - waiting for B channel response
always @ (posedge clk_i)
if (rst_i)
    write_pending_q <= 1'b0;
else if (write_active_q && outport_wready_i && outport_wvalid_o && (write_beat_q == 2'd3))
    write_pending_q <= 1'b1;
else if (outport_bvalid_i && outport_bready_o)
    write_pending_q <= 1'b0;

// AW channel valid - assert once at start of write
always @ (posedge clk_i)
if (rst_i)
    awvalid_q <= 1'b0;
else if (req_valid_w && !request_rd_w && !write_active_q && !write_pending_q)
    awvalid_q <= 1'b1;
else if (outport_awready_i && awvalid_q)
    awvalid_q <= 1'b0;

// Write data mux - select 64-bit chunk based on beat counter
reg [63:0] write_data_mux_r;
always @ (*) begin
    case (write_beat_q)
        2'd0: write_data_mux_r = write_data_q[63:0];
        2'd1: write_data_mux_r = write_data_q[127:64];
        2'd2: write_data_mux_r = write_data_q[191:128];
        2'd3: write_data_mux_r = write_data_q[255:192];
    endcase
end

assign outport_awvalid_o = awvalid_q;
assign outport_awaddr_o  = write_addr_q;
assign outport_awid_o    = AXI_ID;
assign outport_awlen_o   = 8'd3;       // 4 beats (len = N-1)
assign outport_awburst_o = 2'b01;      // INCR
assign outport_wvalid_o  = write_active_q;
assign outport_wdata_o   = write_data_mux_r;
assign outport_wstrb_o   = 8'hFF;      // All 8 bytes enabled
assign outport_wlast_o   = (write_beat_q == 2'd3);

//-----------------------------------------------------------------
// Read Burst Logic - 4 beats of 64-bit data
//-----------------------------------------------------------------
reg        read_active_q;       // Read burst in progress
reg [1:0]  read_beat_q;         // Current read beat (0-3)
reg [255:0] read_data_q;        // Collected read data
reg        read_done_q;         // Read complete, data ready
reg        read_error_q;        // Read error occurred

// Stop reads from reading uncommitted write data
wire read_block_w = (write_active_q || write_pending_q) && (write_addr_q == request_addr_w);

`ifdef SBEAT_FILL
// ====== SINGLE-BEAT line fill (bug#4: real-MIG 4-beat burst read returns
// corrupt data on HW; single-beat reads are proven good). Issue 4 separate
// arlen=0 reads at base+0/8/16/24, assembling the 256-bit line. ======
always @ (posedge clk_i)              // AR outstanding: set on accept, clear on its single beat
if (rst_i)                            read_active_q <= 1'b0;
else if (outport_arvalid_o && outport_arready_i) read_active_q <= 1'b1;
else if (read_active_q && outport_rvalid_i)       read_active_q <= 1'b0;

always @ (posedge clk_i)              // beat index 0-3, persists across the 4 ARs
if (rst_i)                                              read_beat_q <= 2'b0;
else if (read_done_q || !req_valid_w || !request_rd_w)  read_beat_q <= 2'b0;
else if (read_active_q && outport_rvalid_i)             read_beat_q <= read_beat_q + 2'b1;

always @ (posedge clk_i)              // collect each beat into its 64-bit slot
if (rst_i) read_data_q <= 256'b0;
else if (read_active_q && outport_rvalid_i) begin
    case (read_beat_q)
        2'd0: read_data_q[63:0]    <= outport_rdata_i;
        2'd1: read_data_q[127:64]  <= outport_rdata_i;
        2'd2: read_data_q[191:128] <= outport_rdata_i;
        2'd3: read_data_q[255:192] <= outport_rdata_i;
    endcase
end

always @ (posedge clk_i)              // done: pulse when the 4th beat lands
if (rst_i) read_done_q <= 1'b0;
else       read_done_q <= (read_active_q && outport_rvalid_i && (read_beat_q == 2'd3));

always @ (posedge clk_i)
if (rst_i) read_error_q <= 1'b0;
else if (!req_valid_w || !request_rd_w) read_error_q <= 1'b0;
else if (read_active_q && outport_rvalid_i && (|outport_rresp_i)) read_error_q <= 1'b1;

assign outport_arvalid_o = req_valid_w & request_rd_w & ~read_active_q & ~read_done_q & ~read_block_w;
assign outport_araddr_o  = request_addr_w + {27'd0, read_beat_q, 3'd0};
assign outport_arid_o    = AXI_ID;
assign outport_arlen_o   = 8'd0;       // SINGLE beat
assign outport_arburst_o = 2'b01;      // INCR (len 0 -> single transfer)
`else
// Read active - burst in progress
always @ (posedge clk_i)
if (rst_i)
    read_active_q <= 1'b0;
else if (req_valid_w && request_rd_w && !read_active_q && !read_done_q && outport_arready_i && !read_block_w)
    read_active_q <= 1'b1;
else if (read_active_q && outport_rvalid_i && outport_rlast_i)
    read_active_q <= 1'b0;

// Read beat counter
always @ (posedge clk_i)
if (rst_i)
    read_beat_q <= 2'b0;
else if (!read_active_q)
    read_beat_q <= 2'b0;
else if (read_active_q && outport_rvalid_i)
    read_beat_q <= read_beat_q + 2'b1;

// Collect read data - shift in 64-bit chunks
always @ (posedge clk_i)
if (rst_i)
    read_data_q <= 256'b0;
else if (read_active_q && outport_rvalid_i && outport_rready_o) begin
    case (read_beat_q)
        2'd0: read_data_q[63:0]    <= outport_rdata_i;
        2'd1: read_data_q[127:64]  <= outport_rdata_i;
        2'd2: read_data_q[191:128] <= outport_rdata_i;
        2'd3: read_data_q[255:192] <= outport_rdata_i;
    endcase
end

// Read done - pulse when last beat received
always @ (posedge clk_i)
if (rst_i)
    read_done_q <= 1'b0;
else if (read_active_q && outport_rvalid_i && outport_rlast_i)
    read_done_q <= 1'b1;
else
    read_done_q <= 1'b0;

// Read error tracking
always @ (posedge clk_i)
if (rst_i)
    read_error_q <= 1'b0;
else if (!read_active_q)
    read_error_q <= 1'b0;
else if (read_active_q && outport_rvalid_i && (|outport_rresp_i))
    read_error_q <= 1'b1;

assign outport_arvalid_o = req_valid_w & request_rd_w & ~read_active_q & ~read_done_q & ~read_block_w;
assign outport_araddr_o  = request_addr_w;
assign outport_arid_o    = AXI_ID;
assign outport_arlen_o   = 8'd3;       // 4 beats (len = N-1)
assign outport_arburst_o = 2'b01;      // INCR
`endif

//-----------------------------------------------------------------
// Request Pop
//-----------------------------------------------------------------
// Pop read request when AR is accepted
// Pop write request when AW is accepted (beginning of write burst)
`ifdef SBEAT_FILL
// single-beat fill: pop the read request only when the whole line is assembled
assign req_accept_w = request_rd_w ? read_done_q :
                                     (req_valid_w && !request_rd_w && !write_active_q && !write_pending_q);
`else
assign req_accept_w = request_rd_w ? (outport_arvalid_o & outport_arready_i) :
                                     (req_valid_w && !request_rd_w && !write_active_q && !write_pending_q);
`endif

//--------------------------------------------------------------------
// Response
//--------------------------------------------------------------------
assign outport_rready_o = 1'b1;
assign outport_bready_o = 1'b1;

// Early write ack - ack write when burst starts (posted write)
reg early_wr_ack_q;
always @ (posedge clk_i)
if (rst_i)
    early_wr_ack_q <= 1'b0;
else
    early_wr_ack_q <= inport_wr_i & inport_accept_o;

assign inport_ack_o       = read_done_q | early_wr_ack_q;
assign inport_error_o     = read_done_q ? read_error_q : 1'b0;
assign inport_read_data_o = read_data_q;

// synthesis translate_off
always @(posedge clk_i) begin
    if (!rst_i) begin
        if (read_done_q) begin
            $display("[ICACHE_OUTPORT] t=%0t READ_DONE data=%h",
                $time, read_data_q);
        end
        if (read_active_q && outport_rvalid_i) begin
            $display("[ICACHE_OUTPORT] t=%0t BEAT=%0d rdata=%h rlast=%b rready=%b",
                $time, read_beat_q, outport_rdata_i, outport_rlast_i, outport_rready_o);
        end
    end
end
// synthesis translate_on

endmodule

//-----------------------------------------------------------------
// FIFO
//-----------------------------------------------------------------
module l2_cache_outport_fifo2_32

//-----------------------------------------------------------------
// Params
//-----------------------------------------------------------------
#(
    parameter WIDTH   = 8,
    parameter DEPTH   = 4,
    parameter ADDR_W  = 2
)
//-----------------------------------------------------------------
// Ports
//-----------------------------------------------------------------
(
    // Inputs
     input               clk_i
    ,input               rst_i
    ,input  [WIDTH-1:0]  data_in_i
    ,input               push_i
    ,input               pop_i

    // Outputs
    ,output [WIDTH-1:0]  data_out_o
    ,output              accept_o
    ,output              valid_o
);

//-----------------------------------------------------------------
// Local Params
//-----------------------------------------------------------------
localparam COUNT_W = ADDR_W + 1;

//-----------------------------------------------------------------
// Registers
//-----------------------------------------------------------------
reg [WIDTH-1:0]         ram [DEPTH-1:0];
reg [ADDR_W-1:0]        rd_ptr;
reg [ADDR_W-1:0]        wr_ptr;
reg [COUNT_W-1:0]       count;

//-----------------------------------------------------------------
// Sequential
//-----------------------------------------------------------------
always @ (posedge clk_i )
if (rst_i)
begin
    count   <= {(COUNT_W) {1'b0}};
    rd_ptr  <= {(ADDR_W) {1'b0}};
    wr_ptr  <= {(ADDR_W) {1'b0}};
end
else
begin
    // Push
    if (push_i & accept_o)
    begin
        ram[wr_ptr] <= data_in_i;
        wr_ptr      <= wr_ptr + 1;
    end

    // Pop
    if (pop_i & valid_o)
        rd_ptr      <= rd_ptr + 1;

    // Count up
    if ((push_i & accept_o) & ~(pop_i & valid_o))
        count <= count + 1;
    // Count down
    else if (~(push_i & accept_o) & (pop_i & valid_o))
        count <= count - 1;
end

//-------------------------------------------------------------------
// Combinatorial
//-------------------------------------------------------------------
/* verilator lint_off WIDTH */
assign accept_o   = (count != DEPTH);
assign valid_o    = (count != 0);
/* verilator lint_on WIDTH */

assign data_out_o = ram[rd_ptr];



endmodule

