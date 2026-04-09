///////////////////////////////////////////////////////////////////////////////
//  Copyright (c) 1995/2018 Xilinx, Inc.
//  All Right Reserved.
///////////////////////////////////////////////////////////////////////////////
//   ____  ____
//  /   /\/   / 
// /___/  \  /     Vendor      : Xilinx 
// \   \   \/      Version     : 2019.1
//  \   \          Description : Xilinx Unified Simulation Library Component
//  /   /                        MBUFGCTRL
// /___/   /\      Filename    : MBUFGCTRL.v
// \   \  /  \ 
//  \___\/\___\                    
//                                 
///////////////////////////////////////////////////////////////////////////////
//  Revision:
//  07/27/17 - Initial
//  End Revision:
///////////////////////////////////////////////////////////////////////////////

`timescale 1 ps / 1 ps 

`celldefine

module MBUFGCTRL #(
`ifdef XIL_TIMING
  parameter LOC = "UNPLACED",  
`endif
  parameter CE_TYPE_CE0 = "SYNC",
  parameter CE_TYPE_CE1 = "SYNC",
  parameter integer INIT_OUT = 0,
  parameter [0:0] IS_CE0_INVERTED = 1'b0,
  parameter [0:0] IS_CE1_INVERTED = 1'b0,
  parameter [0:0] IS_I0_INVERTED = 1'b0,
  parameter [0:0] IS_I1_INVERTED = 1'b0,
  parameter [0:0] IS_IGNORE0_INVERTED = 1'b0,
  parameter [0:0] IS_IGNORE1_INVERTED = 1'b0,
  parameter [0:0] IS_S0_INVERTED = 1'b0,
  parameter [0:0] IS_S1_INVERTED = 1'b0,
  parameter MODE = "PERFORMANCE",
  parameter PRESELECT_I0 = "FALSE",
  parameter PRESELECT_I1 = "FALSE",
  parameter SIM_DEVICE = "VERSAL",
  parameter STARTUP_SYNC = "TRUE"
)(
  output O1,
  output O2,
  output O3,
  output O4,

  input CE0,
  input CE1,
  input I0,
  input I1,
  input IGNORE0,
  input IGNORE1,
  input S0,
  input S1
);
  
// define constants
  localparam MODULE_NAME = "MBUFGCTRL";

// Parameter encodings and registers
  localparam CE_TYPE_CE0_HARDSYNC = 1;
  localparam CE_TYPE_CE0_SYNC = 0;
  localparam CE_TYPE_CE1_HARDSYNC = 1;
  localparam CE_TYPE_CE1_SYNC = 0;
  localparam MODE_PERFORMANCE = 0;
  localparam MODE_POWER = 1;
  localparam PRESELECT_I0_FALSE = 0;
  localparam PRESELECT_I0_TRUE = 1;
  localparam PRESELECT_I1_FALSE = 0;
  localparam PRESELECT_I1_TRUE = 1;
  localparam SIM_DEVICE_VERSAL = 0;
  localparam SIM_DEVICE_VERSAL_ES1 = 1;
  localparam SIM_DEVICE_VERSAL_ES2 = 2;
  localparam STARTUP_SYNC_FALSE = 1;
  localparam STARTUP_SYNC_TRUE = 0;

  reg trig_attr;
// include dynamic registers - XILINX test only
`ifdef XIL_DR
  `include "MBUFGCTRL_dr.v"
`else
  reg [64:1] CE_TYPE_CE0_REG = CE_TYPE_CE0;
  reg [64:1] CE_TYPE_CE1_REG = CE_TYPE_CE1;
  reg [31:0] INIT_OUT_REG = INIT_OUT;
  reg [0:0] IS_CE0_INVERTED_REG = IS_CE0_INVERTED;
  reg [0:0] IS_CE1_INVERTED_REG = IS_CE1_INVERTED;
  reg [0:0] IS_I0_INVERTED_REG = IS_I0_INVERTED;
  reg [0:0] IS_I1_INVERTED_REG = IS_I1_INVERTED;
  reg [0:0] IS_IGNORE0_INVERTED_REG = IS_IGNORE0_INVERTED;
  reg [0:0] IS_IGNORE1_INVERTED_REG = IS_IGNORE1_INVERTED;
  reg [0:0] IS_S0_INVERTED_REG = IS_S0_INVERTED;
  reg [0:0] IS_S1_INVERTED_REG = IS_S1_INVERTED;
  reg [88:1] MODE_REG = MODE;
  reg [40:1] PRESELECT_I0_REG = PRESELECT_I0;
  reg [40:1] PRESELECT_I1_REG = PRESELECT_I1;
  reg [80:1] SIM_DEVICE_REG = SIM_DEVICE;
  reg [40:1] STARTUP_SYNC_REG = STARTUP_SYNC;
`endif

`ifdef XIL_XECLIB
  wire CE_TYPE_CE0_BIN;
  wire CE_TYPE_CE1_BIN;
  wire INIT_OUT_BIN;
  wire MODE_BIN;
  wire PRESELECT_I0_BIN;
  wire PRESELECT_I1_BIN;
  wire [1:0] SIM_DEVICE_BIN;
  wire STARTUP_SYNC_BIN;
`else
  reg CE_TYPE_CE0_BIN;
  reg CE_TYPE_CE1_BIN;
  reg INIT_OUT_BIN;
  reg MODE_BIN;
  reg PRESELECT_I0_BIN;
  reg PRESELECT_I1_BIN;
  reg [1:0] SIM_DEVICE_BIN;
  reg STARTUP_SYNC_BIN;
`endif

`ifdef XIL_XECLIB
reg glblGSR = 1'b0;
`else
  tri0 glblGSR = glbl.GSR;
`endif
  
  wire CE0_in;
  wire CE1_in;
  wire I0_in;
  wire I1_in;
  wire IGNORE0_in;
  wire IGNORE1_in;
  wire S0_in;
  wire S1_in;

`ifdef XIL_TIMING
  wire CE0_delay;
  wire CE1_delay;
  wire I0_delay;
  wire I1_delay;
  wire S0_delay;
  wire S1_delay;
`endif

`ifdef XIL_TIMING
  assign CE0_in = (CE0 !== 1'bz) && (CE0_delay ^ IS_CE0_INVERTED_REG); // rv 0
  assign CE1_in = (CE1 !== 1'bz) && (CE1_delay ^ IS_CE1_INVERTED_REG); // rv 0
  assign I0_in = I0_delay ^ IS_I0_INVERTED_REG;
  assign I1_in = I1_delay ^ IS_I1_INVERTED_REG;
  assign S0_in = (S0 !== 1'bz) && (S0_delay ^ IS_S0_INVERTED_REG); // rv 0
  assign S1_in = (S1 !== 1'bz) && (S1_delay ^ IS_S1_INVERTED_REG); // rv 0
`else
  assign CE0_in = (CE0 !== 1'bz) && (CE0 ^ IS_CE0_INVERTED_REG); // rv 0
  assign CE1_in = (CE1 !== 1'bz) && (CE1 ^ IS_CE1_INVERTED_REG); // rv 0
  assign I0_in = I0 ^ IS_I0_INVERTED_REG;
  assign I1_in = I1 ^ IS_I1_INVERTED_REG;
  assign S0_in = (S0 !== 1'bz) && (S0 ^ IS_S0_INVERTED_REG); // rv 0
  assign S1_in = (S1 !== 1'bz) && (S1 ^ IS_S1_INVERTED_REG); // rv 0
`endif

  assign IGNORE0_in = (IGNORE0 !== 1'bz) && (IGNORE0 ^ IS_IGNORE0_INVERTED_REG); // rv 0
  assign IGNORE1_in = (IGNORE1 !== 1'bz) && (IGNORE1 ^ IS_IGNORE1_INVERTED_REG); // rv 0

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
  assign CE_TYPE_CE0_BIN =
      (CE_TYPE_CE0_REG == "SYNC") ? CE_TYPE_CE0_SYNC :
      (CE_TYPE_CE0_REG == "HARDSYNC") ? CE_TYPE_CE0_HARDSYNC :
       CE_TYPE_CE0_SYNC;
  
  assign CE_TYPE_CE1_BIN =
      (CE_TYPE_CE1_REG == "SYNC") ? CE_TYPE_CE1_SYNC :
      (CE_TYPE_CE1_REG == "HARDSYNC") ? CE_TYPE_CE1_HARDSYNC :
       CE_TYPE_CE1_SYNC;
  
  assign INIT_OUT_BIN = INIT_OUT_REG[0];

  assign MODE_BIN =
      (MODE_REG == "PERFORMANCE") ? MODE_PERFORMANCE :
      (MODE_REG == "POWER") ? MODE_POWER :
       MODE_PERFORMANCE;

  assign PRESELECT_I0_BIN =
    (PRESELECT_I0_REG == "FALSE") ? PRESELECT_I0_FALSE :
    (PRESELECT_I0_REG == "TRUE")  ? PRESELECT_I0_TRUE  :
    PRESELECT_I0_FALSE;

  assign PRESELECT_I1_BIN =
    (PRESELECT_I1_REG == "FALSE") ? PRESELECT_I1_FALSE :
    (PRESELECT_I1_REG == "TRUE")  ? PRESELECT_I1_TRUE  :
    PRESELECT_I1_FALSE;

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
  CE_TYPE_CE0_BIN =
      (CE_TYPE_CE0_REG == "SYNC") ? CE_TYPE_CE0_SYNC :
      (CE_TYPE_CE0_REG == "HARDSYNC") ? CE_TYPE_CE0_HARDSYNC :
       CE_TYPE_CE0_SYNC;
  
  CE_TYPE_CE1_BIN =
      (CE_TYPE_CE1_REG == "SYNC") ? CE_TYPE_CE1_SYNC :
      (CE_TYPE_CE1_REG == "HARDSYNC") ? CE_TYPE_CE1_HARDSYNC :
       CE_TYPE_CE1_SYNC;
  
  INIT_OUT_BIN = INIT_OUT_REG[0];

  MODE_BIN =
      (MODE_REG == "PERFORMANCE") ? MODE_PERFORMANCE :
      (MODE_REG == "POWER") ? MODE_POWER :
       MODE_PERFORMANCE;

  PRESELECT_I0_BIN =
      (PRESELECT_I0_REG == "FALSE") ? PRESELECT_I0_FALSE :
      (PRESELECT_I0_REG == "TRUE")  ? PRESELECT_I0_TRUE  :
       PRESELECT_I0_FALSE;

  PRESELECT_I1_BIN =
      (PRESELECT_I1_REG == "FALSE") ? PRESELECT_I1_FALSE :
      (PRESELECT_I1_REG == "TRUE")  ? PRESELECT_I1_TRUE  :
       PRESELECT_I1_FALSE;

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
        ((CE_TYPE_CE0_REG != "SYNC") &&
         (CE_TYPE_CE0_REG != "HARDSYNC"))) begin
      $display("Error: [Unisim %s-101] CE_TYPE_CE0 attribute is set to %s.  Legal values for this attribute are SYNC or HARDSYNC. Instance: %m", MODULE_NAME, CE_TYPE_CE0_REG);
      attr_err = 1'b1;
    end
    
    if ((attr_test == 1'b1) ||
        ((CE_TYPE_CE1_REG != "SYNC") &&
         (CE_TYPE_CE1_REG != "HARDSYNC"))) begin
      $display("Error: [Unisim %s-102] CE_TYPE_CE1 attribute is set to %s.  Legal values for this attribute are SYNC or HARDSYNC. Instance: %m", MODULE_NAME, CE_TYPE_CE1_REG);
      attr_err = 1'b1;
    end
    
    if ((attr_test == 1'b1) ||
        ((INIT_OUT_REG != 0) &&
         (INIT_OUT_REG != 1))) begin
      $display("Error: [Unisim %s-104] INIT_OUT attribute is set to %d.  Legal values for this attribute are 0 or 1. Instance: %m", MODULE_NAME, INIT_OUT_REG);
      attr_err = 1'b1;
    end
    
  if ((attr_test == 1'b1) ||
      ((MODE_REG != "PERFORMANCE") &&
       (MODE_REG != "POWER"))) begin
      $display("Error: [Unisim %s-113] MODE attribute is set to %s.  Legal values for this attribute are PERFORMANCE or POWER. Instance: %m", MODULE_NAME, MODE_REG);
    attr_err = 1'b1;
  end
  
    if ((attr_test == 1'b1) ||
        ((PRESELECT_I0_REG != "FALSE") &&
         (PRESELECT_I0_REG != "TRUE"))) begin
      $display("Error: [Unisim %s-114] PRESELECT_I0 attribute is set to %s.  Legal values for this attribute are FALSE or TRUE. Instance: %m", MODULE_NAME, PRESELECT_I0_REG);
      attr_err = 1'b1;
    end
    
    if ((attr_test == 1'b1) ||
        ((PRESELECT_I1_REG != "FALSE") &&
         (PRESELECT_I1_REG != "TRUE"))) begin
      $display("Error: [Unisim %s-115] PRESELECT_I1 attribute is set to %s.  Legal values for this attribute are FALSE or TRUE. Instance: %m", MODULE_NAME, PRESELECT_I1_REG);
      attr_err = 1'b1;
    end
    
    if ((attr_test == 1'b1) ||
        ((SIM_DEVICE_REG != "VERSAL") &&
         (SIM_DEVICE_REG != "VERSAL_ES1") &&
         (SIM_DEVICE_REG != "VERSAL_ES2"))) begin
      $display("Error: [Unisim %s-116] SIM_DEVICE attribute is set to %s.  Legal values for this attribute are VERSAL, VERSAL_ES1 or VERSAL_ES2. Instance: %m", MODULE_NAME, SIM_DEVICE_REG);
      attr_err = 1'b1;
    end

    if ((attr_test == 1'b1) ||
        ((STARTUP_SYNC_REG != "TRUE") &&
         (STARTUP_SYNC_REG != "FALSE"))) begin
      $display("Error: [Unisim %s-117] STARTUP_SYNC attribute is set to %s.  Legal values for this attribute are TRUE or FALSE. Instance: %m", MODULE_NAME, STARTUP_SYNC_REG);
      attr_err = 1'b1;
    end
    
  if (attr_err == 1'b1) #1 $finish;
  end
`endif

`ifdef XIL_TIMING
  reg notifier;
`endif

// begin behavioral model

`ifndef XIL_XECLIB
  always @ (trig_attr) begin
    #1;

// *** both preselects can not be 1 simultaneously.
   if ((PRESELECT_I0_REG == "TRUE") && (PRESELECT_I1_REG == "TRUE")) begin
      $display("Error : [Unisim %s-1] The attributes PRESELECT_I0 and PRESELECT_I1 should not be set to TRUE simultaneously. Instance: %m", MODULE_NAME);
      attr_err = 1'b1;
   end

  if (attr_err == 1'b1) #1 $finish;
  end
`endif

  reg q0;
  reg q1;
  reg q0_enable;
  reg q1_enable;
  wire I0_int;
  wire I1_int;
  reg I0_gen;
  reg I1_gen;
  reg O1_out;
  reg O2_out;
  reg O3_out;
  reg O4_out;
  reg [2:0] count0;
  reg [2:0] count1;
  reg [2:0] enable_I0;
  reg [2:0] enable_I1;
  time clk_edge_0;
  time clk_edge_1;
  reg first_edge_0;
  reg first_edge_1;
  integer HALF_PERIOD_0=625, HALF_PERIOD_1=625;

  assign O1 = O1_out; 
  assign O2 = O2_out; 
  assign O3 = O3_out; 
  assign O4 = O4_out; 

  wire I0t;
  wire I1t;
  
`ifndef XIL_XECLIB
  initial begin
  q0=1'b0;
  q1=1'b0;
  q0_enable=1'b0;
  q1_enable=1'b0;
  I0_gen=1'b0;
  I1_gen=1'b0;
  O1_out=1'b0;
  O2_out=1'b0;
  O3_out=1'b0;
  O4_out=1'b0;
  count0=3'b000;
  count1=3'b000;
  enable_I0=3'b000;
  enable_I1=3'b000;
  clk_edge_0=0;
  clk_edge_1=0;
  first_edge_0=1'b0;
  first_edge_1=1'b0;
  end
`endif

// *** Start here
  assign I0t = INIT_OUT_BIN ^ I0_int;
  assign I1t = INIT_OUT_BIN ^ I1_int;

  assign I0_int = I0_in && ((STARTUP_SYNC_BIN == STARTUP_SYNC_FALSE) || enable_I0[2]);

  assign I1_int = I1_in && ((STARTUP_SYNC_BIN == STARTUP_SYNC_FALSE) || enable_I1[2]);

  always @(posedge I0_in or glblGSR) begin
    if (glblGSR || (STARTUP_SYNC_BIN == STARTUP_SYNC_FALSE)) begin
      enable_I0 <= 3'b000;
    end else if (I0_in == 1'b1) begin
      enable_I0 <= {enable_I0[1:0], 1'b1};
    end
  end

  always @(posedge I1_in or glblGSR) begin
    if (glblGSR || (STARTUP_SYNC_BIN == STARTUP_SYNC_FALSE)) begin
      enable_I1 <= 3'b000;
    end else if (I1_in == 1'b1) begin
      enable_I1 <= {enable_I1[1:0], 1'b1};
    end
  end

// *** Input enable for i0
  always @(*) begin
    if (glblGSR !== 1'b0) begin
      if (PRESELECT_I0_BIN && ~PRESELECT_I1_BIN) begin
        q0_enable <= 1'b1;
      end else if (~PRESELECT_I0_BIN && PRESELECT_I1_BIN) begin
        q0_enable <= 1'b0;
      end else if (~PRESELECT_I0_BIN && ~PRESELECT_I1_BIN) begin
        q0_enable <= 1'bx;
      end
    end else if ((I0t == 1) || (IGNORE0_in == 1)) begin
      if (S0_in && (~S1_in || (S1_in && PRESELECT_I0_BIN && ~PRESELECT_I1_BIN))) begin
        q0_enable <= 1'b1;
      end else if (~S0_in) begin
        q0_enable <= 1'b0;
      end
    end
  end

// *** Output q0 for i0
  always @(*) begin
    if (glblGSR !== 1'b0) begin
      q0 <= (q0_enable === 1'b1);
    end else if ((I0t == 0) || (IGNORE0_in == 1)) begin
      q0 <= (CE0_in && q0_enable);
    end
  end

// *** Input enable for i1
  always @(*) begin
    if (glblGSR !== 1'b0) begin
      if (PRESELECT_I1_BIN && ~PRESELECT_I0_BIN) begin
        q1_enable <= 1'b1;
      end else if (~PRESELECT_I1_BIN && PRESELECT_I0_BIN) begin
        q1_enable <= 1'b0;
      end else if (~PRESELECT_I1_BIN && ~PRESELECT_I0_BIN) begin
        q1_enable <= 1'bx;
      end
    end else if ((I1t == 1) || (IGNORE1_in == 1)) begin
      if (S1_in && (~S0_in || (S0_in && PRESELECT_I1_BIN && ~PRESELECT_I0_BIN))) begin
        q1_enable <= 1'b1;
      end else if (~S1_in) begin
        q1_enable <= 1'b0;
      end
    end
  end

// *** Output q1 for i1
  always @(*) begin
    if (glblGSR !== 1'b0) begin
      q1 <= (q1_enable === 1'b1);
    end else if ((I1t == 0) || (IGNORE1_in == 1)) begin
      q1 <= (CE1_in && q1_enable);
    end
  end

  always @(q0 or q1 or I0_gen or I1_gen or INIT_OUT_BIN) begin 
    case ({q1, q0})
      2'b00: O1_out = INIT_OUT_BIN;
      2'b01: O1_out = I0_gen;
      2'b10: O1_out = I1_gen; 
      default: O1_out = 1'bx;
    endcase
  end

  always @(q0 or q1 or count0[0] or count1[0] or INIT_OUT_BIN) begin 
    case ({q1, q0})
      2'b01: O2_out = count0[0];
      2'b10: O2_out = count1[0]; 
      2'b00: O2_out = INIT_OUT_BIN;
      default: O2_out = 1'bx;
    endcase
  end

  always @(q0 or q1 or count0[1] or count1[1] or INIT_OUT_BIN) begin 
    case ({q1, q0})
      2'b01: O3_out = count0[1];
      2'b10: O3_out = count1[1]; 
      2'b00: O3_out = INIT_OUT_BIN;
      default: O3_out = 1'bx;
    endcase
  end

  always @(q0 or q1 or count0[2] or count1[2] or INIT_OUT_BIN) begin 
    case ({q1, q0})
      2'b01: O4_out = count0[2];
      2'b10: O4_out = count1[2]; 
      2'b00: O4_out = INIT_OUT_BIN;
      default: O4_out = 1'bx;
    endcase
  end

  always @(I0_int) begin
    if (glblGSR || (q0_enable !== 1'b1)) begin
      I0_gen = 1'b0;
    end else if (MODE_BIN == MODE_PERFORMANCE) begin
      I0_gen = I0_int;
    end else if (I0_int == 1'b1) begin
      I0_gen = 1'b1;
      #(HALF_PERIOD_0);
      I0_gen = 1'b0;
      #(HALF_PERIOD_0);
      I0_gen = 1'b1;
      #(HALF_PERIOD_0);
      I0_gen = 1'b0;
    end
  end

  always @(I1_int) begin
    if (glblGSR || (q1_enable !== 1'b1)) begin
      I1_gen = 1'b0;
    end else if (MODE_BIN == MODE_PERFORMANCE) begin
      I1_gen = I1_int;
    end else if (I1_int == 1'b1) begin
      I1_gen = 1'b1;
      #(HALF_PERIOD_1);
      I1_gen = 1'b0;
      #(HALF_PERIOD_1);
      I1_gen = 1'b1;
      #(HALF_PERIOD_1);
      I1_gen = 1'b0;
    end
  end

  always @(posedge I0_gen) begin
    if (q0_enable) count0 = count0 - 1;
    else count0 = 3'b000;
  end

  always @(posedge I1_gen) begin
    if (q1_enable) count1 = count1 - 1;
    else count1 = 3'b000;
  end

  always @(posedge I0_int) begin
    if (MODE_BIN == MODE_POWER) begin
      if (clk_edge_0 > 0) HALF_PERIOD_0 = ($time - clk_edge_0) / 4;
      clk_edge_0 = $time;
    end
  end

  always @(posedge I1_int) begin
    if (MODE_BIN == MODE_POWER) begin
      if (clk_edge_1 > 0) HALF_PERIOD_1 = ($time - clk_edge_1) / 4;
      clk_edge_1 = $time;
    end
  end

// end behavioral model

`ifndef XIL_XECLIB
`ifdef XIL_TIMING
  
  wire i0_en_n;
  wire i0_en_p;
  wire i1_en_n;
  wire i1_en_p;
  
  assign i0_en_n =  IS_I0_INVERTED_REG;
  assign i0_en_p = ~IS_I0_INVERTED_REG;
  assign i1_en_n =  IS_I1_INVERTED_REG;
  assign i1_en_p = ~IS_I1_INVERTED_REG;

`endif

  specify
    (CE0 => O1) = (0:0:0, 0:0:0);
    (CE0 => O2) = (0:0:0, 0:0:0);
    (CE0 => O3) = (0:0:0, 0:0:0);
    (CE0 => O4) = (0:0:0, 0:0:0);
    (CE1 => O1) = (0:0:0, 0:0:0);
    (CE1 => O2) = (0:0:0, 0:0:0);
    (CE1 => O3) = (0:0:0, 0:0:0);
    (CE1 => O4) = (0:0:0, 0:0:0);
    (I0 => O1) = (100:100:100, 100:100:100);
    (I0 => O2) = (100:100:100, 100:100:100);
    (I0 => O3) = (100:100:100, 100:100:100);
    (I0 => O4) = (100:100:100, 100:100:100);
    (I1 => O1) = (100:100:100, 100:100:100);
    (I1 => O2) = (100:100:100, 100:100:100);
    (I1 => O3) = (100:100:100, 100:100:100);
    (I1 => O4) = (100:100:100, 100:100:100);
`ifdef XIL_TIMING
    $period (negedge I0, 0:0:0, notifier);
    $period (negedge I1, 0:0:0, notifier);
    $period (posedge I0, 0:0:0, notifier);
    $period (posedge I1, 0:0:0, notifier);
    $setuphold (negedge I0, negedge CE0, 0:0:0, 0:0:0, notifier, i0_en_n, i0_en_n, I0_delay, CE0_delay);
    $setuphold (negedge I0, negedge S0, 0:0:0, 0:0:0, notifier, i0_en_n, i0_en_n, I0_delay, S0_delay);
    $setuphold (negedge I0, posedge CE0, 0:0:0, 0:0:0, notifier, i0_en_n, i0_en_n, I0_delay, CE0_delay);
    $setuphold (negedge I0, posedge S0, 0:0:0, 0:0:0, notifier, i0_en_n, i0_en_n, I0_delay, S0_delay);
    $setuphold (negedge I1, negedge CE1, 0:0:0, 0:0:0, notifier, i1_en_n, i1_en_n, I1_delay, CE1_delay);
    $setuphold (negedge I1, negedge S1, 0:0:0, 0:0:0, notifier, i1_en_n, i1_en_n, I1_delay, S1_delay);
    $setuphold (negedge I1, posedge CE1, 0:0:0, 0:0:0, notifier, i1_en_n, i1_en_n, I1_delay, CE1_delay);
    $setuphold (negedge I1, posedge S1, 0:0:0, 0:0:0, notifier, i1_en_n, i1_en_n, I1_delay, S1_delay);
    $setuphold (posedge I0, negedge CE0, 0:0:0, 0:0:0, notifier, i0_en_p, i0_en_p, I0_delay, CE0_delay);
    $setuphold (posedge I0, negedge S0, 0:0:0, 0:0:0, notifier, i0_en_p, i0_en_p, I0_delay, S0_delay);
    $setuphold (posedge I0, posedge CE0, 0:0:0, 0:0:0, notifier, i0_en_p, i0_en_p, I0_delay, CE0_delay);
    $setuphold (posedge I0, posedge S0, 0:0:0, 0:0:0, notifier, i0_en_p, i0_en_p, I0_delay, S0_delay);
    $setuphold (posedge I1, negedge CE1, 0:0:0, 0:0:0, notifier, i1_en_p, i1_en_p, I1_delay, CE1_delay);
    $setuphold (posedge I1, negedge S1, 0:0:0, 0:0:0, notifier, i1_en_p, i1_en_p, I1_delay, S1_delay);
    $setuphold (posedge I1, posedge CE1, 0:0:0, 0:0:0, notifier, i1_en_p, i1_en_p, I1_delay, CE1_delay);
    $setuphold (posedge I1, posedge S1, 0:0:0, 0:0:0, notifier, i1_en_p, i1_en_p, I1_delay, S1_delay);
`endif
    specparam PATHPULSE$ = 0;
  endspecify
`endif
endmodule

`endcelldefine
