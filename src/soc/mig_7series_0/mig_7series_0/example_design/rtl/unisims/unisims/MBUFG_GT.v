///////////////////////////////////////////////////////////////////////////////
//  Copyright (c) 1995/2018 Xilinx, Inc.
//  All Right Reserved.
///////////////////////////////////////////////////////////////////////////////
//   ____  ____
//  /   /\/   /
// /___/  \  /     Vendor      : Xilinx
// \   \   \/      Version     : 2019.1
//  \   \          Description : Xilinx Unified Simulation Library Component
//  /   /                        Clock Buffer Driven by Gigabit Transceiver
// /___/   /\      Filename    : MBUFG_GT.v
// \   \  /  \
//  \___\/\___\
//
///////////////////////////////////////////////////////////////////////////////
//  Revision:
//    07/26/17 - Initial version.
//  End Revision:
///////////////////////////////////////////////////////////////////////////////

`timescale 1 ps / 1 ps

`celldefine

module MBUFG_GT #(
`ifdef XIL_TIMING
  parameter LOC = "UNPLACED",
`endif
  parameter MODE = "PERFORMANCE",
  parameter SIM_DEVICE = "VERSAL",
  parameter STARTUP_SYNC = "TRUE"
)(
  output O1,
  output O2,
  output O3,
  output O4,

  input CE,
  input CEMASK,
  input CLR,
  input CLRMASK,
  input [2:0] DIV,
  input I
);
  
// define constants
  localparam MODULE_NAME = "MBUFG_GT";

// Parameter encodings and registers
  localparam MODE_PERFORMANCE = 0;
  localparam MODE_POWER = 1;
  localparam SIM_DEVICE_VERSAL = 0;
  localparam SIM_DEVICE_VERSAL_ES1 = 1;
  localparam SIM_DEVICE_VERSAL_ES2 = 2;
  localparam STARTUP_SYNC_FALSE = 1;
  localparam STARTUP_SYNC_TRUE = 0;

  reg trig_attr;
// include dynamic registers - XILINX test only
`ifdef XIL_DR
  `include "MBUFG_GT_dr.v"
`else
  reg [88:1] MODE_REG = MODE;
  reg [80:1] SIM_DEVICE_REG = SIM_DEVICE;
  reg [40:1] STARTUP_SYNC_REG = STARTUP_SYNC;
`endif

`ifdef XIL_XECLIB
  wire MODE_BIN;
  wire [1:0] SIM_DEVICE_BIN;
  wire STARTUP_SYNC_BIN;
`else
  reg MODE_BIN;
  reg [1:0] SIM_DEVICE_BIN;
  reg STARTUP_SYNC_BIN;
`endif

`ifdef XIL_XECLIB
reg glblGSR = 1'b0;
`else
  tri0 glblGSR = glbl.GSR;
`endif

  wire CEMASK_in;
  wire CE_in;
  wire CLRMASK_in;
  wire CLR_in;
  wire I_in;
  wire [2:0] DIV_in;

  assign CEMASK_in = (CEMASK !== 1'bz) && CEMASK; // rv 0
  assign CE_in = (CE === 1'bz) || CE; // rv 1
  assign CLRMASK_in = (CLRMASK !== 1'bz) && CLRMASK; // rv 0
  assign CLR_in = (CLR !== 1'bz) && CLR; // rv 0
  assign DIV_in[0] = (DIV[0] !== 1'bz) && DIV[0]; // rv 0
  assign DIV_in[1] = (DIV[1] !== 1'bz) && DIV[1]; // rv 0
  assign DIV_in[2] = (DIV[2] !== 1'bz) && DIV[2]; // rv 0
  assign I_in = I;

`ifndef XIL_XECLIB
  reg attr_test;
  reg attr_err;
  
  initial begin
    trig_attr = 1'b0;
  `ifdef XIL_ATTR_TEST
    attr_test = 1'b1;
  `else
    attr_test = 1'b0;
  `endif
    attr_err = 1'b0;
    #1;
    trig_attr = ~trig_attr;
  end
`endif

`ifdef XIL_XECLIB
  assign MODE_BIN =
      (MODE_REG == "PERFORMANCE") ? MODE_PERFORMANCE :
      (MODE_REG == "POWER") ? MODE_POWER :
       MODE_PERFORMANCE;

  assign SIM_DEVICE_BIN =
      (SIM_DEVICE_REG == "VERSAL") ? SIM_DEVICE_VERSAL :
      (SIM_DEVICE_REG == "VERSAL_ES1") ? SIM_DEVICE_VERSAL_ES1 :
      (SIM_DEVICE_REG == "VERSAL_ES2") ? SIM_DEVICE_VERSAL_ES2 :
       SIM_DEVICE_VERSAL;
  
  assign STARTUP_SYNC_BIN =
      (STARTUP_SYNC_REG == "TRUE") ? STARTUP_SYNC_TRUE :
      (STARTUP_SYNC_REG == "FALSE") ? STARTUP_SYNC_FALSE :
       STARTUP_SYNC_TRUE;
  
`else
  always @ (trig_attr) begin
    #1;
    MODE_BIN =
      (MODE_REG == "PERFORMANCE") ? MODE_PERFORMANCE :
      (MODE_REG == "POWER") ? MODE_POWER :
       MODE_PERFORMANCE;

  SIM_DEVICE_BIN =
      (SIM_DEVICE_REG == "VERSAL") ? SIM_DEVICE_VERSAL :
      (SIM_DEVICE_REG == "VERSAL_ES1") ? SIM_DEVICE_VERSAL_ES1 :
      (SIM_DEVICE_REG == "VERSAL_ES2") ? SIM_DEVICE_VERSAL_ES2 :
       SIM_DEVICE_VERSAL;
  
  STARTUP_SYNC_BIN =
      (STARTUP_SYNC_REG == "TRUE") ? STARTUP_SYNC_TRUE :
      (STARTUP_SYNC_REG == "FALSE") ? STARTUP_SYNC_FALSE :
       STARTUP_SYNC_TRUE;
  
  end
`endif

`ifndef XIL_XECLIB
  always @ (trig_attr) begin
  #1;
  if ((attr_test == 1'b1) ||
      ((MODE_REG != "PERFORMANCE") &&
       (MODE_REG != "POWER"))) begin
      $display("Error: [Unisim %s-101] MODE attribute is set to %s.  Legal values for this attribute are PERFORMANCE or POWER. Instance: %m", MODULE_NAME, MODE_REG);
      attr_err = 1'b1;
    end
    
    if ((attr_test == 1'b1) ||
        ((SIM_DEVICE_REG != "VERSAL") &&
         (SIM_DEVICE_REG != "VERSAL_ES1") &&
         (SIM_DEVICE_REG != "VERSAL_ES2"))) begin
      $display("Error: [Unisim %s-102] SIM_DEVICE attribute is set to %s.  Legal values for this attribute are VERSAL, VERSAL_ES1 or VERSAL_ES2. Instance: %m", MODULE_NAME, SIM_DEVICE_REG);
      attr_err = 1'b1;
    end
    
    if ((attr_test == 1'b1) ||
        ((STARTUP_SYNC_REG != "TRUE") &&
         (STARTUP_SYNC_REG != "FALSE"))) begin
      $display("Error: [Unisim %s-103] STARTUP_SYNC attribute is set to %s.  Legal values for this attribute are TRUE or FALSE. Instance: %m", MODULE_NAME, STARTUP_SYNC_REG);
    attr_err = 1'b1;
  end

    if (attr_err == 1'b1) #1 $finish;
  end
`endif

`ifdef XIL_TIMING
  reg notifier;
`endif

// begin behavioral model

  integer clk_count;
  integer first_toggle_count;
  integer second_toggle_count;
  reg first_rise;
  reg first_half_period;
  reg o_out_divide;
  wire ce_masked;
  wire clr_masked;
  reg ce_en;
  reg ce_sync1;
  reg ce_sync;
  reg clr_sync1;
  reg clr_sync;

  reg enable_clk;
  reg enable_count;
  reg [2:0] count;
  reg [2:0] enable_I;

  reg I_gen;
  wire I_int;
  time clk_edge;
  integer HALF_PERIOD = 1000;
  integer HALF_PERIOD_NEXT = 1500;
  reg done;

`ifndef XIL_XECLIB
  initial begin
    clk_count=1;
    first_toggle_count=1;
    second_toggle_count=1;
    first_rise = 1'b0;
    first_half_period = 1'b0;
    o_out_divide = 0;
    ce_en = 1'b0;
    ce_sync1 = 1'b0;
    ce_sync = 1'b0;
    clr_sync1 = 1'b0;
    clr_sync = 1'b0;
    enable_clk = 1'b1;
    enable_count = 1'b0;
    count = 3'b000;
    enable_I = 3'b000;
    I_gen = 1'b0;
    clk_edge = 0;
    done = 1'b0;
  end
`endif

  assign I_int = I_in && (enable_I[2] || (STARTUP_SYNC_BIN == STARTUP_SYNC_FALSE));

  always @(posedge I_in or glblGSR) begin
    if (glblGSR || (STARTUP_SYNC_BIN == STARTUP_SYNC_FALSE))
      enable_I <= 3'b000;
    else  if (I_in == 1'b1)
      enable_I <= {enable_I[1:0], 1'b1};
    end

  always@(DIV_in) begin
    case (DIV_in)
      3'b000 : begin
                 first_toggle_count = 1;
                 second_toggle_count = 1;
               end
      3'b001 : begin
                 first_toggle_count = 2;
                 second_toggle_count = 2;
               end
      3'b010 : begin
                 first_toggle_count = 2;
                 second_toggle_count = 4;
               end
      3'b011 : begin
                 first_toggle_count = 4;
                 second_toggle_count = 4;
               end
      3'b100 : begin
                 first_toggle_count = 4;
                 second_toggle_count = 6;
               end
      3'b101 : begin
                 first_toggle_count = 6;
                 second_toggle_count = 6;
               end
      3'b110 : begin
                 first_toggle_count = 6;
                 second_toggle_count = 8;
               end
      3'b111 : begin
                 first_toggle_count = 8;
                 second_toggle_count = 8;
               end
    endcase // case(BUFG_GT)

  end

  always begin
    if (glblGSR == 1'b1) begin
      assign o_out_divide = 1'b0;
      assign clk_count = 0;
      assign first_rise = 1'b1;
      assign first_half_period = 1'b0;
    end
    else if (glblGSR == 1'b0) begin
      deassign o_out_divide;
      deassign clk_count;
      deassign first_rise;
      deassign first_half_period;
    end
    @(glblGSR);
  end

  always @(posedge I_int or posedge glblGSR)
  begin
    if (glblGSR == 1'b1)
    begin
      ce_sync1 <= 1'b0;
      ce_sync <= 1'b0;
    end
    else
    begin
      ce_sync1 <= CE_in;
      ce_sync <= ce_sync1;
    end
  end

  always @(posedge I_int or posedge CLR_in)
  begin
    if (CLR_in)
    begin
      clr_sync1 <= 1'b1;
      clr_sync  <= 1'b1;
    end
    else
      {clr_sync, clr_sync1} <= {clr_sync1, 1'b0};
  end

  assign ce_masked = ce_sync | CEMASK_in;
  assign clr_masked = clr_sync & ~CLRMASK_in;

  always @(glblGSR or clr_masked or I_int or ce_masked) begin
    if (glblGSR || clr_masked)
      ce_en <= 1'b0;
    else if (~I_int)
      ce_en <= ce_masked;
  end

  always @((I_int & ce_en) or posedge glblGSR or posedge clr_masked) begin
    if (first_toggle_count == 1) begin
      o_out_divide = I_int & ce_en;
    end
    else begin
      if (clr_masked == 1'b1 || glblGSR == 1'b1) begin
        o_out_divide = 1'b0;
        clk_count = 1;
        first_half_period = 1'b1;
        first_rise = 1'b1;
      end
      else if (clr_masked == 1'b0 && glblGSR == 1'b0) begin
        if ((I_int & ce_en) == 1'b1 && first_rise == 1'b1) begin
          o_out_divide = 1'b1;
          clk_count = 1;
          first_half_period = 1'b1;
          first_rise = 1'b0;
        end
        else if (clk_count == second_toggle_count && first_half_period == 1'b0) begin
          o_out_divide = ~o_out_divide;
          clk_count = 1;
          first_half_period = 1'b1;
        end
        else if (clk_count == first_toggle_count && first_half_period == 1'b1) begin
          o_out_divide = ~o_out_divide;
          clk_count = 1;
          first_half_period = 1'b0;
        end
        else if (first_rise == 1'b0) begin
          clk_count = clk_count + 1;
        end
      end
    end
  end

  assign O1 = enable_clk & I_gen;
  assign O2 = enable_clk & count[0];
  assign O3 = enable_clk & count[1];
  assign O4 = enable_clk & count[2];

  always @(o_out_divide or CE_in or glblGSR) begin
  if (glblGSR)
    enable_clk = 1'b1;
  else if (~o_out_divide)
    enable_clk = CE_in;
  end

  always @(o_out_divide) begin
    if (MODE_BIN == MODE_PERFORMANCE) begin
      I_gen = o_out_divide;
    end else if (o_out_divide == 1'b1) begin
      if (clk_edge > 0) HALF_PERIOD <= HALF_PERIOD_NEXT;
      if (done) begin
        I_gen = 1'b1;
        #(HALF_PERIOD/2);
        I_gen = 1'b0;
        #(HALF_PERIOD/2);
        I_gen = 1'b1;
        #(HALF_PERIOD/2);
        I_gen = 1'b0;
      end
    end
  end

  always @(posedge I_gen) begin
    if (glblGSR) begin
      count = 3'b000;
    end else if (enable_count) begin
      count = count - 1; 
    end
  end

  always @(negedge I_gen) begin
    if (glblGSR) begin
      enable_count = 1'b0;
    end else if (~glblGSR && ~o_out_divide) begin
      enable_count = 1'b1; 
    end
  end

  always @(posedge o_out_divide) begin
    if (~done && (MODE_BIN == MODE_POWER)) begin
      if (clk_edge > 0) begin
        HALF_PERIOD_NEXT <= ($time - clk_edge) / 2;
        if (HALF_PERIOD_NEXT == HALF_PERIOD) done <= 1'b1;
      end
      clk_edge <= $time;
    end
  end

// end behavioral model

`ifndef XIL_XECLIB
`ifdef XIL_TIMING
  specify
    (I => O1) = (0:0:0, 0:0:0);
    (I => O2) = (0:0:0, 0:0:0);
    (I => O3) = (0:0:0, 0:0:0);
    (I => O4) = (0:0:0, 0:0:0);
    $period (negedge I, 0:0:0, notifier);
    $period (posedge I, 0:0:0, notifier);
    $width (negedge CLR, 0:0:0, 0, notifier);
    $width (posedge CLR, 0:0:0, 0, notifier);
    specparam PATHPULSE$ = 0;
  endspecify
`endif
`endif

endmodule

`endcelldefine
