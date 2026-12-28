// c1s_timer: machine timer of the secure zone (register port, see
// c1s_axil_regs). Same register layout as the timer the C1 firmware used:
//   0x0 mtimecmp[31:0]   0x4 mtimecmp[63:32]   0x8 mtime[31:0]   0xC mtime[63:32]
// mtime counts core clock cycles. The interrupt is level: mtime >= mtimecmp.
// Only full-word writes are accepted.
module c1s_timer (
    input  logic        clk,
    input  logic        rst_n,

    input  logic        reg_req_i,
    input  logic        reg_we_i,
    input  logic [7:0]  reg_addr_i,
    input  logic [31:0] reg_wdata_i,
    input  logic [3:0]  reg_wstrb_i,
    output logic        reg_ack_o,
    output logic [31:0] reg_rdata_o,
    output logic        reg_err_o,

    output logic        irq_o
);
  logic [63:0] mtime_q, mtimecmp_q;
  logic        wr, bad;

  assign reg_ack_o = reg_req_i;
  assign bad       = (reg_addr_i[7:4] != 4'h0) || (reg_we_i && reg_wstrb_i != 4'b1111);
  assign reg_err_o = reg_req_i && bad;
  assign wr        = reg_req_i && reg_we_i && !bad;

  always_comb begin
    unique case (reg_addr_i[3:2])
      2'd0:    reg_rdata_o = mtimecmp_q[31:0];
      2'd1:    reg_rdata_o = mtimecmp_q[63:32];
      2'd2:    reg_rdata_o = mtime_q[31:0];
      default: reg_rdata_o = mtime_q[63:32];
    endcase
  end

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      mtime_q    <= '0;
      mtimecmp_q <= '1;
      irq_o      <= 1'b0;
    end else begin
      mtime_q <= mtime_q + 64'd1;
      if (wr) begin
        unique case (reg_addr_i[3:2])
          2'd0:    mtimecmp_q[31:0]  <= reg_wdata_i;
          2'd1:    mtimecmp_q[63:32] <= reg_wdata_i;
          2'd2:    mtime_q[31:0]     <= reg_wdata_i;
          default: mtime_q[63:32]    <= reg_wdata_i;
        endcase
      end
      irq_o <= mtime_q >= mtimecmp_q;
    end
  end
endmodule
