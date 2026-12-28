// c1s_sysctrl: system control of the secure zone (register port, see
// c1s_axil_regs). The secure core uses it to end the boot phase.
//
//   0x0 CTRL        bit0 C2_RELEASE   take the application core out of reset
//                   bit1 APP_LOCK     narrow the secure core's reach into the
//                                     application zone to the shared window
//                   bit2 C2_DEBUG_EN  let the application core's debug module work
//   0x4 GUARD_CNT   accesses to the application zone that were refused
//                   (read-only, stops at 255)
//   0x8 GUARD_ADDR  address of the last refused access (read-only)
//
// CTRL bits can be set, never cleared; only reset clears them. Two rules are
// kept by this block, not by firmware:
//   - C2_RELEASE takes effect only together with or after APP_LOCK, so the
//     application core never runs while the secure core can still reach all
//     of its memory and devices;
//   - C2_DEBUG_EN can be set only before APP_LOCK.
// Only full-word writes are accepted.
module c1s_sysctrl (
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

    input  logic        guard_blocked_i,   // pulse: an access was refused
    input  logic [31:0] guard_addr_i,

    output logic        c2_release_o,
    output logic        app_lock_o,
    output logic        c2_debug_en_o
);
  logic        release_q, lock_q, debug_q;
  logic [7:0]  cnt_q;
  logic [31:0] addr_q;
  logic        bad, wr_ctrl;

  assign reg_ack_o = reg_req_i;
  assign bad       = (reg_addr_i[7:4] != 4'h0) || (reg_addr_i[3:2] == 2'd3) || (reg_addr_i[1:0] != 2'b00) ||
                     (reg_we_i && (reg_wstrb_i != 4'b1111 || reg_addr_i[3:2] != 2'd0));
  assign reg_err_o = reg_req_i && bad;
  assign wr_ctrl   = reg_req_i && reg_we_i && !bad;

  always_comb begin
    unique case (reg_addr_i[3:2])
      2'd0:    reg_rdata_o = {29'h0, debug_q, lock_q, release_q};
      2'd1:    reg_rdata_o = {24'h0, cnt_q};
      default: reg_rdata_o = addr_q;
    endcase
  end

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      release_q <= 1'b0; lock_q <= 1'b0; debug_q <= 1'b0;
      cnt_q <= '0; addr_q <= '0;
    end else begin
      if (wr_ctrl) begin
        if (reg_wdata_i[1])                          lock_q    <= 1'b1;
        if (reg_wdata_i[0] && (lock_q || reg_wdata_i[1])) release_q <= 1'b1;
        if (reg_wdata_i[2] && !lock_q)               debug_q   <= 1'b1;
      end
      if (guard_blocked_i) begin
        addr_q <= guard_addr_i;
        if (cnt_q != 8'hFF) cnt_q <= cnt_q + 8'd1;
      end
    end
  end

  assign c2_release_o  = release_q;
  assign app_lock_o    = lock_q;
  assign c2_debug_en_o = debug_q;
endmodule
