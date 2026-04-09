///////////////////////////////////////////////////////////////////////////////
//  Copyright (c) 1995/2018 Xilinx, Inc.
//  All Right Reserved.
///////////////////////////////////////////////////////////////////////////////
//   ____  ____
//  /   /\/   /
// /___/  \  /     Vendor      : Xilinx
// \   \   \/      Version     : 2019.1
//  \   \          Description : Xilinx Unified Simulation Library Component
//  /   /                        General Clock Buffer with Clock Enable
// /___/   /\      Filename    : MBUFGCE.v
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

module MBUFGCE #(
`ifdef XIL_TIMING
  parameter LOC = "UNPLACED",
`endif
  parameter CE_TYPE = "SYNC",
  parameter [0:0] IS_CE_INVERTED = 1'b0,
  parameter [0:0] IS_I_INVERTED = 1'b0,
  parameter MODE = "PERFORMANCE",
  parameter SIM_DEVICE = "VERSAL",
  parameter STARTUP_SYNC = "TRUE"
)(
  output O1,
  output O2,
  output O3,
  output O4,

  input CE,
  input I
);
  
// define constants
  localparam MODULE_NAME = "MBUFGCE";

// Parameter encodings and registers
  localparam CE_TYPE_ASYNC = 1;
  localparam CE_TYPE_HARDSYNC = 2;
  localparam CE_TYPE_SYNC = 0;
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
  `include "MBUFGCE_dr.v"
`else
  reg [64:1] CE_TYPE_REG = CE_TYPE;
  reg [0:0] IS_CE_INVERTED_REG = IS_CE_INVERTED;
  reg [0:0] IS_I_INVERTED_REG = IS_I_INVERTED;
  reg [88:1] MODE_REG = MODE;
  reg [80:1] SIM_DEVICE_REG = SIM_DEVICE;
  reg [40:1] STARTUP_SYNC_REG = STARTUP_SYNC;
`endif

`ifdef XIL_XECLIB
  wire [1:0] CE_TYPE_BIN;
  wire MODE_BIN;
  wire [1:0] SIM_DEVICE_BIN;
  wire STARTUP_SYNC_BIN;
`else
  reg [1:0] CE_TYPE_BIN;
  reg MODE_BIN;
  reg [1:0] SIM_DEVICE_BIN;
  reg STARTUP_SYNC_BIN;
`endif

`ifdef XIL_XECLIB
reg glblGSR = 1'b0;
`else
  tri0 glblGSR = glbl.GSR;
`endif

  wire CE_in;
  wire I_in;

`ifdef XIL_TIMING
  wire CE_delay;
  wire I_delay;
`endif

`ifdef XIL_TIMING
  assign CE_in = (CE === 1'bz) || (CE_delay ^ IS_CE_INVERTED_REG); // rv 1
  assign I_in = I_delay ^ IS_I_INVERTED_REG;
`else
  assign CE_in = (CE === 1'bz) || (CE ^ IS_CE_INVERTED_REG); // rv 1
  assign I_in = I ^ IS_I_INVERTED_REG;
`endif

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
  assign CE_TYPE_BIN =
    (CE_TYPE_REG == "SYNC") ? CE_TYPE_SYNC :
    (CE_TYPE_REG == "ASYNC") ? CE_TYPE_ASYNC :
      (CE_TYPE_REG == "HARDSYNC") ? CE_TYPE_HARDSYNC :
     CE_TYPE_SYNC;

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
    CE_TYPE_BIN =
      (CE_TYPE_REG == "SYNC") ? CE_TYPE_SYNC :
      (CE_TYPE_REG == "ASYNC") ? CE_TYPE_ASYNC :
      (CE_TYPE_REG == "HARDSYNC") ? CE_TYPE_HARDSYNC :
       CE_TYPE_SYNC;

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
        ((CE_TYPE_REG != "SYNC") &&
         (CE_TYPE_REG != "ASYNC") &&
         (CE_TYPE_REG != "HARDSYNC"))) begin
      $display("Error: [Unisim %s-101] CE_TYPE attribute is set to %s.  Legal values for this attribute are SYNC, ASYNC or HARDSYNC. Instance: %m", MODULE_NAME, CE_TYPE_REG);
      attr_err = 1'b1;
    end
    
    if ((attr_test == 1'b1) ||
      ((MODE_REG != "PERFORMANCE") &&
       (MODE_REG != "POWER"))) begin
      $display("Error: [Unisim %s-104] MODE attribute is set to %s.  Legal values for this attribute are PERFORMANCE or POWER. Instance: %m", MODULE_NAME, MODE_REG);
    attr_err = 1'b1;
  end

    if ((attr_test == 1'b1) ||
        ((SIM_DEVICE_REG != "VERSAL") &&
         (SIM_DEVICE_REG != "VERSAL_ES1") &&
         (SIM_DEVICE_REG != "VERSAL_ES2"))) begin
      $display("Error: [Unisim %s-105] SIM_DEVICE attribute is set to %s.  Legal values for this attribute are VERSAL, VERSAL_ES1 or VERSAL_ES2. Instance: %m", MODULE_NAME, SIM_DEVICE_REG);
      attr_err = 1'b1;
    end
    
    if ((attr_test == 1'b1) ||
        ((STARTUP_SYNC_REG != "TRUE") &&
         (STARTUP_SYNC_REG != "FALSE"))) begin
      $display("Error: [Unisim %s-106] STARTUP_SYNC attribute is set to %s.  Legal values for this attribute are TRUE or FALSE. Instance: %m", MODULE_NAME, STARTUP_SYNC_REG);
      attr_err = 1'b1;
    end
    
    if (attr_err == 1'b1) #1 $finish;
  end
`endif

`ifdef XIL_TIMING
  reg notifier;
`endif

// begin behavioral model

  reg [2:0] enable_clk;
  reg [2:0] enable_I;
  reg enable_count;
  reg [2:0] count;
  reg I_gen;
  time clk_edge;

  integer HALF_PERIOD = 1000;
  integer HALF_PERIOD_NEXT = 1000;

  wire I_int;

  initial begin
    enable_clk = 3'b001;
    enable_I = 3'b000;
    enable_count = 1'b0;
    count = 3'b000;
    I_gen = 1'b0;
    clk_edge = 0;
  end

  assign O1 = ((CE_TYPE_BIN == CE_TYPE_HARDSYNC) && enable_clk[2] & I_gen) ||
              ((CE_TYPE_BIN != CE_TYPE_HARDSYNC) && enable_clk[0] & I_gen);
  assign O2 = ((CE_TYPE_BIN == CE_TYPE_HARDSYNC) && enable_clk[2] & count[0]) ||
              ((CE_TYPE_BIN != CE_TYPE_HARDSYNC) && enable_clk[0] & count[0]);
  assign O3 = ((CE_TYPE_BIN == CE_TYPE_HARDSYNC) && enable_clk[2] & count[1]) ||
              ((CE_TYPE_BIN != CE_TYPE_HARDSYNC) && enable_clk[0] & count[1]);
  assign O4 = ((CE_TYPE_BIN == CE_TYPE_HARDSYNC) && enable_clk[2] & count[2]) ||
              ((CE_TYPE_BIN != CE_TYPE_HARDSYNC) && enable_clk[0] & count[2]);

  assign I_int = I_in && (enable_I[2] || (STARTUP_SYNC_BIN == STARTUP_SYNC_FALSE));

  always @(posedge I_in or glblGSR) begin
  if (glblGSR || (STARTUP_SYNC_BIN == STARTUP_SYNC_FALSE))
    enable_I <= 3'b000;
  else if (I_in == 1'b1)
    enable_I <= {enable_I[1:0], 1'b1};
  end

  always @(I_int or CE_in or glblGSR) begin
  if (glblGSR)
    enable_clk = 3'b001;
  else if ((CE_TYPE_BIN == CE_TYPE_ASYNC) || ~I_int)
    enable_clk = {enable_clk[1:0], CE_in};
  end

  always @(I_int) begin
    if (MODE_BIN == MODE_PERFORMANCE) begin
      I_gen = I_int;
    end else if (I_int == 1'b1) begin
      HALF_PERIOD = HALF_PERIOD_NEXT;
      I_gen = 1'b1;
      #(HALF_PERIOD/2);
      I_gen = 1'b0;
      #(HALF_PERIOD/2);
      I_gen = 1'b1;
      #(HALF_PERIOD/2);
      I_gen = 1'b0;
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
    end else if (~glblGSR && ~I_int) begin
      enable_count = 1'b1; 
    end
  end

  always @(posedge I_int) begin
    if (glblGSR && (MODE_BIN == MODE_POWER)) begin
      if (clk_edge > 0) HALF_PERIOD_NEXT = ($time - clk_edge) / 2;
      clk_edge = $time;
    end
  end

// end behavioral model

`ifndef XIL_XECLIB
`ifdef XIL_TIMING

  wire i_en_n;
  wire i_en_p;

  assign i_en_n = IS_I_INVERTED_REG;
  assign i_en_p = ~IS_I_INVERTED_REG;

`endif

`ifdef XIL_TIMING
  specify
    (I => O1) = (0:0:0, 0:0:0);
    (I => O2) = (0:0:0, 0:0:0);
    (I => O3) = (0:0:0, 0:0:0);
    (I => O4) = (0:0:0, 0:0:0);
    $period (negedge I, 0:0:0, notifier);
    $period (posedge I, 0:0:0, notifier);
    $setuphold (negedge I, negedge CE, 0:0:0, 0:0:0, notifier, i_en_n, i_en_n, I_delay, CE_delay);
    $setuphold (negedge I, posedge CE, 0:0:0, 0:0:0, notifier, i_en_n, i_en_n, I_delay, CE_delay);
    $setuphold (posedge I, negedge CE, 0:0:0, 0:0:0, notifier, i_en_p, i_en_p, I_delay, CE_delay);
    $setuphold (posedge I, posedge CE, 0:0:0, 0:0:0, notifier, i_en_p, i_en_p, I_delay, CE_delay);
    $width (negedge CE, 0:0:0, 0, notifier);
    $width (posedge CE, 0:0:0, 0, notifier);
    specparam PATHPULSE$ = 0;
  endspecify
`endif
`endif
endmodule

`endcelldefine
