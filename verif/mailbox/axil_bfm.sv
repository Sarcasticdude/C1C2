// AXI4-Lite master for testbenches. wr / rd run one access each; address and
// data of a write start 0..2 cycles apart in either order, and the response
// is taken after 0..2 cycles. hold = 1 keeps BREADY / RREADY low for a few
// more cycles.
`timescale 1ns / 1ps
module axil_bfm (
    input  logic        clk,
    output logic [31:0] awaddr,
    output logic        awvalid,
    input  logic        awready,
    output logic [31:0] wdata,
    output logic [3:0]  wstrb,
    output logic        wvalid,
    input  logic        wready,
    input  logic [1:0]  bresp,
    input  logic        bvalid,
    output logic        bready,
    output logic [31:0] araddr,
    output logic        arvalid,
    input  logic        arready,
    input  logic [31:0] rdata,
    input  logic [1:0]  rresp,
    input  logic        rvalid,
    output logic        rready
);
  bit          hold = 0;
  int unsigned n_wr = 0, n_rd = 0;

  initial begin
    awaddr = '0; awvalid = 0; wdata = '0; wstrb = '0; wvalid = 0; bready = 0;
    araddr = '0; arvalid = 0; rready = 0;
  end

  task automatic wr(input logic [31:0] a, input logic [31:0] d, input logic [3:0] s,
                    output logic [1:0] resp);
    int da = $urandom_range(2), dw = $urandom_range(2), db = $urandom_range(hold ? 6 : 2);
    fork
      begin
        repeat (da) @(posedge clk);
        awaddr <= a; awvalid <= 1'b1;
        do @(posedge clk); while (!awready);
        awvalid <= 1'b0;
      end
      begin
        repeat (dw) @(posedge clk);
        wdata <= d; wstrb <= s; wvalid <= 1'b1;
        do @(posedge clk); while (!wready);
        wvalid <= 1'b0;
      end
    join
    repeat (db) @(posedge clk);
    bready <= 1'b1;
    do @(posedge clk); while (!bvalid);
    resp = bresp;
    bready <= 1'b0;
    n_wr++;
  endtask

  task automatic rd(input logic [31:0] a, output logic [31:0] d, output logic [1:0] resp);
    int dr = $urandom_range(hold ? 6 : 2);
    araddr <= a; arvalid <= 1'b1;
    do @(posedge clk); while (!arready);
    arvalid <= 1'b0;
    repeat (dr) @(posedge clk);
    rready <= 1'b1;
    do @(posedge clk); while (!rvalid);
    d = rdata; resp = rresp;
    rready <= 1'b0;
    n_rd++;
  endtask
endmodule
