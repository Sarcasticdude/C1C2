//////////////////////////////////////////////////////////////////////
////  gpio_core.sv -- GPIO register core, bus independent          ////
////  Split out of gpio_top.sv 2026-11-26 (APB4 native plan I1):   ////
////  the logic below is gpio_top's, unchanged; only the bus port   ////
////  is generic. Front ends: gpio_top.sv (Wishbone, debug path)    ////
////  and src/soc/apb/periph/gpio_apb.sv (native APB4).             ////
//////////////////////////////////////////////////////////////////////

module gpio_core #(
  parameter NO_OF_GPIO_PINS   = 32,
  parameter NO_OF_SHARED_PINS = 15
)(
  input                          clk,
  input                          rst,          // active high
  // register port: wr is the write strobe (a level; every register write is idempotent)
  input                          wr,
  input        [2:0]             adr,          // register index (byte offset [4:2])
  input        [31:0]            wdata,
  input        [3:0]             be,           // byte enables
  output logic [31:0]            rdata,        // combinational from adr
  // GPIO interface
  input  [NO_OF_GPIO_PINS-1:0]   i_gpio,
  output [NO_OF_GPIO_PINS-1:0]   o_gpio,
  output [NO_OF_GPIO_PINS-1:0]   en_gpio,
  output [NO_OF_SHARED_PINS-1:0] io_sel,
  output                         irq
);

// Register sets
logic [NO_OF_GPIO_PINS-1:0] rgpio_out;
logic [NO_OF_GPIO_PINS-1:0] rgpio_oe;
logic [NO_OF_SHARED_PINS-1:0] io_sel_reg;

// Interrupt-specific registers
logic [NO_OF_GPIO_PINS-1:0] rgpio_ie;   // Interrupt enable
logic [NO_OF_GPIO_PINS-1:0] rgpio_is;   // Interrupt status (latched)

// Synchronizer & edge_ detect
logic [NO_OF_GPIO_PINS-1:0] sync0, sync1, prev_sync;
wire  [NO_OF_GPIO_PINS-1:0] edge_;
// wire [NO_OF_GPIO_PINS-1:0] fall = ~sync1 &  prev_sync; // for falling-edge_

// Decode the register address
logic rgpio_is_sel, rgpio_ie_sel;
logic io_sel_sel, rgpio_oe_sel, rgpio_out_sel, rgpio_in_sel;
/* verilator lint_off UNUSEDSIGNAL */
logic [1:0] unsed_sel;          // register indices 6, 7: no register
/* verilator lint_on UNUSEDSIGNAL */

n_bit_dec #(
  .n(3)
) gpio_reg_sel_decoder (
  .in_(adr),
  .out_({ unsed_sel,
          rgpio_is_sel,
          rgpio_ie_sel,
          io_sel_sel,
          rgpio_oe_sel,
          rgpio_out_sel,
          rgpio_in_sel  })
);

// Synchronous register writes
always @(posedge clk or posedge rst) begin
  if (rst) begin
    rgpio_out <= '0;
    rgpio_oe  <= 32'hffffffff; // upper 16 set as output pins by default 
    io_sel_reg<= 15'h7fff;     // all the pins to be used by the uart by default
    rgpio_ie  <= 32'h00000000; // enable interrupts for the gpio pin 31  and 30
  end else if (wr) begin
    if (rgpio_out_sel) begin
      if (be[0]) rgpio_out[ 7: 0] <= wdata[ 7: 0];
      if (be[1]) rgpio_out[15: 8] <= wdata[15: 8];
      if (be[2]) rgpio_out[23:16] <= wdata[23:16];
      if (be[3]) rgpio_out[31:24] <= wdata[31:24];

    end else if (rgpio_oe_sel) begin
      if (be[0]) rgpio_oe[ 7: 0] <= wdata[ 7: 0];
      if (be[1]) rgpio_oe[15: 8] <= wdata[15: 8];
      if (be[2]) rgpio_oe[23:16] <= wdata[23:16];
      if (be[3]) rgpio_oe[31:24] <= wdata[31:24];

    end else if (io_sel_sel) begin
      // 2026-10-09 (docs/PERIPHERAL_VERIFICATION.md F9): byte lanes were shifted by one
      // (sel[1] wrote [7:0], sel[2] wrote [14:8]), so a byte store to io_sel was lost or hit the
      // wrong bits; a full-word store (sel = 1111) behaved, and still behaves, the same.
      if (be[0]) io_sel_reg[ 7: 0] <= wdata[ 7: 0];
      if (be[1]) io_sel_reg[NO_OF_SHARED_PINS-1:8] <= wdata[NO_OF_SHARED_PINS-1:8];

    end else if (rgpio_ie_sel) begin
      if (be[0]) rgpio_ie[ 7: 0] <= wdata[ 7: 0];
      if (be[1]) rgpio_ie[15: 8] <= wdata[15: 8];
      if (be[2]) rgpio_ie[23:16] <= wdata[23:16];
      if (be[3]) rgpio_ie[31:24] <= wdata[31:24];

    end 
  end
end

// Input sampling & edge_ detection
always @(posedge clk or posedge rst) begin
  if (rst) begin
    sync0     <= '0;
    sync1     <= '0;
    prev_sync <= '0;
  end else begin
    sync0     <= i_gpio;
    sync1     <= sync0;
    prev_sync <= sync1;
  end
end

assign edge_  =  sync1 ^ prev_sync;

// Latch interrupts on rising-edge_ when enabled
// F10 (2026-11-26, docs/apb4_native/PHASE0_PREP_PLAN.md B1): the write-1-to-clear branch was
// selected by the ADDRESS alone (rgpio_is_sel). The APB bridge keeps PADDR/PWDATA/PSTRB at
// their last values between transfers and drives every slave with them, so after ANY access at
// offset 0x14 (UART LSR polling, a GPIO IS read, PLIC priority[5]) this branch stayed selected
// and no edge was latched until the bus moved elsewhere. Qualify it with an actual write.
// Tests: apb_gpio_is_parked.S, apb_gpio_is_parked_plic.S (both failed before this fix).
always @(posedge clk or posedge rst) begin
  if (rst) begin
    rgpio_is <= '0;
  end else if (rgpio_is_sel & wr) begin
      if (be[0]) rgpio_is[ 7: 0] <= rgpio_is[ 7: 0] & ~wdata[ 7: 0];
      if (be[1]) rgpio_is[15: 8] <= rgpio_is[15: 8] & ~wdata[15: 8];
      if (be[2]) rgpio_is[23:16] <= rgpio_is[23:16] & ~wdata[23:16];
      if (be[3]) rgpio_is[31:24] <= rgpio_is[31:24] & ~wdata[31:24];
  end else begin
    rgpio_is <= rgpio_is | (rgpio_oe & (rgpio_ie & edge_));
  end
end

// Readback mux. Use 32-bit-wide assignment to auto zero-extend; avoids
// zero-replication warning when NO_OF_GPIO_PINS == 32 (Synth 8-693 fix).
assign rdata = rgpio_in_sel  ? 32'(sync1)      :
                  rgpio_out_sel ? 32'(rgpio_out)  :
                  rgpio_oe_sel  ? 32'(rgpio_oe)   :
                  rgpio_ie_sel  ? 32'(rgpio_ie)   :
                  rgpio_is_sel  ? 32'(rgpio_is)   :
                                  32'(io_sel_reg);


assign o_gpio    = rgpio_out;
assign en_gpio   = rgpio_oe;
assign io_sel    = io_sel_reg;

// Interrupt output: OR of any enabled & pending
assign irq = |(rgpio_ie & rgpio_is);

endmodule
