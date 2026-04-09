///////////////////////////////////////////////////////////////////////////////
//  Copyright (c) 1995/2019 Xilinx, Inc.
//  All Right Reserved.
///////////////////////////////////////////////////////////////////////////////
//   ____  ____
//  /   /\/   /
// /___/  \  /     Vendor      : Xilinx
// \   \   \/      Version     : 2019.1
//  \   \          Description : Xilinx Unified Simulation Library Component
//  /   /                        Digital Phase-Locked Loop (PLL)
// /___/   /\      Filename    : XPLL.v
// \   \  /  \
//  \___\/\___\
//
///////////////////////////////////////////////////////////////////////////////
//  Revision:
//  10/10/2016 - Initial from E4.
//  End Revision:
///////////////////////////////////////////////////////////////////////////////

`timescale 1 ps / 1 ps

`celldefine

module XPLL #(
`ifdef XIL_TIMING
  parameter LOC = "UNPLACED",
  parameter real CLKIN_FREQ_MAX = 1230.000,
  parameter real CLKIN_FREQ_MIN = 100.000,
  parameter real CLKPFD_FREQ_MAX = 667.500,
  parameter real CLKPFD_FREQ_MIN = 100.000,
  parameter real VCOCLK_FREQ_MAX = 4320.000,
  parameter real VCOCLK_FREQ_MIN = 2160.000,
`endif
  parameter integer CLKFBOUT_MULT = 42,
  parameter real CLKFBOUT_PHASE = 0.000,
  parameter real CLKIN_PERIOD = 0.000,
  parameter integer CLKOUT0_DIVIDE = 2,
  parameter real CLKOUT0_DUTY_CYCLE = 0.500,
  parameter real CLKOUT0_PHASE = 0.000,
  parameter [1:0] CLKOUT0_PHASE_CTRL = 2'b00,
  parameter integer CLKOUT1_DIVIDE = 2,
  parameter real CLKOUT1_DUTY_CYCLE = 0.500,
  parameter real CLKOUT1_PHASE = 0.000,
  parameter [1:0] CLKOUT1_PHASE_CTRL = 2'b00,
  parameter integer CLKOUT2_DIVIDE = 2,
  parameter real CLKOUT2_DUTY_CYCLE = 0.500,
  parameter real CLKOUT2_PHASE = 0.000,
  parameter [1:0] CLKOUT2_PHASE_CTRL = 2'b00,
  parameter integer CLKOUT3_DIVIDE = 2,
  parameter real CLKOUT3_DUTY_CYCLE = 0.500,
  parameter real CLKOUT3_PHASE = 0.000,
  parameter [1:0] CLKOUT3_PHASE_CTRL = 2'b00,
  parameter CLKOUTPHY_DIVIDE = "DIV8",
  parameter integer DESKEW_DELAY1 = 0,
  parameter integer DESKEW_DELAY2 = 0,
  parameter DESKEW_DELAY_EN1 = "FALSE",
  parameter DESKEW_DELAY_EN2 = "FALSE",
  parameter DESKEW_DELAY_PATH1 = "FALSE",
  parameter DESKEW_DELAY_PATH2 = "FALSE",
  parameter integer DIVCLK_DIVIDE = 1,
  parameter [0:0] IS_CLKIN_INVERTED = 1'b0,
  parameter [0:0] IS_PSEN_INVERTED = 1'b0,
  parameter [0:0] IS_PSINCDEC_INVERTED = 1'b0,
  parameter [0:0] IS_PWRDWN_INVERTED = 1'b0,
  parameter [0:0] IS_RST_INVERTED = 1'b0,
  parameter real REF_JITTER = 0.010
)(
  output CLKOUT0,
  output CLKOUT1,
  output CLKOUT2,
  output CLKOUT3,
  output CLKOUTPHY,
  output [15:0] DO,
  output DRDY,
  output LOCKED,
  output LOCKED1_DESKEW,
  output LOCKED2_DESKEW,
  output LOCKED_FB,
  output PSDONE,
  output [15:0] RIU_RD_DATA,
  output RIU_VALID,

  input CLKFB1_DESKEW,
  input CLKFB2_DESKEW,
  input CLKIN,
  input CLKIN1_DESKEW,
  input CLKIN2_DESKEW,
  input CLKOUTPHYEN,
  input [6:0] DADDR,
  input DCLK,
  input DEN,
  input [15:0] DI,
  input DWE,
  input PSCLK,
  input PSEN,
  input PSINCDEC,
  input PWRDWN,
  input [7:0] RIU_ADDR,
  input RIU_CLK,
  input RIU_NIBBLE_SEL,
  input [15:0] RIU_WR_DATA,
  input RIU_WR_EN,
  input RST
);

`ifndef XIL_TIMING
  localparam real CLKIN_FREQ_MAX = 1230.000;
  localparam real CLKIN_FREQ_MIN = 100.000;
  localparam real CLKPFD_FREQ_MAX = 667.500;
  localparam real CLKPFD_FREQ_MIN = 100.000;
  localparam real VCOCLK_FREQ_MAX = 4320.000;
  localparam real VCOCLK_FREQ_MIN = 2160.000;
`endif

// define constants
  localparam MODULE_NAME = "XPLL";

// Parameter encodings and registers
  localparam CLKOUTPHY_DIVIDE_DIV1  = 3'd0;
  localparam CLKOUTPHY_DIVIDE_DIV2  = 3'd1;
  localparam CLKOUTPHY_DIVIDE_DIV4  = 3'd2;
  localparam CLKOUTPHY_DIVIDE_DIV8  = 3'd3;
  localparam CLKOUTPHY_DIVIDE_DIV16 = 3'd4;
  localparam DESKEW_DELAY_EN1_FALSE = 0;
  localparam DESKEW_DELAY_EN1_TRUE = 1;
  localparam DESKEW_DELAY_EN2_FALSE = 0;
  localparam DESKEW_DELAY_EN2_TRUE = 1;
  localparam DESKEW_DELAY_PATH1_FALSE = 0;
  localparam DESKEW_DELAY_PATH1_TRUE = 1;
  localparam DESKEW_DELAY_PATH2_FALSE = 0;
  localparam DESKEW_DELAY_PATH2_TRUE = 1;
  //localparam BANDWIDTH_HIGH = 0; 
  //localparam BANDWIDTH_LOW = 1;
  //localparam BANDWIDTH_OPTIMIZED = 2;

  reg trig_attr;
// include dynamic registers - XILINX test only
`ifdef XIL_DR
  `include "XPLL_dr.v"
`else
  reg [31:0] CLKFBOUT_MULT_REG = CLKFBOUT_MULT;
  real CLKFBOUT_PHASE_REG = CLKFBOUT_PHASE;
  real CLKIN_FREQ_MAX_REG = CLKIN_FREQ_MAX;
  real CLKIN_FREQ_MIN_REG = CLKIN_FREQ_MIN;
  real CLKIN_PERIOD_REG = CLKIN_PERIOD;
  reg [31:0] CLKOUT0_DIVIDE_REG = CLKOUT0_DIVIDE;
  real CLKOUT0_DUTY_CYCLE_REG = CLKOUT0_DUTY_CYCLE;
  real CLKOUT0_PHASE_REG = CLKOUT0_PHASE;
  reg [1:0] CLKOUT0_PHASE_CTRL_REG = CLKOUT0_PHASE_CTRL;
  reg [31:0] CLKOUT1_DIVIDE_REG = CLKOUT1_DIVIDE;
  real CLKOUT1_DUTY_CYCLE_REG = CLKOUT1_DUTY_CYCLE;
  real CLKOUT1_PHASE_REG = CLKOUT1_PHASE;
  reg [1:0] CLKOUT1_PHASE_CTRL_REG = CLKOUT1_PHASE_CTRL;
  reg [31:0] CLKOUT2_DIVIDE_REG = CLKOUT2_DIVIDE;
  real CLKOUT2_DUTY_CYCLE_REG = CLKOUT2_DUTY_CYCLE;
  real CLKOUT2_PHASE_REG = CLKOUT2_PHASE;
  reg [1:0] CLKOUT2_PHASE_CTRL_REG = CLKOUT2_PHASE_CTRL;
  reg [31:0] CLKOUT3_DIVIDE_REG = CLKOUT3_DIVIDE;
  real CLKOUT3_DUTY_CYCLE_REG = CLKOUT3_DUTY_CYCLE;
  real CLKOUT3_PHASE_REG = CLKOUT3_PHASE;
  reg [1:0] CLKOUT3_PHASE_CTRL_REG = CLKOUT3_PHASE_CTRL;
  reg [40:1] CLKOUTPHY_DIVIDE_REG = CLKOUTPHY_DIVIDE;
  real CLKPFD_FREQ_MAX_REG = CLKPFD_FREQ_MAX;
  real CLKPFD_FREQ_MIN_REG = CLKPFD_FREQ_MIN;
  reg [31:0] DESKEW_DELAY1_REG = DESKEW_DELAY1;
  reg [31:0] DESKEW_DELAY2_REG = DESKEW_DELAY2;
  reg [40:1] DESKEW_DELAY_EN1_REG = DESKEW_DELAY_EN1;
  reg [40:1] DESKEW_DELAY_EN2_REG = DESKEW_DELAY_EN2;
  reg [40:1] DESKEW_DELAY_PATH1_REG = DESKEW_DELAY_PATH1;
  reg [40:1] DESKEW_DELAY_PATH2_REG = DESKEW_DELAY_PATH2;
  reg [31:0] DIVCLK_DIVIDE_REG = DIVCLK_DIVIDE;
  reg [0:0] IS_CLKIN_INVERTED_REG = IS_CLKIN_INVERTED;
  reg [0:0] IS_PSEN_INVERTED_REG = IS_PSEN_INVERTED;
  reg [0:0] IS_PSINCDEC_INVERTED_REG = IS_PSINCDEC_INVERTED;
  reg [0:0] IS_PWRDWN_INVERTED_REG = IS_PWRDWN_INVERTED;
  reg [0:0] IS_RST_INVERTED_REG = IS_RST_INVERTED;
  real REF_JITTER_REG = REF_JITTER;
  real VCOCLK_FREQ_MAX_REG = VCOCLK_FREQ_MAX;
  real VCOCLK_FREQ_MIN_REG = VCOCLK_FREQ_MIN;
`endif

`ifdef XIL_XECLIB
  wire [5:0] CLKFBOUT_MULT_BIN;
  wire [63:0] CLKFBOUT_PHASE_BIN;
  wire [63:0] CLKIN_FREQ_MAX_BIN;
  wire [63:0] CLKIN_FREQ_MIN_BIN;
  wire [63:0] CLKIN_PERIOD_BIN;
  wire [7:0] CLKOUT0_DIVIDE_BIN;
  wire [63:0] CLKOUT0_DUTY_CYCLE_BIN;
  wire [63:0] CLKOUT0_PHASE_BIN;
  wire [7:0] CLKOUT1_DIVIDE_BIN;
  wire [63:0] CLKOUT1_DUTY_CYCLE_BIN;
  wire [63:0] CLKOUT1_PHASE_BIN;
  wire [7:0] CLKOUT2_DIVIDE_BIN;
  wire [63:0] CLKOUT2_DUTY_CYCLE_BIN;
  wire [63:0] CLKOUT2_PHASE_BIN;
  wire [7:0] CLKOUT3_DIVIDE_BIN;
  wire [63:0] CLKOUT3_DUTY_CYCLE_BIN;
  wire [63:0] CLKOUT3_PHASE_BIN;
  wire [2:0] CLKOUTPHY_DIVIDE_BIN;
  wire [63:0] CLKPFD_FREQ_MAX_BIN;
  wire [63:0] CLKPFD_FREQ_MIN_BIN;
  wire [5:0] DESKEW_DELAY1_BIN;
  wire [5:0] DESKEW_DELAY2_BIN;
  wire DESKEW_DELAY_EN1_BIN;
  wire DESKEW_DELAY_EN2_BIN;
  wire DESKEW_DELAY_PATH1_BIN;
  wire DESKEW_DELAY_PATH2_BIN;
  wire [3:0] DIVCLK_DIVIDE_BIN;
  wire [63:0] REF_JITTER_BIN;
  wire [63:0] VCOCLK_FREQ_MAX_BIN;
  wire [63:0] VCOCLK_FREQ_MIN_BIN;
`else
  reg [5:0] CLKFBOUT_MULT_BIN;
  reg [63:0] CLKFBOUT_PHASE_BIN;
  reg [63:0] CLKIN_FREQ_MAX_BIN;
  reg [63:0] CLKIN_FREQ_MIN_BIN;
  reg [63:0] CLKIN_PERIOD_BIN;
  reg [7:0] CLKOUT0_DIVIDE_BIN;
  reg [63:0] CLKOUT0_DUTY_CYCLE_BIN;
  reg [63:0] CLKOUT0_PHASE_BIN;
  reg [7:0] CLKOUT1_DIVIDE_BIN;
  reg [63:0] CLKOUT1_DUTY_CYCLE_BIN;
  reg [63:0] CLKOUT1_PHASE_BIN;
  reg [7:0] CLKOUT2_DIVIDE_BIN;
  reg [63:0] CLKOUT2_DUTY_CYCLE_BIN;
  reg [63:0] CLKOUT2_PHASE_BIN;
  reg [7:0] CLKOUT3_DIVIDE_BIN;
  reg [63:0] CLKOUT3_DUTY_CYCLE_BIN;
  reg [63:0] CLKOUT3_PHASE_BIN;
  reg [2:0] CLKOUTPHY_DIVIDE_BIN;
  reg [63:0] CLKPFD_FREQ_MAX_BIN;
  reg [63:0] CLKPFD_FREQ_MIN_BIN;
  reg [5:0] DESKEW_DELAY1_BIN;
  reg [5:0] DESKEW_DELAY2_BIN;
  reg DESKEW_DELAY_EN1_BIN;
  reg DESKEW_DELAY_EN2_BIN;
  reg DESKEW_DELAY_PATH1_BIN;
  reg DESKEW_DELAY_PATH2_BIN;
  reg [3:0] DIVCLK_DIVIDE_BIN;
  reg [63:0] REF_JITTER_BIN;
  reg [63:0] VCOCLK_FREQ_MAX_BIN;
  reg [63:0] VCOCLK_FREQ_MIN_BIN;
`endif

`ifdef XIL_XECLIB
  reg glblGSR = 1'b0;
`else
  tri0 glblGSR = glbl.GSR;
`endif

  wire CLKFB1_DESKEW_in;
  wire CLKFB2_DESKEW_in;
  wire CLKIN1_DESKEW_in;
  wire CLKIN2_DESKEW_in;
  wire CLKIN_in;
  wire CLKOUTPHYEN_in;
  wire DCLK_in;
  wire DEN_in;
  wire DWE_in;
  wire PSCLK_in;
  wire PSEN_in;
  wire PSINCDEC_in;
  wire PWRDWN_in;
  wire RIU_CLK_in;
  wire RIU_NIBBLE_SEL_in;
  wire RIU_WR_EN_in;
  wire RST_in;
  wire [15:0] DI_in;
  wire [15:0] RIU_WR_DATA_in;
  wire [6:0] DADDR_in;
  wire [7:0] RIU_ADDR_in;

`ifdef XIL_TIMING
  wire DCLK_delay;
  wire DEN_delay;
  wire DWE_delay;
  wire PSCLK_delay;
  wire PSEN_delay;
  wire PSINCDEC_delay;
  wire RIU_CLK_delay;
  wire RIU_NIBBLE_SEL_delay;
  wire RIU_WR_EN_delay;
  wire [15:0] DI_delay;
  wire [15:0] RIU_WR_DATA_delay;
  wire [6:0] DADDR_delay;
  wire [7:0] RIU_ADDR_delay;
`endif

`ifdef XIL_TIMING
  assign DADDR_in = DADDR_delay;
  assign DCLK_in = DCLK_delay;
  assign DEN_in = DEN_delay;
  assign DI_in = DI_delay;
  assign DWE_in = DWE_delay;
  assign PSCLK_in = (PSCLK !== 1'bz) && PSCLK_delay; // rv 0
  assign PSEN_in = (PSEN !== 1'bz) && (PSEN_delay ^ IS_PSEN_INVERTED_REG); // rv 0
  assign PSINCDEC_in = (PSINCDEC !== 1'bz) && (PSINCDEC_delay ^ IS_PSINCDEC_INVERTED_REG); // rv 0
  assign RIU_ADDR_in = RIU_ADDR_delay;
  assign RIU_CLK_in = RIU_CLK_delay;
  assign RIU_NIBBLE_SEL_in = RIU_NIBBLE_SEL_delay;
  assign RIU_WR_DATA_in = RIU_WR_DATA_delay;
  assign RIU_WR_EN_in = RIU_WR_EN_delay;
`else
  assign DADDR_in = DADDR;
  assign DCLK_in = DCLK;
  assign DEN_in = DEN;
  assign DI_in = DI;
  assign DWE_in = DWE;
  assign PSCLK_in = (PSCLK !== 1'bz) && PSCLK; // rv 0
  assign PSEN_in = (PSEN !== 1'bz) && (PSEN ^ IS_PSEN_INVERTED_REG); // rv 0
  assign PSINCDEC_in = (PSINCDEC !== 1'bz) && (PSINCDEC ^ IS_PSINCDEC_INVERTED_REG); // rv 0
  assign RIU_ADDR_in = RIU_ADDR;
  assign RIU_CLK_in = RIU_CLK;
  assign RIU_NIBBLE_SEL_in = RIU_NIBBLE_SEL;
  assign RIU_WR_DATA_in = RIU_WR_DATA;
  assign RIU_WR_EN_in = RIU_WR_EN;
`endif

  assign CLKFB1_DESKEW_in = (CLKFB1_DESKEW === 1'bz) || CLKFB1_DESKEW; // rv 1
  assign CLKFB2_DESKEW_in = (CLKFB2_DESKEW === 1'bz) || CLKFB2_DESKEW; // rv 1
  assign CLKIN1_DESKEW_in = (CLKIN1_DESKEW === 1'bz) || CLKIN1_DESKEW; // rv 1
  assign CLKIN2_DESKEW_in = (CLKIN2_DESKEW === 1'bz) || CLKIN2_DESKEW; // rv 1
  assign CLKIN_in = (CLKIN === 1'bz) || (CLKIN ^ IS_CLKIN_INVERTED_REG); // rv 1
  assign CLKOUTPHYEN_in = (CLKOUTPHYEN === 1'bz) || CLKOUTPHYEN; // rv 1
  assign PWRDWN_in = (PWRDWN !== 1'bz) && (PWRDWN ^ IS_PWRDWN_INVERTED_REG); // rv 0
  assign RST_in = (RST !== 1'bz) && (RST ^ IS_RST_INVERTED_REG); // rv 0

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
  assign CLKFBOUT_MULT_BIN = CLKFBOUT_MULT_REG[5:0];
  
  assign CLKFBOUT_PHASE_BIN = CLKFBOUT_PHASE_REG * 1000;

  assign CLKIN_FREQ_MAX_BIN = CLKIN_FREQ_MAX_REG * 1000;

  assign CLKIN_FREQ_MIN_BIN = CLKIN_FREQ_MIN_REG * 1000;

  assign CLKIN_PERIOD_BIN = CLKIN_PERIOD_REG * 1000;
  
  assign CLKOUT0_DIVIDE_BIN = CLKOUT0_DIVIDE_REG[7:0];

  assign CLKOUT0_DUTY_CYCLE_BIN = CLKOUT0_DUTY_CYCLE_REG * 1000;

  assign CLKOUT0_PHASE_BIN = CLKOUT0_PHASE_REG * 1000;

  assign CLKOUT1_DIVIDE_BIN = CLKOUT1_DIVIDE_REG[7:0];

  assign CLKOUT1_DUTY_CYCLE_BIN = CLKOUT1_DUTY_CYCLE_REG * 1000;

  assign CLKOUT1_PHASE_BIN = CLKOUT1_PHASE_REG * 1000;

  assign CLKOUT2_DIVIDE_BIN = CLKOUT2_DIVIDE_REG[7:0];

  assign CLKOUT2_DUTY_CYCLE_BIN = CLKOUT2_DUTY_CYCLE_REG * 1000;

  assign CLKOUT2_PHASE_BIN = CLKOUT2_PHASE_REG * 1000;

  assign CLKOUT3_DIVIDE_BIN = CLKOUT3_DIVIDE_REG[7:0];

  assign CLKOUT3_DUTY_CYCLE_BIN = CLKOUT3_DUTY_CYCLE_REG * 1000;

  assign CLKOUT3_PHASE_BIN = CLKOUT3_PHASE_REG * 1000;

  assign CLKOUTPHY_DIVIDE_BIN =
      (CLKOUTPHY_DIVIDE_REG == "DIV8") ? CLKOUTPHY_DIVIDE_DIV8 :
      (CLKOUTPHY_DIVIDE_REG == "DIV1") ? CLKOUTPHY_DIVIDE_DIV1 :
      (CLKOUTPHY_DIVIDE_REG == "DIV2") ? CLKOUTPHY_DIVIDE_DIV2 :
      (CLKOUTPHY_DIVIDE_REG == "DIV4") ? CLKOUTPHY_DIVIDE_DIV4 :
      (CLKOUTPHY_DIVIDE_REG == "DIV16") ? CLKOUTPHY_DIVIDE_DIV16 :
       CLKOUTPHY_DIVIDE_DIV8;

  assign CLKPFD_FREQ_MAX_BIN = CLKPFD_FREQ_MAX_REG * 1000;

  assign CLKPFD_FREQ_MIN_BIN = CLKPFD_FREQ_MIN_REG * 1000;

  assign DESKEW_DELAY1_BIN = DESKEW_DELAY1_REG[5:0];
  
  assign DESKEW_DELAY2_BIN = DESKEW_DELAY2_REG[5:0];
  
  assign DESKEW_DELAY_EN1_BIN =
      (DESKEW_DELAY_EN1_REG == "FALSE") ? DESKEW_DELAY_EN1_FALSE :
      (DESKEW_DELAY_EN1_REG == "TRUE") ? DESKEW_DELAY_EN1_TRUE :
       DESKEW_DELAY_EN1_FALSE;
  
  assign DESKEW_DELAY_EN2_BIN =
      (DESKEW_DELAY_EN2_REG == "FALSE") ? DESKEW_DELAY_EN2_FALSE :
      (DESKEW_DELAY_EN2_REG == "TRUE") ? DESKEW_DELAY_EN2_TRUE :
       DESKEW_DELAY_EN2_FALSE;
  
  assign DESKEW_DELAY_PATH1_BIN =
      (DESKEW_DELAY_PATH1_REG == "FALSE") ? DESKEW_DELAY_PATH1_FALSE :
      (DESKEW_DELAY_PATH1_REG == "TRUE") ? DESKEW_DELAY_PATH1_TRUE :
       DESKEW_DELAY_PATH1_FALSE;
  
  assign DESKEW_DELAY_PATH2_BIN =
      (DESKEW_DELAY_PATH2_REG == "FALSE") ? DESKEW_DELAY_PATH2_FALSE :
      (DESKEW_DELAY_PATH2_REG == "TRUE") ? DESKEW_DELAY_PATH2_TRUE :
       DESKEW_DELAY_PATH2_FALSE;

  assign DIVCLK_DIVIDE_BIN = DIVCLK_DIVIDE_REG[3:0];

  assign REF_JITTER_BIN = REF_JITTER_REG * 1000;

  assign VCOCLK_FREQ_MAX_BIN = VCOCLK_FREQ_MAX_REG * 1000;

  assign VCOCLK_FREQ_MIN_BIN = VCOCLK_FREQ_MIN_REG * 1000;

`else
  always @ (trig_attr) begin
  #1;
  CLKFBOUT_MULT_BIN = CLKFBOUT_MULT_REG[5:0];
  
  CLKFBOUT_PHASE_BIN = CLKFBOUT_PHASE_REG * 1000;
  
  CLKIN_FREQ_MAX_BIN = CLKIN_FREQ_MAX_REG * 1000;
  
  CLKIN_FREQ_MIN_BIN = CLKIN_FREQ_MIN_REG * 1000;
  
  CLKIN_PERIOD_BIN = CLKIN_PERIOD_REG * 1000;

  CLKOUT0_DIVIDE_BIN = CLKOUT0_DIVIDE_REG[7:0];

  CLKOUT0_DUTY_CYCLE_BIN = CLKOUT0_DUTY_CYCLE_REG * 1000;
  
  CLKOUT0_PHASE_BIN = CLKOUT0_PHASE_REG * 1000;
  
  CLKOUT1_DIVIDE_BIN = CLKOUT1_DIVIDE_REG[7:0];
  
  CLKOUT1_DUTY_CYCLE_BIN = CLKOUT1_DUTY_CYCLE_REG * 1000;
  
  CLKOUT1_PHASE_BIN = CLKOUT1_PHASE_REG * 1000;
  
  CLKOUT2_DIVIDE_BIN = CLKOUT2_DIVIDE_REG[7:0];
  
  CLKOUT2_DUTY_CYCLE_BIN = CLKOUT2_DUTY_CYCLE_REG * 1000;
  
  CLKOUT2_PHASE_BIN = CLKOUT2_PHASE_REG * 1000;
  
  CLKOUT3_DIVIDE_BIN = CLKOUT3_DIVIDE_REG[7:0];
  
  CLKOUT3_DUTY_CYCLE_BIN = CLKOUT3_DUTY_CYCLE_REG * 1000;
  
  CLKOUT3_PHASE_BIN = CLKOUT3_PHASE_REG * 1000;
  
  CLKOUTPHY_DIVIDE_BIN =
      (CLKOUTPHY_DIVIDE_REG == "DIV8") ? CLKOUTPHY_DIVIDE_DIV8 :
      (CLKOUTPHY_DIVIDE_REG == "DIV1") ? CLKOUTPHY_DIVIDE_DIV1 :
      (CLKOUTPHY_DIVIDE_REG == "DIV2") ? CLKOUTPHY_DIVIDE_DIV2 :
      (CLKOUTPHY_DIVIDE_REG == "DIV4") ? CLKOUTPHY_DIVIDE_DIV4 :
      (CLKOUTPHY_DIVIDE_REG == "DIV16") ? CLKOUTPHY_DIVIDE_DIV16 :
       CLKOUTPHY_DIVIDE_DIV8;

  CLKPFD_FREQ_MAX_BIN = CLKPFD_FREQ_MAX_REG * 1000;
  
  CLKPFD_FREQ_MIN_BIN = CLKPFD_FREQ_MIN_REG * 1000;
  
  DESKEW_DELAY1_BIN = DESKEW_DELAY1_REG[5:0];
  
  DESKEW_DELAY2_BIN = DESKEW_DELAY2_REG[5:0];
  
  DESKEW_DELAY_EN1_BIN =
      (DESKEW_DELAY_EN1_REG == "FALSE") ? DESKEW_DELAY_EN1_FALSE :
      (DESKEW_DELAY_EN1_REG == "TRUE") ? DESKEW_DELAY_EN1_TRUE :
       DESKEW_DELAY_EN1_FALSE;
  
  DESKEW_DELAY_EN2_BIN =
      (DESKEW_DELAY_EN2_REG == "FALSE") ? DESKEW_DELAY_EN2_FALSE :
      (DESKEW_DELAY_EN2_REG == "TRUE") ? DESKEW_DELAY_EN2_TRUE :
       DESKEW_DELAY_EN2_FALSE;
  
  DESKEW_DELAY_PATH1_BIN =
      (DESKEW_DELAY_PATH1_REG == "FALSE") ? DESKEW_DELAY_PATH1_FALSE :
      (DESKEW_DELAY_PATH1_REG == "TRUE") ? DESKEW_DELAY_PATH1_TRUE :
       DESKEW_DELAY_PATH1_FALSE;
  
  DESKEW_DELAY_PATH2_BIN =
      (DESKEW_DELAY_PATH2_REG == "FALSE") ? DESKEW_DELAY_PATH2_FALSE :
      (DESKEW_DELAY_PATH2_REG == "TRUE") ? DESKEW_DELAY_PATH2_TRUE :
       DESKEW_DELAY_PATH2_FALSE;

  DIVCLK_DIVIDE_BIN = DIVCLK_DIVIDE_REG[3:0];
  
  REF_JITTER_BIN = REF_JITTER_REG * 1000;
  
  VCOCLK_FREQ_MAX_BIN = VCOCLK_FREQ_MAX_REG * 1000;
  
  VCOCLK_FREQ_MIN_BIN = VCOCLK_FREQ_MIN_REG * 1000;
  
  end
`endif

`ifndef XIL_XECLIB
  always @ (trig_attr) begin
    #1;
    if ((attr_test == 1'b1) ||
        ((CLKFBOUT_MULT_REG < 4) || (CLKFBOUT_MULT_REG > 43))) begin
      $display("Error: [Unisim %s-101] CLKFBOUT_MULT attribute is set to %d.  Legal values for this attribute are 4 to 43. Instance: %m", MODULE_NAME, CLKFBOUT_MULT_REG);
      attr_err = 1'b1;
    end

    if ((attr_test == 1'b1) ||
        (CLKFBOUT_PHASE_REG < -360.000 || CLKFBOUT_PHASE_REG > 360.000)) begin
      $display("Error: [Unisim %s-102] CLKFBOUT_PHASE attribute is set to %f.  Legal values for this attribute are -360.000 to 360.000. Instance: %m", MODULE_NAME, CLKFBOUT_PHASE_REG);
      attr_err = 1'b1;
    end

    if ((attr_test == 1'b1) ||
        (CLKIN_FREQ_MAX_REG < 750.000 || CLKIN_FREQ_MAX_REG > 1230.000)) begin
      $display("Error: [Unisim %s-103] CLKIN_FREQ_MAX attribute is set to %f.  Legal values for this attribute are 750.000 to 1230.000. Instance: %m", MODULE_NAME, CLKIN_FREQ_MAX_REG);
      attr_err = 1'b1;
    end

    if ((attr_test == 1'b1) ||
        (CLKIN_FREQ_MIN_REG < 100.000 || CLKIN_FREQ_MIN_REG > 100.000)) begin
      $display("Error: [Unisim %s-104] CLKIN_FREQ_MIN attribute is set to %f.  Legal values for this attribute are 100.000 to 100.000. Instance: %m", MODULE_NAME, CLKIN_FREQ_MIN_REG);
      attr_err = 1'b1;
    end

    if ((attr_test == 1'b1) ||
        (CLKIN_PERIOD_REG < 0.000 || CLKIN_PERIOD_REG > 100.000)) begin
      $display("Error: [Unisim %s-105] CLKIN_PERIOD attribute is set to %f.  Legal values for this attribute are 0.000 to 100.000. Instance: %m", MODULE_NAME, CLKIN_PERIOD_REG);
      attr_err = 1'b1;
    end

    if ((attr_test == 1'b1) ||
        ((CLKOUT0_DIVIDE_REG < 2) || (CLKOUT0_DIVIDE_REG > 128))) begin
      $display("Error: [Unisim %s-106] CLKOUT0_DIVIDE attribute is set to %d.  Legal values for this attribute are 2 to 128. Instance: %m", MODULE_NAME, CLKOUT0_DIVIDE_REG);
      attr_err = 1'b1;
    end

    if ((attr_test == 1'b1) ||
        (CLKOUT0_DUTY_CYCLE_REG < 0.001 || CLKOUT0_DUTY_CYCLE_REG > 0.999)) begin
      $display("Error: [Unisim %s-107] CLKOUT0_DUTY_CYCLE attribute is set to %f.  Legal values for this attribute are 0.001 to 0.999. Instance: %m", MODULE_NAME, CLKOUT0_DUTY_CYCLE_REG);
      attr_err = 1'b1;
    end

    if ((attr_test == 1'b1) ||
        (CLKOUT0_PHASE_REG < -360.000 || CLKOUT0_PHASE_REG > 360.000)) begin
      $display("Error: [Unisim %s-108] CLKOUT0_PHASE attribute is set to %f.  Legal values for this attribute are -360.000 to 360.000. Instance: %m", MODULE_NAME, CLKOUT0_PHASE_REG);
      attr_err = 1'b1;
    end

    if ((attr_test == 1'b1) ||
        ((CLKOUT1_DIVIDE_REG < 2) || (CLKOUT1_DIVIDE_REG > 128))) begin
      $display("Error: [Unisim %s-110] CLKOUT1_DIVIDE attribute is set to %d.  Legal values for this attribute are 2 to 128. Instance: %m", MODULE_NAME, CLKOUT1_DIVIDE_REG);
      attr_err = 1'b1;
    end

    if ((attr_test == 1'b1) ||
        (CLKOUT1_DUTY_CYCLE_REG < 0.001 || CLKOUT1_DUTY_CYCLE_REG > 0.999)) begin
      $display("Error: [Unisim %s-111] CLKOUT1_DUTY_CYCLE attribute is set to %f.  Legal values for this attribute are 0.001 to 0.999. Instance: %m", MODULE_NAME, CLKOUT1_DUTY_CYCLE_REG);
      attr_err = 1'b1;
    end

    if ((attr_test == 1'b1) ||
        (CLKOUT1_PHASE_REG < -360.000 || CLKOUT1_PHASE_REG > 360.000)) begin
      $display("Error: [Unisim %s-112] CLKOUT1_PHASE attribute is set to %f.  Legal values for this attribute are -360.000 to 360.000. Instance: %m", MODULE_NAME, CLKOUT1_PHASE_REG);
      attr_err = 1'b1;
    end

    if ((attr_test == 1'b1) ||
        ((CLKOUT2_DIVIDE_REG < 2) || (CLKOUT2_DIVIDE_REG > 128))) begin
      $display("Error: [Unisim %s-114] CLKOUT2_DIVIDE attribute is set to %d.  Legal values for this attribute are 2 to 128. Instance: %m", MODULE_NAME, CLKOUT2_DIVIDE_REG);
      attr_err = 1'b1;
    end

    if ((attr_test == 1'b1) ||
        (CLKOUT2_DUTY_CYCLE_REG < 0.001 || CLKOUT2_DUTY_CYCLE_REG > 0.999)) begin
      $display("Error: [Unisim %s-115] CLKOUT2_DUTY_CYCLE attribute is set to %f.  Legal values for this attribute are 0.001 to 0.999. Instance: %m", MODULE_NAME, CLKOUT2_DUTY_CYCLE_REG);
      attr_err = 1'b1;
    end

    if ((attr_test == 1'b1) ||
        (CLKOUT2_PHASE_REG < -360.000 || CLKOUT2_PHASE_REG > 360.000)) begin
      $display("Error: [Unisim %s-116] CLKOUT2_PHASE attribute is set to %f.  Legal values for this attribute are -360.000 to 360.000. Instance: %m", MODULE_NAME, CLKOUT2_PHASE_REG);
      attr_err = 1'b1;
    end

    if ((attr_test == 1'b1) ||
        ((CLKOUT3_DIVIDE_REG < 2) || (CLKOUT3_DIVIDE_REG > 128))) begin
      $display("Error: [Unisim %s-118] CLKOUT3_DIVIDE attribute is set to %d.  Legal values for this attribute are 2 to 128. Instance: %m", MODULE_NAME, CLKOUT3_DIVIDE_REG);
      attr_err = 1'b1;
    end

    if ((attr_test == 1'b1) ||
        (CLKOUT3_DUTY_CYCLE_REG < 0.001 || CLKOUT3_DUTY_CYCLE_REG > 0.999)) begin
      $display("Error: [Unisim %s-119] CLKOUT3_DUTY_CYCLE attribute is set to %f.  Legal values for this attribute are 0.001 to 0.999. Instance: %m", MODULE_NAME, CLKOUT3_DUTY_CYCLE_REG);
      attr_err = 1'b1;
    end

    if ((attr_test == 1'b1) ||
        (CLKOUT3_PHASE_REG < -360.000 || CLKOUT3_PHASE_REG > 360.000)) begin
      $display("Error: [Unisim %s-120] CLKOUT3_PHASE attribute is set to %f.  Legal values for this attribute are -360.000 to 360.000. Instance: %m", MODULE_NAME, CLKOUT3_PHASE_REG);
      attr_err = 1'b1;
    end

  if ((attr_test == 1'b1) ||
      ((CLKOUTPHY_DIVIDE_REG != "DIV8") &&
       (CLKOUTPHY_DIVIDE_REG != "DIV1") &&
       (CLKOUTPHY_DIVIDE_REG != "DIV2") &&
       (CLKOUTPHY_DIVIDE_REG != "DIV4") &&
       (CLKOUTPHY_DIVIDE_REG != "DIV16"))) begin
      $display("Error: [Unisim %s-122] CLKOUTPHY_DIVIDE attribute is set to %s.  Legal values for this attribute are DIV8, DIV1, DIV2, DIV4 or DIV16. Instance: %m", MODULE_NAME, CLKOUTPHY_DIVIDE_REG);
    attr_err = 1'b1;
  end

    if ((attr_test == 1'b1) ||
        (CLKPFD_FREQ_MAX_REG < 667.500 || CLKPFD_FREQ_MAX_REG > 667.500)) begin
      $display("Error: [Unisim %s-123] CLKPFD_FREQ_MAX attribute is set to %f.  Legal values for this attribute are 667.500 to 667.500. Instance: %m", MODULE_NAME, CLKPFD_FREQ_MAX_REG);
      attr_err = 1'b1;
    end

    if ((attr_test == 1'b1) ||
        (CLKPFD_FREQ_MIN_REG < 100.000 || CLKPFD_FREQ_MIN_REG > 100.000)) begin
      $display("Error: [Unisim %s-124] CLKPFD_FREQ_MIN attribute is set to %f.  Legal values for this attribute are 100.000 to 100.000. Instance: %m", MODULE_NAME, CLKPFD_FREQ_MIN_REG);
      attr_err = 1'b1;
    end
    
    if ((attr_test == 1'b1) ||
        ((DESKEW_DELAY1_REG < 0) || (DESKEW_DELAY1_REG > 63))) begin
      $display("Error: [Unisim %s-127] DESKEW_DELAY1 attribute is set to %d.  Legal values for this attribute are 0 to 63. Instance: %m", MODULE_NAME, DESKEW_DELAY1_REG);
      attr_err = 1'b1;
    end
    
    if ((attr_test == 1'b1) ||
        ((DESKEW_DELAY2_REG < 0) || (DESKEW_DELAY2_REG > 63))) begin
      $display("Error: [Unisim %s-128] DESKEW_DELAY2 attribute is set to %d.  Legal values for this attribute are 0 to 63. Instance: %m", MODULE_NAME, DESKEW_DELAY2_REG);
      attr_err = 1'b1;
    end
    
    if ((attr_test == 1'b1) ||
        ((DESKEW_DELAY_EN1_REG != "FALSE") &&
         (DESKEW_DELAY_EN1_REG != "TRUE"))) begin
      $display("Error: [Unisim %s-129] DESKEW_DELAY_EN1 attribute is set to %s.  Legal values for this attribute are FALSE or TRUE. Instance: %m", MODULE_NAME, DESKEW_DELAY_EN1_REG);
      attr_err = 1'b1;
    end
    
    if ((attr_test == 1'b1) ||
        ((DESKEW_DELAY_EN2_REG != "FALSE") &&
         (DESKEW_DELAY_EN2_REG != "TRUE"))) begin
      $display("Error: [Unisim %s-130] DESKEW_DELAY_EN2 attribute is set to %s.  Legal values for this attribute are FALSE or TRUE. Instance: %m", MODULE_NAME, DESKEW_DELAY_EN2_REG);
      attr_err = 1'b1;
    end
    
    if ((attr_test == 1'b1) ||
        ((DESKEW_DELAY_PATH1_REG != "FALSE") &&
         (DESKEW_DELAY_PATH1_REG != "TRUE"))) begin
      $display("Error: [Unisim %s-131] DESKEW_DELAY_PATH1 attribute is set to %s.  Legal values for this attribute are FALSE or TRUE. Instance: %m", MODULE_NAME, DESKEW_DELAY_PATH1_REG);
      attr_err = 1'b1;
    end
    
    if ((attr_test == 1'b1) ||
        ((DESKEW_DELAY_PATH2_REG != "FALSE") &&
         (DESKEW_DELAY_PATH2_REG != "TRUE"))) begin
      $display("Error: [Unisim %s-132] DESKEW_DELAY_PATH2 attribute is set to %s.  Legal values for this attribute are FALSE or TRUE. Instance: %m", MODULE_NAME, DESKEW_DELAY_PATH2_REG);
      attr_err = 1'b1;
    end

    if ((attr_test == 1'b1) ||
         ((DIVCLK_DIVIDE_REG < 1) || (DIVCLK_DIVIDE_REG > 12))) begin
      $display("Error: [Unisim %s-133] DIVCLK_DIVIDE attribute is set to %d.  Legal values for this attribute are 1 to 12. Instance: %m", MODULE_NAME, DIVCLK_DIVIDE_REG);
      attr_err = 1'b1;
    end

    if ((attr_test == 1'b1) ||
        (REF_JITTER_REG < 0.000 || REF_JITTER_REG > 0.200)) begin
      $display("Error: [Unisim %s-139] REF_JITTER attribute is set to %f.  Legal values for this attribute are 0.000 to 0.200. Instance: %m", MODULE_NAME, REF_JITTER_REG);
      attr_err = 1'b1;
    end

    if ((attr_test == 1'b1) ||
        (VCOCLK_FREQ_MAX_REG < 4320.000 || VCOCLK_FREQ_MAX_REG > 4320.000)) begin
      $display("Error: [Unisim %s-140] VCOCLK_FREQ_MAX attribute is set to %f.  Legal values for this attribute are 4320.000 to 4320.000. Instance: %m", MODULE_NAME, VCOCLK_FREQ_MAX_REG);
      attr_err = 1'b1;
    end

    if ((attr_test == 1'b1) ||
        (VCOCLK_FREQ_MIN_REG < 2160.000 || VCOCLK_FREQ_MIN_REG > 2160.000)) begin
      $display("Error: [Unisim %s-141] VCOCLK_FREQ_MIN attribute is set to %f.  Legal values for this attribute are 2160.000 to 2160.000. Instance: %m", MODULE_NAME, VCOCLK_FREQ_MIN_REG);
      attr_err = 1'b1;
    end

    if (attr_err == 1'b1) #1 $finish;
end
`endif

`ifdef XIL_TIMING
  reg notifier;
`endif

// begin behavioral model

  reg CLKOUT0_out;
  reg CLKOUT1_out;
  reg CLKOUT2_out;
  reg CLKOUT3_out;
  reg CLKOUTPHY_out;
  reg DRDY_out;
  reg LOCKED_out;
  reg PSDONE_out;
  reg [15:0] DO_out;

  assign CLKOUT0 =  CLKOUT0_out;
  assign CLKOUT1 =  CLKOUT1_out;
  assign CLKOUT2 =  CLKOUT2_out;
  assign CLKOUT3 =  CLKOUT3_out;
  assign CLKOUTPHY = CLKOUTPHY_out;
  assign DO = DO_out;
  assign DRDY = DRDY_out;
  assign LOCKED = LOCKED_out;
  assign PSDONE = PSDONE_out;

  localparam ps_max = 31; // phase interpolator resolution is 32. depends on CLKOUTn_DIVIDE
  reg [160:1] clkout_name;
  integer ps_in_init;
  integer clk0_delay=0, clk1_delay=0, clk2_delay=0, clk3_delay=0;
  integer clk0_delay_next=0, clk1_delay_next=0, clk2_delay_next=0, clk3_delay_next=0;
  reg[4:0] clk0_pi=0, clk1_pi=0, clk2_pi=0, clk3_pi=0;
  reg[1:0] clk0_intp_sel=0, clk1_intp_sel=0, clk2_intp_sel=0, clk3_intp_sel=0;
  reg clk0_fps_en=0, clk1_fps_en=0, clk2_fps_en=0, clk3_fps_en=0;
  reg fps_en=1'b0, fps_clk_en=1'b0;
  reg clkinstopped_out1;
  reg  psen_w = 0;
  reg clkinstopped_out_dly = 0;
  reg rst_clkinstopped = 0;
  integer clkin_lost_cnt;
  integer ps_in_ps, ps_cnt;
  integer ps_in_ps_neg, ps_cnt_neg;
  reg [6:0] daddr_lat;
  reg valid_daddr;
  reg drp_lock;
  integer drp_lock_lat = 4;
  integer drp_lock_lat_cnt;
  reg [15:0] dr_sram [127:0];
  reg rst_int = 1'b0;
  wire rst_in_o;
  reg clkout_en;
  reg clkout_en_pre;
  integer  clkin_lock_cnt;
  integer clkout_en_time;
  integer locked_en_time;
  integer lock_cnt_max;
  integer pll_lock_time;
  integer lock_period_time;
  reg clkvco = 1'b0;
  reg clkpll_dly = 1'b0;
  reg clkpll_stopped;
  reg clkin_osc, clkin_p;
  time clkvco_delay=0;
  time clkpll_delay=0;
  time clkin_edge;
  time delay_edge;
  real     period_clkin=500.0;
  integer  clkin_period_tmp;
  integer  clkin_period [4:0];
  real     period_vco_rl = 2000.0;
  real     period_vco_rl_half = 1000.0;
  integer  period_fbout=100000;
  integer  period_avg=100000;
  integer period_ps, period_ps_old;
  reg  ps_lock;
  integer md_product;
  integer m_product;
  //integer mf_product;
  integer pll_locked_delay;
  integer pll_locked_delay_cnt;
  integer clkin_lost_val;
  wire pll_unlock;
  reg lock_period;
  reg unlock_recover;
  reg pll_locked = 0;
  reg clkout_locked = 0;
  reg clkpll_jitter_unlock = 0;
  reg clk0in=1'b0,clk1in=1'b0,clk2in=1'b0,clk3in=1'b0;
  wire clkpll;
  wire clk0ps_en, clk1ps_en, clk2ps_en, clk3ps_en;
  reg [9:0] clk0_dly_cnt;
  reg [9:0] clk1_dly_cnt;
  reg [9:0] clk2_dly_cnt;
  reg [9:0] clk3_dly_cnt;
  real clk0_phase;
  real clk1_phase;
  real clk2_phase;
  real clk3_phase;
  real divclk_phase;
  real clkfb_out_phase;
  real clkfb_duty;
  real clk0_duty;
  real clk1_duty;
  real clk2_duty;
  real clk3_duty;
  real divclk_duty; 
  reg [1:0] clkfbout_mx = 2'b01;
  reg [1:0] clk0_mx     = 2'b01;
  reg [1:0] clk1_mx     = 2'b01;
  reg [1:0] clk2_mx     = 2'b01;
  reg [1:0] clk3_mx     = 2'b01;
  reg clkfbout_e =0;
  reg clk0_e, clk1_e, clk2_e, clk3_e;
  reg [7:0] clkfbout_dt=0;
  reg [7:0] clk0_dt=0, clk1_dt=0, clk2_dt=0, clk3_dt=0;
  reg [8:0] clk0_dt_int=0, clk1_dt_int=0, clk2_dt_int=0, clk3_dt_int=0;
  reg       divclk_en=1, clkfbout_en=1;
  reg       clk0_en=1, clk1_en=1, clk2_en=1, clk3_en=1;
  reg [7:0] clkfbout_ht=0;
  reg [7:0] divclk_ht;
  reg [7:0] clk0_ht, clk1_ht, clk2_ht, clk3_ht;
  reg [7:0] divclk_lt;
  reg [7:0] clkfbout_lt=0;
  reg [7:0] clk0_lt, clk1_lt, clk2_lt, clk3_lt;
  integer clkfbout_div=42;
  reg [9:0] clk0_cnt, clk0_div;
  reg [9:0] clk1_cnt, clk1_div;
  reg [9:0] clk2_cnt, clk2_div;
  reg [9:0] clk3_cnt, clk3_div;
  integer clk0_cnt_max, clk1_cnt_max, clk2_cnt_max, clk3_cnt_max;
  integer clk0_cnt_ht, clk1_cnt_ht, clk2_cnt_ht, clk3_cnt_ht;
  reg [7:0]  divclk_div=8'b1, divclk_cnt=8'b0;
  wire clkvco_by8;
  reg  xiphyen_sync=1'b0;
  reg  xiphyen_sync1=1'b0;
  reg  xiphyen_sync2=1'b0;
  reg  [3:0] clkvco_cnt;
  reg drp_updt = 1'b0;

  real halfperiod_sum = 0.0;
  integer halfperiod = 0;
  reg clkvco_free = 1'b0;
  integer ik10=0, ik11=0;
  integer i=0;

  reg CLKFBSTOPPED_out;
  reg CLKINSTOPPED_out;

  reg ps_wr_to_max = 1'b0;

  reg divclk_e ;
  reg clk0_prediv2     = 1;
  reg clk1_prediv2     = 1;
  reg clk2_prediv2     = 1;
  reg clk3_prediv2     = 1;
  reg clkfbout_prediv2 = 1;
  reg clk0_start_h     = 0;
  reg clk1_start_h     = 0;
  reg clk2_start_h     = 0;
  reg clk3_start_h     = 0;
  reg clk0_p5_en       = 0;
  reg clk1_p5_en       = 0;
  reg clk2_p5_en       = 0;
  reg clk3_p5_en       = 0;
  reg clk0_p5_fedge    = 0;
  reg clk1_p5_fedge    = 0;
  reg clk2_p5_fedge    = 0;
  reg clk3_p5_fedge    = 0;
  reg [4:0] pi_dummy;
  reg [5:0] dt_dummy;
  reg p5_fedge_dummy;
  reg p5_en_dummy   ;
  reg start_h_dummy ;
  reg [3:0] pll_cp;
  reg [3:0] pll_res;
  reg [1:0] pll_lfhf;
  reg [5:0] deskew_dly;
  reg       deskew_dly_en;
  reg       deskew_dly_path;
  reg       deskew_en;
  reg [5:0] deskew_dly_2nd;
  reg       deskew_dly_en_2nd;
  reg       deskew_dly_path_2nd;
  reg       deskew_en_2nd;
  reg [9:0] lock_cnt;
  reg [4:0] lock_fb_dly;
  reg [9:0] lock_sat_high;
  reg [4:0] lock_ref_dly;
  reg [9:0] unlock_cnt;
  reg       ss_enabled;
  reg [2:0] clkoutphy_divmode = 3'b011;

  reg [7:0]  clkfbout_dt_revc=0;
  reg [7:0]  clkfbout_ht_revc;
  reg [7:0]  clkfbout_lt_revc;
  reg        clkfbout_e_revc;
  reg [4:0]  clk0_pi_revc=0, clk1_pi_revc=0, clk2_pi_revc=0, clk3_pi_revc=0;
  reg        clk0_e_revc, clk1_e_revc, clk2_e_revc,clk3_e_revc;
  reg [7:0]  clk0_dt_revc=0,clk1_dt_revc=0,clk2_dt_revc=0,clk3_dt_revc=0;
  reg [7:0]  clk0_ht_revc,clk1_ht_revc,clk2_ht_revc,clk3_ht_revc;
  reg [7:0]  clk0_lt_revc,clk1_lt_revc,clk2_lt_revc,clk3_lt_revc;
  reg        clk0_start_h_revc=0,clk1_start_h_revc=0,clk2_start_h_revc=0,clk3_start_h_revc=0;
  reg        clk0_p5_en_revc=0,clk1_p5_en_revc=0,clk2_p5_en_revc=0,clk3_p5_en_revc=0;
  reg        clk0_p5_fedge_revc=0,clk1_p5_fedge_revc=0,clk2_p5_fedge_revc=0,clk3_p5_fedge_revc=0;


`ifndef XIL_XECLIB
`ifdef XIL_DR
  always @ (trig_attr) begin
`else
  initial begin
`endif
    if (CLKIN_PERIOD_REG != 0.0) period_clkin =  CLKIN_PERIOD_REG * 1000;
    clkin_period[0] = period_clkin;
    clkin_period[1] = period_clkin;
    clkin_period[2] = period_clkin;
    clkin_period[3] = period_clkin;
    clkin_period[4] = period_clkin;
    clkin_period_tmp = 0;
    period_avg = period_clkin;
    
    //Make sure phase is positive btw 0 to 360.0
    mod_phase (CLKOUT0_PHASE_REG,  clk0_phase);
    mod_phase (CLKOUT1_PHASE_REG,  clk1_phase);
    mod_phase (CLKOUT2_PHASE_REG,  clk2_phase);
    mod_phase (CLKOUT3_PHASE_REG,  clk3_phase);
    mod_phase (CLKFBOUT_PHASE_REG, clkfb_out_phase);

    clkfbout_div = CLKFBOUT_MULT_REG;
    
    clk0_div = CLKOUT0_DIVIDE_REG;
    clk1_div = CLKOUT1_DIVIDE_REG;
    clk2_div = CLKOUT2_DIVIDE_REG;
    clk3_div = CLKOUT3_DIVIDE_REG;
    
    clk0_duty = CLKOUT0_DUTY_CYCLE_REG;
    clk1_duty = CLKOUT1_DUTY_CYCLE_REG;
    clk2_duty = CLKOUT2_DUTY_CYCLE_REG;
    clk3_duty = CLKOUT3_DUTY_CYCLE_REG;
    clkfb_duty = 0.5; //always 0.5

    
    GetMultVal(clkfbout_div, pll_cp, pll_res, pll_lfhf );
    GetLockDetSettings (clkfbout_div, lock_ref_dly, lock_fb_dly, lock_cnt, lock_sat_high, unlock_cnt);

    
    clkout_name = "CLKFBOUT";
    attr_to_mc(clkout_name, clkfbout_div, clkfb_out_phase, clkfb_duty, 0,
               pi_dummy, clkfbout_e, clkfbout_dt, clkfbout_ht, clkfbout_lt, 
               p5_fedge_dummy, p5_en_dummy, start_h_dummy  );

    clkout_name = "CLKOUT0";
    attr_to_mc(clkout_name, clk0_div, clk0_phase, clk0_duty, clk0_prediv2,
               clk0_pi, clk0_e, clk0_dt, clk0_ht, clk0_lt, 
               clk0_p5_fedge, clk0_p5_en, clk0_start_h   );
    ht_calc(clk0_div,clk0_duty,clk0_dt,clk0_start_h,clk0_cnt_ht,clk0_cnt_max,clk0_dt_int);

    clkout_name = "CLKOUT1";
    attr_to_mc(clkout_name, clk1_div, clk1_phase, clk1_duty, clk1_prediv2,
               clk1_pi, clk1_e, clk1_dt, clk1_ht, clk1_lt, 
               clk1_p5_fedge, clk1_p5_en, clk1_start_h   );
    ht_calc(clk1_div,clk1_duty,clk1_dt,clk1_start_h,clk1_cnt_ht,clk1_cnt_max,clk1_dt_int);

    clkout_name = "CLKOUT2";
    attr_to_mc(clkout_name, clk2_div, clk2_phase, clk2_duty, clk2_prediv2,
               clk2_pi, clk2_e, clk2_dt, clk2_ht, clk2_lt, 
               clk2_p5_fedge, clk2_p5_en, clk2_start_h   );
    ht_calc(clk2_div,clk2_duty,clk2_dt,clk2_start_h,clk2_cnt_ht,clk2_cnt_max,clk2_dt_int);

    clkout_name = "CLKOUT3";
    attr_to_mc(clkout_name, clk3_div, clk3_phase, clk3_duty, clk3_prediv2,
               clk3_pi, clk3_e, clk3_dt, clk3_ht, clk3_lt, 
               clk3_p5_fedge, clk3_p5_en, clk3_start_h   );
    ht_calc(clk3_div,clk3_duty,clk3_dt,clk3_start_h,clk3_cnt_ht,clk3_cnt_max,clk3_dt_int);

    divclk_div   = DIVCLK_DIVIDE_REG;
    divclk_duty  = 0.5;
    divclk_phase = 0;
    divclk_ht      = divclk_div;
    divclk_lt      = divclk_div;
    divclk_e       = 0;
    

    ps_in_init  = 0;
    ps_in_ps    = ps_in_init;
    ps_cnt      = 0;
   
    clk0_intp_sel = CLKOUT0_PHASE_CTRL_REG;
    clk1_intp_sel = CLKOUT1_PHASE_CTRL_REG;
    clk2_intp_sel = CLKOUT2_PHASE_CTRL_REG;
    clk3_intp_sel = CLKOUT3_PHASE_CTRL_REG;
    clk0_fps_en = (clk0_intp_sel == 2'b10);
    clk1_fps_en = (clk1_intp_sel == 2'b10);
    clk2_fps_en = (clk2_intp_sel == 2'b10);
    clk3_fps_en = (clk3_intp_sel == 2'b10);
    fps_en = clk0_fps_en || clk1_fps_en || clk2_fps_en || clk3_fps_en;
    pll_lock_time = 12;
    lock_period_time = 10;
    m_product = clkfbout_div;
    md_product = clkfbout_div * divclk_div;
    period_fbout = period_avg * divclk_div;
    period_vco_rl = 1.0 * period_fbout / clkfbout_div;
    period_vco_rl_half = period_vco_rl / 2.0;
    clkout_en_time = 2 * md_product + pll_lock_time;
    locked_en_time = md_product +  clkout_en_time + 2;
    lock_cnt_max = locked_en_time + 16;

    if(clk0_intp_sel==2'b01 || clk1_intp_sel==2'b01 || clk2_intp_sel==2'b01 || clk3_intp_sel==2'b01 )
      deskew_en = 1'b1;
    else
      deskew_en = 1'b0;

    if(clk0_intp_sel==2'b11 || clk1_intp_sel==2'b11 || clk2_intp_sel==2'b11 || clk3_intp_sel==2'b11 )
      deskew_en_2nd = 1'b1;
    else
      deskew_en_2nd = 1'b0; 
         
    clk0_delay = ((clk0_pi * period_vco_rl) / 32.0) + (clk0_fps_en*period_ps) + (clk0_start_h * period_vco_rl);
    clk1_delay = ((clk1_pi * period_vco_rl) / 32.0) + (clk1_fps_en*period_ps) + (clk1_start_h * period_vco_rl);
    clk2_delay = ((clk2_pi * period_vco_rl) / 32.0) + (clk2_fps_en*period_ps) + (clk2_start_h * period_vco_rl);
    clk3_delay = ((clk3_pi * period_vco_rl) / 32.0) + (clk3_fps_en*period_ps) + (clk3_start_h * period_vco_rl);

    GetClkOutPhyDivMode (CLKOUTPHY_DIVIDE_BIN, clkoutphy_divmode);

    dr_sram[8'h28>>2] = 16'd0; // RESERVED
    dr_sram[8'h2c>>2] = 16'd0; // RESERVED
    dr_sram[8'h30>>2] = {clkoutphy_divmode, clkfbout_prediv2, 2'b01, clkfbout_en, clkfbout_e, clkfbout_dt[7:0]}; // RESERVED[31:13]
    dr_sram[8'h34>>2] = {clkfbout_ht[7:0], clkfbout_lt[7:0]}; 
    dr_sram[8'h38>>2] = {clk0_p5_fedge, clk0_start_h, clk0_p5_en, clk0_en, clk0_prediv2, clk0_mx[1:0], clk0_e, clk0_dt[7:0]};
    dr_sram[8'h3c>>2] = {clk0_ht[7:0], clk0_lt[7:0]}; 
    dr_sram[8'h40>>2] = {clk1_p5_fedge, clk1_start_h, clk1_p5_en, clk1_en, clk1_prediv2, clk1_mx[1:0], clk1_e, clk1_dt[7:0]};
    dr_sram[8'h44>>2] = {clk1_ht[7:0], clk1_lt[7:0]}; 
    dr_sram[8'h48>>2] = {clk2_p5_fedge, clk2_start_h, clk2_p5_en, clk2_en, clk2_prediv2, clk2_mx[1:0], clk2_e, clk2_dt[7:0]};
    dr_sram[8'h4c>>2] = {clk2_ht[7:0], clk2_lt[7:0]}; 
    dr_sram[8'h50>>2] = {clk3_p5_fedge, clk3_start_h, clk3_p5_en, clk3_en, clk3_prediv2, clk3_mx[1:0], clk3_e, clk3_dt[7:0]};
    dr_sram[8'h54>>2] = {clk3_ht[7:0], clk3_lt[7:0]}; 
    dr_sram[8'h58>>2] = 16'd0; // RESERVED
    dr_sram[8'h5c>>2] = 16'd0; // RESERVED
    dr_sram[8'h60>>2] = 16'd0; // RESERVED
    dr_sram[8'h64>>2] = 16'd0; // RESERVED
    dr_sram[8'h68>>2] = 16'd0; // RESERVED
    dr_sram[8'h6c>>2] = 16'd0; // RESERVED
    dr_sram[8'h70>>2] = 16'd0; // RESERVED
    dr_sram[8'h74>>2] = 16'd0; // RESERVED
    dr_sram[8'h78>>2] = {12'h002, pll_cp};
    dr_sram[8'h7c>>2] = {7'd0, deskew_en, deskew_dly_path, deskew_dly_en, deskew_dly[5:0]};
    dr_sram[8'h80>>2] = {5'd0, divclk_e, 1'b0, deskew_en_2nd, deskew_dly_path_2nd, deskew_dly_en_2nd, deskew_dly_2nd[5:0]};
    dr_sram[8'h84>>2] = {divclk_ht[7:0], divclk_lt[7:0]}; // RSVD[31:16] DIVCLK_HT[15:8], DIVCLK_LT[7:0]
    dr_sram[8'h88>>2] = 16'd0; // RESERVED
    dr_sram[8'h8c>>2] = 16'd0; // RESERVED
    dr_sram[8'h90>>2] = 16'd0; // RESERVED
    dr_sram[8'h94>>2] = {1'b0,clk1_pi,clk1_intp_sel,1'b0,clk0_pi,clk0_intp_sel}; 
    dr_sram[8'h98>>2] = {1'b0,clk3_pi,clk3_intp_sel,1'b0,clk2_pi,clk2_intp_sel}; 
    dr_sram[8'h9c>>2] = {4'd0, pll_lfhf, 10'h280};
    dr_sram[8'ha0>>2] = {1'b0, lock_fb_dly[4:0], lock_cnt[9:0]};
    dr_sram[8'ha4>>2] = {1'b0, lock_ref_dly[4:0],lock_sat_high[9:0]}; 
    dr_sram[8'ha8>>2] = 16'd0; // RESERVED
    dr_sram[8'hac>>2] = {11'd0, pll_res,1'b0};
    dr_sram[8'hb0>>2] = 16'd0; // RESERVED
    dr_sram[8'hb4>>2] = 16'd0; // RESERVED
    dr_sram[8'hb8>>2] = 16'd0; // RESERVED
    dr_sram[8'hbc>>2] = 16'd0; // RESERVED
    dr_sram[8'hc0>>2] = 16'd0; // RESERVED
    dr_sram[8'hc4>>2] = {6'd0, unlock_cnt[9:0]};
    dr_sram[9'hc8>>2] = 16'd0; // RESERVED
    dr_sram[8'hcc>>2] = 16'd0; // RESERVED
    dr_sram[8'hd0>>2] = 16'd0; // RESERVED
  end
`endif

  initial begin
    clkin_osc = 0;
    clkin_p = 0;
    ps_lock = 0;
    PSDONE_out = 1'b0;
    CLKINSTOPPED_out = 1'b0;
    clkinstopped_out1 = 0;
    clkin_lost_val = 2;
    period_ps = 0;
    period_ps_old = 0;
    clkin_edge = 0;
    delay_edge = 0;
    clkout_en_pre = 0;
    pll_locked_delay = 0;
    pll_locked_delay_cnt = 0;
    unlock_recover = 0;
    clkin_lock_cnt = 0;
    lock_period = 0;
    DRDY_out = 1'b0;
    LOCKED_out = 1'b0;
    DO_out = 16'b0;
    clk0_dly_cnt = 10'b0;
    clk1_dly_cnt = 10'b0;
    clk2_dly_cnt = 10'b0;
    clk3_dly_cnt = 10'b0;
    CLKOUT0_out = 1'b0;
    CLKOUT1_out = 1'b0;
    CLKOUT2_out = 1'b0;
    CLKOUT3_out = 1'b0;
    CLKOUTPHY_out = 1'b0;
    clkvco_cnt = 4'h0;
  end

  assign clkpll = CLKIN_in;

  always @(posedge clkpll or posedge RST_in or posedge PWRDWN_in)
    rst_int <= (RST_in === 1'b1) || (PWRDWN_in === 1'b1);

  assign rst_in_o = (rst_int || rst_clkinstopped);

  always @(posedge DCLK_in or posedge glblGSR)
    if (glblGSR == 1) begin
      drp_lock <= 0;
      drp_updt <= 1'b0;
    end else begin
      if (~RST_in && drp_updt) 
        drp_updt <= 1'b0;
      
      if (DEN_in == 1) begin
        valid_daddr = addr_is_valid(DADDR_in);
        
        if (drp_lock == 1) begin
          $display("Error: [Unisim %s-14] DEN is high at time %t. Need wait for DRDY signal before next read/write operation through DRP. Instance %m ", MODULE_NAME, $time);
        end else begin
          drp_lock <= 1;
          drp_lock_lat_cnt <= drp_lock_lat_cnt + 1;
          daddr_lat <= DADDR_in;
        end
        
        if (~valid_daddr) 
          $display("Warning: [Unisim %s-15] Address DADDR=%b is unsupported at time %t. Instance %m ", MODULE_NAME, DADDR_in, $time);
        
        if (DWE_in == 1) begin          // write process
          if (rst_int == 1) begin
//            if (valid_daddr) dr_sram[DADDR_in] <= DI_in;
            if (valid_daddr || drp_updt) 
              drp_updt <= 1'b1;
            case ({DADDR_in,2'b00})
              8'h28: begin // = 16'h0; 
                     $display("Warning: [Unisim %s-6] Write address DADDR=%b is unused at time %t. Instance %m.", MODULE_NAME, DADDR_in, $time);
                     end
              8'h2c: begin // = 16'h0; 
                     $display("Warning: [Unisim %s-6] Write address DADDR=%b is unused at time %t. Instance %m.", MODULE_NAME, DADDR_in, $time);
                     end
              8'h30: begin 
                     {clkoutphy_divmode,clkfbout_prediv2, clkfbout_mx[1:0], clkfbout_en, clkfbout_e, clkfbout_dt[7:0]} = DI_in[15:0];
                     end
              8'h34: begin 
                     {clkfbout_ht[7:0], clkfbout_lt[7:0]} = DI_in;
                     end
              8'h38: begin 
                     {clk0_p5_fedge, clk0_start_h, clk0_p5_en} = DI_in[15:13];
                     {clk0_e, clk0_dt[7:0]} = DI_in[8:0];
                     end
              8'h3c: begin
                     {clk0_ht[7:0], clk0_lt[7:0]} = DI_in[15:0];
                     end
              8'h40: begin 
                     {clk1_p5_fedge, clk1_start_h, clk1_p5_en} = DI_in[15:13];
                     {clk1_e, clk1_dt[7:0]} = DI_in[8:0];
                     end
              8'h44: begin
                     {clk1_ht[7:0], clk1_lt[7:0]} = DI_in[15:0];
                     end
              8'h48: begin
                     {clk2_p5_fedge, clk2_start_h, clk2_p5_en} = DI_in[15:13];
                     {clk2_e, clk2_dt[7:0]} = DI_in[8:0];
                     end
              8'h4c: begin 
                     {clk2_ht[7:0], clk2_lt[7:0]} = DI_in[15:0];
                     end
              8'h50: begin
                     {clk3_p5_fedge, clk3_start_h, clk3_p5_en} = DI_in[15:13];
                     {clk3_e, clk3_dt[7:0]} = DI_in[8:0];
                     end
              8'h54: begin
                     {clk3_ht[7:0], clk3_lt[7:0]} = DI_in[15:0];
                     end
              8'h58: begin //RESERVED 
                     $display("Warning: [Unisim %s-6] Write address DADDR=%b is unused at time %t. Instance %m.", MODULE_NAME, DADDR_in, $time);
                     end
              8'h5c: begin  //RESERVED
                     $display("Warning: [Unisim %s-6] Write address DADDR=%b is unused at time %t. Instance %m.", MODULE_NAME, DADDR_in, $time);
                     end
              8'h60: begin //RESERVED
                     $display("Warning: [Unisim %s-6] Write address DADDR=%b is unused at time %t. Instance %m.", MODULE_NAME, DADDR_in, $time);
                     end
              8'h64: begin //RESERVED
                     $display("Warning: [Unisim %s-6] Write address DADDR=%b is unused at time %t. Instance %m.", MODULE_NAME, DADDR_in, $time);
                     end
              8'h68: begin  //RESERVED
                     $display("Warning: [Unisim %s-6] Write address DADDR=%b is unused at time %t. Instance %m.", MODULE_NAME, DADDR_in, $time);
                     end
              8'h6c: begin //RESERVED
                     $display("Warning: [Unisim %s-6] Write address DADDR=%b is unused at time %t. Instance %m.", MODULE_NAME, DADDR_in, $time);
                     end
              8'h70: begin //RESERVED
                     $display("Warning: [Unisim %s-6] Write address DADDR=%b is unused at time %t. Instance %m.", MODULE_NAME, DADDR_in, $time);
                     end
              8'h74: begin //RESERVED
                     $display("Warning: [Unisim %s-6] Write address DADDR=%b is unused at time %t. Instance %m.", MODULE_NAME, DADDR_in, $time);
                     end
              8'h78: begin 
                     pll_cp[3:0] = DI_in[3:0];
                     end
              8'h7c: begin 
                     {deskew_en, deskew_dly_path, deskew_dly_en, deskew_dly[5:0]} = DI_in[8:0]; 
                     end
              8'h80: begin 
                     divclk_e = DI_in[10];
                     {deskew_en_2nd, deskew_dly_path_2nd, deskew_dly_en_2nd, deskew_dly_2nd[5:0]} = DI_in[8:0];
                     end
              8'h84: begin 
                     {divclk_ht[7:0], divclk_lt[7:0]} = DI_in[15:0];
                     end
              8'h88: begin // RESERVED
                     $display("Warning: [Unisim %s-6] Write address DADDR=%b is unused at time %t. Instance %m.", MODULE_NAME, DADDR_in, $time);
                     end
              8'h8c: begin // RESERVED
                     $display("Warning: [Unisim %s-6] Write address DADDR=%b is unused at time %t. Instance %m.", MODULE_NAME, DADDR_in, $time);
                     end
              8'h90: begin // RESERVED
                     $display("Warning: [Unisim %s-6] Write address DADDR=%b is unused at time %t. Instance %m.", MODULE_NAME, DADDR_in, $time);
                     end
              8'h94: begin 
                     {clk1_pi,clk1_intp_sel} = DI_in[14:8];
                     {clk0_pi,clk0_intp_sel} = DI_in[6:0];
                     end
              8'h98: begin
                     {clk3_pi,clk3_intp_sel} = DI_in[14:8];
                     {clk2_pi,clk2_intp_sel} = DI_in[6:0];
                     end
              8'h9c: begin 
                     pll_lfhf = DI_in[11:10];
                     end
              8'ha0: begin 
                     {lock_fb_dly[4:0],lock_cnt[9:0]} = DI_in[14:0];
                     end
              8'ha4: begin
                     {lock_ref_dly[4:0],lock_sat_high[9:0]} = DI_in[14:0];
                     end
              8'ha8: begin // RESERVED
                     $display("Warning: [Unisim %s-6] Write address DADDR=%b is unused at time %t. Instance %m.", MODULE_NAME, DADDR_in, $time);
                     end
              8'hac: begin 
                     pll_res[3:0] = DI_in[4:1];
                     end
              8'hb0: begin // RESERVED
                     $display("Warning: [Unisim %s-6] Write address DADDR=%b is unused at time %t. Instance %m.", MODULE_NAME, DADDR_in, $time);
                     end
              8'hb4: begin // RESERVED
                     $display("Warning: [Unisim %s-6] Write address DADDR=%b is unused at time %t. Instance %m.", MODULE_NAME, DADDR_in, $time);
                     end
              8'hb8: begin // RESERVED
                     $display("Warning: [Unisim %s-6] Write address DADDR=%b is unused at time %t. Instance %m.", MODULE_NAME, DADDR_in, $time);
                     end
              8'hbc: begin // RESERVED
                     $display("Warning: [Unisim %s-6] Write address DADDR=%b is unused at time %t. Instance %m.", MODULE_NAME, DADDR_in, $time);
                     end
              8'hc0: begin // RESERVED
                     $display("Warning: [Unisim %s-6] Write address DADDR=%b is unused at time %t. Instance %m.", MODULE_NAME, DADDR_in, $time);
                     end
              8'hc4: begin 
                     unlock_cnt = DI_in[9:0];
                     end
              9'hc8: begin // RESERVED
                     $display("Warning: [Unisim %s-6] Write address DADDR=%b is unused at time %t. Instance %m.", MODULE_NAME, DADDR_in, $time);
                     end
              8'hcc: begin // RESERVED
                     $display("Warning: [Unisim %s-6] Write address DADDR=%b is unused at time %t. Instance %m.", MODULE_NAME, DADDR_in, $time);
                     end
              8'hd0: begin // RESERVED
                     $display("Warning: [Unisim %s-6] Write address DADDR=%b is unused at time %t. Instance %m.", MODULE_NAME, DADDR_in, $time);
                     end
              default: begin
                    $display("Warning: [Unisim %s-6] Address DADDR=%b is unsupported at time %t. Instance %m.", MODULE_NAME, DADDR_in, $time);
                       end
            endcase
          end else begin
            $display("Error: [Unisim %s-18] RST is low at time %t. RST need to be high when changing paramters through DRP. Instance %m", MODULE_NAME, $time);
          end
        end else begin //DRP read
          case ({DADDR_in,2'b00})
            8'h28: DO_out = 16'd0; // RESERVED
            8'h2c: DO_out = 16'd0; // RESERVED
            8'h30: DO_out = {clkoutphy_divmode, clkfbout_prediv2, 2'b01, clkfbout_en, clkfbout_e, clkfbout_dt[7:0]}; // RESERVED[31:13]
            8'h34: DO_out = {clkfbout_ht[7:0], clkfbout_lt[7:0]}; 
            8'h38: DO_out = {clk0_p5_fedge, clk0_start_h, clk0_p5_en, clk0_en, clk0_prediv2, clk0_mx[1:0], clk0_e, clk0_dt[7:0]};
            8'h3c: DO_out = {clk0_ht[7:0], clk0_lt[7:0]}; 
            8'h40: DO_out = {clk1_p5_fedge, clk1_start_h, clk1_p5_en, clk1_en, clk1_prediv2, clk1_mx[1:0], clk1_e, clk1_dt[7:0]};
            8'h44: DO_out = {clk1_ht[7:0], clk1_lt[7:0]}; 
            8'h48: DO_out = {clk2_p5_fedge, clk2_start_h, clk2_p5_en, clk2_en, clk2_prediv2, clk2_mx[1:0], clk2_e, clk2_dt[7:0]};
            8'h4c: DO_out = {clk2_ht[7:0], clk2_lt[7:0]}; 
            8'h50: DO_out = {clk3_p5_fedge, clk3_start_h, clk3_p5_en, clk3_en, clk3_prediv2, clk3_mx[1:0], clk3_e, clk3_dt[7:0]};
            8'h54: DO_out = {clk3_ht[7:0], clk3_lt[7:0]}; 
            8'h58: DO_out = 16'd0; // RESERVED
            8'h5c: DO_out = 16'd0; // RESERVED
            8'h60: DO_out = 16'd0; // RESERVED
            8'h64: DO_out = 16'd0; // RESERVED
            8'h68: DO_out = 16'd0; // RESERVED
            8'h6c: DO_out = 16'd0; // RESERVED
            8'h70: DO_out = 16'd0; // RESERVED
            8'h74: DO_out = 16'd0; // RESERVED
            8'h78: DO_out = {12'h002, pll_cp};
            8'h7c: DO_out = {7'd0, deskew_en, deskew_dly_path, deskew_dly_en, deskew_dly[5:0]};
            8'h80: DO_out = {5'd0, divclk_e, 1'b0, deskew_en_2nd, deskew_dly_path_2nd, deskew_dly_en_2nd, deskew_dly_2nd[5:0]};
            8'h84: DO_out = {divclk_ht[7:0], divclk_lt[7:0]}; // RSVD[31:16] DIVCLK_HT[15:8], DIVCLK_LT[7:0]
            8'h88: DO_out = 16'd0; // RESERVED
            8'h8c: DO_out = 16'd0; // RESERVED
            8'h90: DO_out = 16'd0; // RESERVED
            8'h94: DO_out = {1'b0,clk1_pi,clk1_intp_sel,1'b0,clk0_pi,clk0_intp_sel}; 
            8'h98: DO_out = {1'b0,clk3_pi,clk3_intp_sel,1'b0,clk2_pi,clk2_intp_sel}; 
            8'h9c: DO_out = {4'd0, pll_lfhf, 10'h280};
            8'ha0: DO_out = {1'b0, lock_fb_dly[4:0], lock_cnt[9:0]};
            8'ha4: DO_out = {1'b0, lock_ref_dly[4:0],lock_sat_high[9:0]}; 
            8'ha8: DO_out = 16'd0; // RESERVED
            8'hac: DO_out = {11'd0, pll_res,1'b0};
            8'hb0: DO_out = 16'd0; // RESERVED
            8'hb4: DO_out = 16'd0; // RESERVED
            8'hb8: DO_out = 16'd0; // RESERVED
            8'hbc: DO_out = 16'd0; // RESERVED
            8'hc0: DO_out = 16'd0; // RESERVED
            8'hc4: DO_out = {6'd0, unlock_cnt[9:0]};
            9'hc8: DO_out = 16'd0; // RESERVED
            8'hcc: DO_out = 16'd0; // RESERVED
            8'hd0: DO_out = 16'd0; // RESERVED
          endcase
        end
    end  //DEN
    if ( drp_lock == 1) begin
       if (drp_lock_lat_cnt < drp_lock_lat) begin
          drp_lock_lat_cnt <= drp_lock_lat_cnt + 1;
       end else begin
          drp_lock <= 0;
          DRDY_out <= 1;
          drp_lock_lat_cnt <= 0;
       end
    end
    if (DRDY == 1) 
      DRDY_out <= 0;
  end

  function addr_is_valid;
  input [6:0] daddr_in;
  begin
    addr_is_valid = 1'b1;
    for (i=0; i<=6; i=i+1)
      if (daddr_in[i] != 0 && daddr_in[i] != 1) addr_is_valid = 1'b0;
  end
  endfunction

  always @(posedge clkpll or posedge rst_int)
    if (rst_int) begin
      clkin_period[0] <= period_clkin;
      clkin_period[1] <= period_clkin;
      clkin_period[2] <= period_clkin;
      clkin_period[3] <= period_clkin;
      clkin_period[4] <= period_clkin;
      clkout_en_pre <= 0;
      clkin_lock_cnt <= 0;
      pll_locked <= 0;
      clkout_locked <= 0;
      unlock_recover <= 0;
      pll_locked_delay_cnt <= 0;
    end else begin
      clkin_edge <= $time;
      if (clkin_edge != 0 && CLKINSTOPPED_out == 0) begin 
         clkin_period[4] <= clkin_period[3];
         clkin_period[3] <= clkin_period[2];
         clkin_period[2] <= clkin_period[1];
         clkin_period[1] <= clkin_period[0];
         clkin_period[0] <= $time - clkin_edge;
      end

      if ( ~glblGSR && (clkin_lock_cnt < lock_cnt_max) && (~pll_unlock || unlock_recover) )
         clkin_lock_cnt <= clkin_lock_cnt + 1;
      else if (pll_unlock == 1 && clkout_locked ==1 ) begin
         clkin_lock_cnt <= lock_cnt_max - 6;
         unlock_recover <= 1;
      end
      if ( clkin_lock_cnt >= pll_lock_time && pll_unlock == 0)
         pll_locked <= 1;
      if ( clkin_lock_cnt == lock_period_time )
         lock_period <= 1;
      if (((clkin_lock_cnt >= clkout_en_time) && pll_locked == 1)) begin
         clkout_en_pre <= 1;
      end
      if (unlock_recover ==1 && clkin_lock_cnt  >= lock_cnt_max)
         unlock_recover <= 0;
      if ((clkin_lock_cnt >= locked_en_time) && (pll_locked_delay_cnt >= pll_locked_delay) && clkout_en == 1) begin
         clkout_locked <= 1;
      end else if (pll_locked_delay_cnt < pll_locked_delay) begin
         pll_locked_delay_cnt <= pll_locked_delay_cnt + 1;
         clkout_locked <= 0;
      end
    end

  always @(*)
    if (rst_int == 0) begin
        clkout_en_time = md_product + m_product + pll_lock_time;
        locked_en_time = md_product +  clkout_en_time + 2;
      lock_cnt_max = locked_en_time + 16;
    end

  always @(rst_int or clkout_locked or pll_unlock or unlock_recover) begin
    if ((rst_int == 1) && (LOCKED !== 1'b0))
      LOCKED_out <= #1000 0;
    else if ((clkout_locked && ~pll_unlock && ~unlock_recover) === 1'b1)
      LOCKED_out <= 1'b1;
    else
      LOCKED_out <= 1'b0;
  end

  always @(clkin_edge) begin
    if (clkin_period[0] > clkin_period[1])
        clkin_period_tmp = clkin_period[0] - clkin_period[1];
    else
        clkin_period_tmp = clkin_period[1] - clkin_period[0];
    if ( (clkin_period[0] != period_avg) && (clkin_period[0] < 1.5 * period_avg || clkin_period_tmp <= 300) ) 
      period_avg = (clkin_period[0] + clkin_period[1] + clkin_period[2]
                 + clkin_period[3] + clkin_period[4])/5;
  end

  always @(period_avg or divclk_div or clkfbout_div) begin
    m_product = clkfbout_div;
    period_fbout = period_avg * divclk_div;
    period_vco_rl = 1.0 * period_fbout / clkfbout_div;
    period_vco_rl_half = period_vco_rl / 2.0;
    pll_locked_delay = (period_fbout * clkfbout_div) / period_avg;
  end

  always @ (negedge RST_in) begin
    if (drp_updt) begin
      
      //~~~~~~~~~~~~~~~~~~~~~~~~~
      clkout_name = "CLKFBOUT";
      mc_to_attr_fbout (clkfbout_dt, clkfbout_ht, clkfbout_lt, clkfbout_e, 
                        clkfbout_div, clkfb_out_phase); 
  
      //reverse calculations for sanity check
      attr_to_mc (clkout_name, clkfbout_div, clkfb_out_phase,0.5,0, 
                pi_dummy, clkfbout_e_revc, clkfbout_dt_revc, clkfbout_ht_revc, clkfbout_lt_revc,
                p5_fedge_dummy, p5_en_dummy,start_h_dummy   );

      //if({clkfbout_dt, clkfbout_ht, clkfbout_lt, clkfbout_e} !=
      //   {clkfbout_dt_revc,clkfbout_ht_revc, clkfbout_lt_revc,clkfbout_e_revc})
      //   $display("Warning: [Unisim %s-26] Illegal values for %0s. DRP Write doesn't match reverse calculations.\n\
      //     {clkfbout_dt, clkfbout_ht, clkfbout_lt, clkfbout_e} \n\
      //     written: {%0d,%0d,%0d,%0d} reverse calculated: {%0d,%0d,%0d,%0d} @%0t", MODULE_NAME,clkout_name,
      //     clkfbout_dt, clkfbout_ht, clkfbout_lt, clkfbout_e,
      //     clkfbout_dt_revc,clkfbout_ht_revc, clkfbout_lt_revc,clkfbout_e_revc,$time);

      //~~~~~~~~~~~~~~~~~~~~~~~~~
      clkout_name = "CLKOUT0";
      mc_to_attr (clkout_name, clk0_prediv2, clk0_pi, clk0_dt, clk0_ht, clk0_lt, clk0_e, 
                  clk0_p5_fedge, clk0_p5_en, clk0_start_h,
                  clk0_div, clk0_phase, clk0_duty);
      ht_calc(clk0_div,clk0_duty,clk0_dt,clk0_start_h,clk0_cnt_ht,clk0_cnt_max,clk0_dt_int);

      //reverse calculations for sanity check
      attr_to_mc(clkout_name, clk0_div, clk0_phase, clk0_duty, clk0_prediv2,
                 clk0_pi_revc, clk0_e_revc, clk0_dt_revc,  clk0_ht_revc, clk0_lt_revc, 
                 clk0_p5_fedge_revc, clk0_p5_en_revc, clk0_start_h_revc   );
      if({clk0_pi, clk0_e, clk0_dt, clk0_ht, clk0_lt,clk0_p5_fedge, clk0_p5_en, clk0_start_h} !=
         {clk0_pi_revc, clk0_e_revc, clk0_dt_revc,  clk0_ht_revc, clk0_lt_revc,clk0_p5_fedge_revc,clk0_p5_en_revc,clk0_start_h_revc})
         $display("Warning: [Unisim %s-26] Illegal values for %0s. DRP Write doesn't match calculated.\n\
           {clk0_pi, clk0_e, clk0_dt, clk0_ht, clk0_lt,clk0_p5_fedge, clk0_p5_en, clk0_start_h} \n\
           written: {%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d} reverse calculated: {%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d} @%0t", MODULE_NAME,clkout_name,
         clk0_pi, clk0_e, clk0_dt, clk0_ht, clk0_lt,clk0_p5_fedge, clk0_p5_en, clk0_start_h,
         clk0_pi_revc, clk0_e_revc, clk0_dt_revc,  clk0_ht_revc, clk0_lt_revc,clk0_p5_fedge_revc,clk0_p5_en_revc,clk0_start_h_revc, $time);

      //~~~~~~~~~~~~~~~~~~~~~~~~~
      clkout_name = "CLKOUT1";
      mc_to_attr (clkout_name, clk1_prediv2, clk1_pi, clk1_dt, clk1_ht, clk1_lt, clk1_e, 
                  clk1_p5_fedge, clk1_p5_en, clk1_start_h,
                  clk1_div, clk1_phase, clk1_duty);
      ht_calc(clk1_div,clk1_duty,clk1_dt,clk1_start_h,clk1_cnt_ht,clk1_cnt_max,clk1_dt_int);

      //reverse calculations for sanity check
      attr_to_mc(clkout_name, clk1_div, clk1_phase, clk1_duty, clk1_prediv2,
                 clk1_pi_revc, clk1_e_revc, clk1_dt_revc,  clk1_ht_revc, clk1_lt_revc, 
                 clk1_p5_fedge_revc, clk1_p5_en_revc, clk1_start_h_revc   );
      if({clk1_pi, clk1_e, clk1_dt, clk1_ht, clk1_lt,clk1_p5_fedge, clk1_p5_en, clk1_start_h} !=
         {clk1_pi_revc, clk1_e_revc, clk1_dt_revc,  clk1_ht_revc, clk1_lt_revc,clk1_p5_fedge_revc,clk1_p5_en_revc,clk1_start_h_revc})
         $display("Warning: [Unisim %s-26] Illegal values for %0s. DRP Write doesn't match reverse calculations.\n\
           {clk1_pi, clk1_e, clk1_dt, clk1_ht, clk1_lt,clk1_p5_fedge, clk1_p5_en, clk1_start_h} \n\
           written: {%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d} reverse calculated: {%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d} @%0t", MODULE_NAME,clkout_name,
         clk1_pi, clk1_e, clk1_dt, clk1_ht, clk1_lt,clk1_p5_fedge, clk1_p5_en, clk1_start_h,
         clk1_pi_revc, clk1_e_revc, clk1_dt_revc,  clk1_ht_revc, clk1_lt_revc,clk1_p5_fedge_revc,clk1_p5_en_revc,clk1_start_h_revc,$time);
      
      //~~~~~~~~~~~~~~~~~~~~~~~~~
      clkout_name = "CLKOUT2";
      mc_to_attr (clkout_name, clk2_prediv2, clk2_pi, clk2_dt, clk2_ht, clk2_lt, clk2_e, 
                  clk2_p5_fedge, clk2_p5_en, clk2_start_h,
                  clk2_div, clk2_phase, clk2_duty);
      ht_calc(clk2_div,clk2_duty,clk2_dt,clk2_start_h,clk2_cnt_ht,clk2_cnt_max,clk2_dt_int);

      //reverse calculations for sanity check
      attr_to_mc(clkout_name, clk2_div, clk2_phase, clk2_duty, clk2_prediv2,
                 clk2_pi_revc, clk2_e_revc, clk2_dt_revc,  clk2_ht_revc, clk2_lt_revc, 
                 clk2_p5_fedge_revc, clk2_p5_en_revc, clk2_start_h_revc   );
      if({clk2_pi, clk2_e, clk2_dt, clk2_ht, clk2_lt,clk2_p5_fedge, clk2_p5_en, clk2_start_h} !=
         {clk2_pi_revc, clk2_e_revc, clk2_dt_revc,  clk2_ht_revc, clk2_lt_revc,clk2_p5_fedge_revc,clk2_p5_en_revc,clk2_start_h_revc})
         $display("Warning: [Unisim %s-26] Illegal values for %0s. DRP Write doesn't match reverse calculations\n\
           {clk2_pi, clk2_e, clk2_dt, clk2_ht, clk2_lt,clk2_p5_fedge, clk2_p5_en, clk2_start_h} \n\
           written: {%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d} reverse calculated: {%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d} @%0t", MODULE_NAME,clkout_name,
         clk2_pi, clk2_e, clk2_dt, clk2_ht, clk2_lt,clk2_p5_fedge, clk2_p5_en, clk2_start_h,
         clk2_pi_revc, clk2_e_revc, clk2_dt_revc,  clk2_ht_revc, clk2_lt_revc,clk2_p5_fedge_revc,clk2_p5_en_revc,clk2_start_h_revc,$time);

      //~~~~~~~~~~~~~~~~~~~~~~~~~
      clkout_name = "CLKOUT3";
      mc_to_attr (clkout_name, clk3_prediv2, clk3_pi, clk3_dt, clk3_ht, clk3_lt, clk3_e, 
                  clk3_p5_fedge, clk3_p5_en, clk3_start_h,
                  clk3_div, clk3_phase, clk3_duty);
      ht_calc(clk3_div,clk3_duty,clk3_dt,clk3_start_h,clk3_cnt_ht,clk3_cnt_max,clk3_dt_int);

      //reverse calculations for sanity check
      attr_to_mc(clkout_name, clk3_div, clk3_phase, clk3_duty, clk3_prediv2,
                 clk3_pi_revc, clk3_e_revc, clk3_dt_revc,  clk3_ht_revc, clk3_lt_revc, 
                 clk3_p5_fedge_revc, clk3_p5_en_revc, clk3_start_h_revc   );
      if({clk3_pi, clk3_e, clk3_dt, clk3_ht, clk3_lt,clk3_p5_fedge, clk3_p5_en, clk3_start_h} !=
         {clk3_pi_revc, clk3_e_revc, clk3_dt_revc,  clk3_ht_revc, clk3_lt_revc,clk3_p5_fedge_revc,clk3_p5_en_revc,clk3_start_h_revc})
         $display("Warning: [Unisim %s-26] Illegal values for %0s. DRP Write doesn't match calculated.\n\
           {clk3_pi, clk3_e, clk3_dt, clk3_ht, clk3_lt,clk3_p5_fedge, clk3_p5_en, clk3_start_h} \n\
           written: {%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d} reverse calculated: {%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d} @%0t", MODULE_NAME,clkout_name,
         clk3_pi, clk3_e, clk3_dt, clk3_ht, clk3_lt,clk3_p5_fedge, clk3_p5_en, clk3_start_h,
         clk3_pi_revc, clk3_e_revc, clk3_dt_revc,  clk3_ht_revc, clk3_lt_revc,clk3_p5_fedge_revc,clk3_p5_en_revc,clk3_start_h_revc, $time);

      //~~~~~~~~~~~~~~~~~~~~~~~~~
      clkout_name = "DIVCLK";
      mc_to_attr_div (divclk_ht,divclk_lt,divclk_e, divclk_div);
    end
  end

  always @(period_vco_rl or ps_in_ps)
  if (fps_en == 1) begin
    period_ps_old = period_ps;
    if (ps_in_ps < 0)
      period_ps = period_vco_rl + ps_in_ps * period_vco_rl / 32.0;
    else if ((ps_in_ps == 0) && PSINCDEC_in == 0)
      period_ps = 0;
    else
      period_ps = ps_in_ps * period_vco_rl / 32.0;
  end


  always @(posedge clkinstopped_out1 or posedge rst_int)
    if (rst_int)
      CLKINSTOPPED_out <= 0;
    else begin
     CLKINSTOPPED_out <= 1;
    end

  always @(posedge clkpll_dly) 
    if (pll_locked == 1 ) begin
      clkvco_free = 1'b1;
      halfperiod_sum = 0.0;
      halfperiod = 0;
        if (m_product > 1) begin
          for (ik11=1; ik11 < m_product; ik11=ik11+1) begin
            if (rst_int) ik11 = m_product;
            halfperiod_sum = halfperiod_sum + period_vco_rl_half - halfperiod;
            halfperiod = $rtoi(halfperiod_sum);
            #halfperiod clkvco_free = 1'b0;
            if (clkvco_cnt == 4'h0) clkout_en <= clkout_en_pre;
            halfperiod_sum = halfperiod_sum + period_vco_rl_half - halfperiod;
            halfperiod = $rtoi(halfperiod_sum);
            #halfperiod clkvco_free = 1'b1;
          end
        end
      halfperiod_sum = halfperiod_sum + period_vco_rl_half - halfperiod;
      halfperiod = $rtoi(halfperiod_sum);
      #halfperiod clkvco_free = 1'b0;
      
      if(divclk_div>clkfbout_div) 
        #(period_vco_rl_half -1);

      if (clkvco_cnt == 4'h0) begin
        clkout_en <= clkout_en_pre;
      end
    end else begin
      clkout_en <= 1'b0;
      clkvco_free = 1'b0;
      halfperiod_sum = 0.0;
      halfperiod = 0;
    end

   always @(*) clkvco <= #(clkvco_delay) clkvco_free;

   always @(*) clkpll_dly <= #(clkpll_delay) clkpll;
  always @(posedge PSCLK_in or posedge rst_int)
    if (rst_int) begin
      ps_in_ps <= ps_in_init;
      ps_cnt <= 0;
      psen_w <= 0;
      ps_lock <= 0;
    end else if (fps_en == 1) begin
     if (PSEN_in) begin
       if (psen_w == 1)
        $display("Error: [Unisim %s-23] PSEN is active more than 1 PSCLK period at time %t. PSEN must be active for only one PSCLK period. Instance %m ", MODULE_NAME, $time);

       psen_w <= 1;
       if (ps_lock == 1)
        $display("Warning: [Unisim %s-24] Please wait for PSDONE signal at time %t before adjusting the Phase Shift. Instance %m ", MODULE_NAME, $time);
       else if (PSINCDEC_in == 1) begin
           if (ps_cnt < ps_max)
              ps_cnt <= ps_cnt + 1;
           else
              ps_cnt <= 0;

           if (ps_in_ps < ps_max)
              ps_in_ps <= ps_in_ps + 1;
           else
              ps_in_ps <= 0;

           ps_lock <= 1;
       end
       else if (PSINCDEC_in == 0) begin
           ps_cnt_neg = (-1) * ps_cnt;
           ps_in_ps_neg = (-1) * ps_in_ps;
           if (ps_cnt_neg < ps_max)
              ps_cnt <= ps_cnt - 1;
           else
              ps_cnt <= 0;

           if (ps_in_ps_neg < ps_max)
              ps_in_ps <= ps_in_ps - 1;
           else
              ps_in_ps <= 0;

           ps_lock <= 1;
       end
     end
     else
        psen_w <= 0;

     if ( PSDONE == 1'b1)
            ps_lock <= 0;
  end

  always @(posedge ps_lock)
    if (fps_en == 1) begin
        @(posedge PSCLK_in)
        @(posedge PSCLK_in)
        @(posedge PSCLK_in)
        @(posedge PSCLK_in)
        @(posedge PSCLK_in)
        @(posedge PSCLK_in)
        @(posedge PSCLK_in)
        @(posedge PSCLK_in)
        @(posedge PSCLK_in)
        @(posedge PSCLK_in)
        @(posedge PSCLK_in)
            PSDONE_out = 1'b1;
            @(posedge PSCLK_in);
               PSDONE_out = 1'b0;
  end

  always @(*) clk0_delay_next = ((clk0_pi * period_vco_rl) / 32.0) + (clk0_fps_en*period_ps) ;//+ ((clk0_pi>0) * clk0_start_h * period_vco_rl);
  always @(*) clk1_delay_next = ((clk1_pi * period_vco_rl) / 32.0) + (clk1_fps_en*period_ps) ;//+ ((clk1_pi>0) * clk1_start_h * period_vco_rl);
  always @(*) clk2_delay_next = ((clk2_pi * period_vco_rl) / 32.0) + (clk2_fps_en*period_ps) ;//+ ((clk2_pi>0) * clk2_start_h * period_vco_rl);
  always @(*) clk3_delay_next = ((clk3_pi * period_vco_rl) / 32.0) + (clk3_fps_en*period_ps) ;//+ ((clk3_pi>0) * clk3_start_h * period_vco_rl);

  always @ (posedge clkpll_dly) begin
    if (ps_lock) begin
      if ((period_ps - period_ps_old) > period_vco_rl/2)
        ps_wr_to_max <= 1'b1;
      else
        ps_wr_to_max <= 1'b0;
    end
  end

  always @ (clkpll_dly) begin
    clk0_delay <= clk0_delay_next;
    clk1_delay <= clk1_delay_next;
    clk2_delay <= clk2_delay_next;
    clk3_delay <= clk3_delay_next;
  end

  always @ (clkvco) begin
    if (clk0_dly_cnt > clk0_dt_int) begin
      if (clk0_delay == 0) begin clk0in = clkvco;
      end else if (clk0_fps_en && ps_wr_to_max && ~clkvco) begin
        clk0in <= #(period_vco_rl + clk0_delay) 1'b0;
      end else begin
        clk0in <= #clk0_delay clkvco;
      end
    end else clk0in = 1'b0;
  end

  always @ (clkvco) begin
    if (clk1_dly_cnt > clk1_dt_int) begin
      if (clk1_delay == 0) begin clk1in = clkvco;
      end else if (clk1_fps_en && ps_wr_to_max && ~clkvco) begin
        clk1in <= #(period_vco_rl + clk1_delay) 1'b0;
      end else begin
        clk1in <= #clk1_delay clkvco;
      end
    end else clk1in = 1'b0;
  end

  always @ (clkvco) begin
    if (clk2_dly_cnt > clk2_dt_int)
      if (clk2_delay == 0) clk2in = clkvco;
      else if (clk2_fps_en && ps_wr_to_max && ~clkvco) begin
        clk2in <= #(period_vco_rl + clk2_delay) 1'b0;
      end else begin
        clk2in <= #clk2_delay clkvco;
      end
    else clk2in = 1'b0;
  end

  always @ (clkvco) begin
    if (clk3_dly_cnt > clk3_dt_int)
      if (clk3_delay == 0) clk3in = clkvco;
      else if (clk3_fps_en && ps_wr_to_max && ~clkvco) begin
        clk3in <= #(period_vco_rl + clk3_delay) 1'b0;
      end else begin
        clk3in <= #clk3_delay clkvco;
      end
    else clk3in = 1'b0;
  end


  assign clk0ps_en = clkout_en;
  assign clk1ps_en = clkout_en;
  assign clk2ps_en = clkout_en;
  assign clk3ps_en = clkout_en;

 always  @(negedge clkvco or posedge rst_in_o)
   if (rst_in_o)
     clk0_dly_cnt <= 6'b0;
   else if (clkout_en == 1 && clk0_en == 1) begin
     if (clk0_dly_cnt <= clk0_dt_int)
       clk0_dly_cnt <= clk0_dly_cnt + 1;
   end

 always  @(negedge clkvco or posedge rst_in_o)
   if (rst_in_o)
     clk1_dly_cnt <= 6'b0;
   else if (clkout_en == 1 && clk1_en == 1) begin
     if (clk1_dly_cnt <= clk1_dt_int)
       clk1_dly_cnt <= clk1_dly_cnt + 1;
   end

 always  @(negedge clkvco or posedge rst_in_o)
   if (rst_in_o)
     clk2_dly_cnt <= 6'b0;
   else if (clkout_en == 1'b1 && clk2_en == 1'b1) begin
     if (clk2_dly_cnt <= clk2_dt_int)
       clk2_dly_cnt <= clk2_dly_cnt + 1;
   end

 always  @(negedge clkvco or posedge rst_in_o)
   if (rst_in_o)
     clk3_dly_cnt <= 6'b0;
   else if (clkout_en == 1 && clk3_en == 1) begin
     if (clk3_dly_cnt <= clk3_dt_int)
       clk3_dly_cnt <= clk3_dly_cnt + 1;
   end

  always @(posedge clk0in or negedge clk0in or posedge rst_in_o)
    if (rst_in_o || ~clk0ps_en) begin
      clk0_cnt <= 8'b0;
      CLKOUT0_out = 0;
    end
    else if(clk0_div==1'b1)
        CLKOUT0_out = ~CLKOUT0_out;
    else begin
      if (clk0_cnt < clk0_cnt_max)
        clk0_cnt <= clk0_cnt + 1;
      else
        clk0_cnt <= 8'b0; 
      if (clk0_cnt < clk0_cnt_ht)
        CLKOUT0_out = 1;
      else
        CLKOUT0_out = 0;
    end

  always @(posedge clk1in or negedge clk1in or posedge rst_in_o)
    if (rst_in_o || ~clk1ps_en || ~pll_locked) begin
      clk1_cnt <= 8'b0;
      CLKOUT1_out = 0;
    end
    else if(clk1_div==1'b1)
        CLKOUT1_out = ~CLKOUT1_out;
    else begin
      if (clk1_cnt < clk1_cnt_max)
        clk1_cnt <= clk1_cnt + 1;
      else
        clk1_cnt <= 8'b0; 
      if (clk1_cnt < clk1_cnt_ht)
        CLKOUT1_out = 1;
      else
        CLKOUT1_out = 0;
    end

  always @(posedge clk2in or negedge clk2in or posedge rst_in_o)
    if (rst_in_o || ~clk2ps_en || ~pll_locked) begin
      clk2_cnt <= 8'b0;
      CLKOUT2_out = 0;
    end
    else if(clk2_div==1'b1)
        CLKOUT2_out = ~CLKOUT2_out;
    else begin
      if (clk2_cnt < clk2_cnt_max)
        clk2_cnt <= clk2_cnt + 1;
      else
        clk2_cnt <= 8'b0; 
      if (clk2_cnt < clk2_cnt_ht)
        CLKOUT2_out = 1;
      else
        CLKOUT2_out = 0;
    end

  always @(posedge clk3in or negedge clk3in or posedge rst_in_o)
    if (rst_in_o || ~clk3ps_en || ~pll_locked) begin
      clk3_cnt <= 8'b0;
      CLKOUT3_out = 0;
    end
    else if(clk3_div==1'b1)
        CLKOUT3_out = ~CLKOUT3_out;
    else begin
      if (clk3_cnt < clk3_cnt_max)
        clk3_cnt <= clk3_cnt + 1;
      else
        clk3_cnt <= 8'b0; 
      if (clk3_cnt < clk3_cnt_ht)
        CLKOUT3_out = 1;
      else
        CLKOUT3_out = 0;
    end


  always @(posedge clkvco or posedge rst_int) 
  begin
    if (rst_int) begin
      clkvco_cnt <= 4'h0;
    end else begin
      clkvco_cnt <= clkvco_cnt - 4'h1;
    end
  end
 
  assign clkvco_by8 = clkvco_cnt[2];

  always @(*) begin
    CLKOUTPHY_out = xiphyen_sync && 
                    ((clkvco_cnt[3] && (CLKOUTPHY_DIVIDE_BIN == CLKOUTPHY_DIVIDE_DIV16)) ||
                     (clkvco_cnt[2] && (CLKOUTPHY_DIVIDE_BIN == CLKOUTPHY_DIVIDE_DIV8 )) ||
                     (clkvco_cnt[1] && (CLKOUTPHY_DIVIDE_BIN == CLKOUTPHY_DIVIDE_DIV4 )) ||
                     (clkvco_cnt[0] && (CLKOUTPHY_DIVIDE_BIN == CLKOUTPHY_DIVIDE_DIV2 )) ||
                     (clkvco        && (CLKOUTPHY_DIVIDE_BIN == CLKOUTPHY_DIVIDE_DIV1)));
  end

  always @(negedge clkvco_by8 or posedge rst_int) begin
    if (rst_int) begin
      xiphyen_sync2  <= 1'b0;
      xiphyen_sync1  <= 1'b0;
    end
    else begin
      xiphyen_sync2  <= CLKOUTPHYEN_in;
      xiphyen_sync1  <= xiphyen_sync2;
    end
  end

  always @(negedge clkvco or posedge rst_int) begin
    if (rst_int) begin
      xiphyen_sync  <= 1'b0;
    end
    else if (clkvco_cnt[3:0] == 3'b000) begin
      xiphyen_sync  <= xiphyen_sync1;
    end
  end

  always @(*) clkpll_stopped <= #(period_avg/2) (clkinstopped_out1 || CLKINSTOPPED_out) && ~clkpll_stopped;
  always #(2*period_avg/3+250) clkin_osc = ~rst_int && ~clkin_osc;

  always @(posedge clkpll or negedge clkpll) begin
      clkin_p <= 1;
      clkin_p <= #100 0;
  end

  always @(posedge clkin_osc or posedge rst_int or posedge clkin_p)
      if ((rst_int == 1) || (LOCKED == 1'b0)) begin
        clkinstopped_out1 <= 0;
        clkin_lost_cnt <= 0;
      end
      else if (clkin_p == 1) begin
        if (clkinstopped_out1 == 1) begin
          @(posedge clkpll) begin
          clkinstopped_out1 <= 0;
          clkin_lost_cnt <= 0;
          end
        end
        else begin
           clkinstopped_out1 <= 0;
           clkin_lost_cnt <= 0;
        end
      end
      else if (lock_period) begin
        if (clkin_lost_cnt < clkin_lost_val) begin
           clkin_lost_cnt <= clkin_lost_cnt + 1;
           clkinstopped_out1 <= 0;
        end
        else
           clkinstopped_out1 <= 1;
      end

  always @(posedge clkinstopped_out1 or posedge rst_int)
  begin
    if (rst_int);
    else begin
        $display("Warning: [Unisim %s-12] Input CLKIN is stopped at time %t. Reset is required when input clock returns. Instance %m.", MODULE_NAME, $time);
    end
  end  

  assign pll_unlock = (CLKINSTOPPED_out === 1) || (clkpll_jitter_unlock === 1) || (unlock_recover === 1);

  
// -----------------------------------------------------------
// ----     TASKS --------------------------------------------
// -----------------------------------------------------------

task ht_calc; 
  input  integer   div;
  input real       duty;
  input reg  [7:0] dt; 
  input reg        start_h;
  output integer   cnt_ht;
  output integer   cnt_max;
  output reg [8:0] dt_int;

begin

  cnt_ht = 2*div*duty;
  cnt_max = 2*div - 1;
  dt_int  = dt*2 + start_h;
  
end
endtask //ht_calc

task mc_to_attr;
    input reg [160:1] clkout_name;

    input reg         prediv2;
    input  reg [4:0]  pi;
    input  reg [7:0]  dt;
    input  reg [7:0]  ht;
    input  reg [7:0]  lt;
    input  reg        edg;  // edge. 
    input  reg        p5_fedge;
    input  reg        p5_en;
    input  reg        start_h;
    
    output integer    div;
    output real       phase;
    output real       duty;

begin
  
  if ((ht + lt + edg) == 0)
    div = $rtoi((prediv2 +1) * (1 + $itor(prediv2*p5_en)/2.0 ));
  else 
    div = $rtoi((prediv2 +1) *(ht + lt + edg + $itor(prediv2*p5_en)/2.0 ));

  if (div<=2)
    duty = 0.5;
  else
    duty =  ($itor(ht) + ($itor(edg)/2.0) + ($itor(prediv2*p5_fedge)/4.0))
           / $itor(ht + lt + edg + $itor(prediv2*p5_en)/2.0); 

  phase = 360.0 * ($itor(dt + prediv2*start_h*0.5) * (1+prediv2) + $itor(pi)/32.0) 
          / $itor(div); 

end

endtask //mc_to_attr

task mc_to_attr_fbout;
  input  reg [7:0]  dt;
  input  reg [7:0]  ht;
  input  reg [7:0]  lt;
  input  reg        edg;

  output integer    fbout_mult; //div
  output real       phase;

begin

  if ((ht + lt + edg) == 0)
    fbout_mult = 1;
  else
    fbout_mult = ht + lt + edg;
  
  phase = 360.0 * $itor(dt) / $itor(fbout_mult) ; 

end
endtask // mc_to_attr_fbout

task mc_to_attr_div;
  input  reg [7:0]  ht;
  input  reg [7:0]  lt;
  input  reg        edg;

  output integer    div;

begin

  if ((ht + lt + edg) == 0)
    div = 1;
  else
    div = ht + lt + edg;

end
endtask

task attr_to_mc;
    input reg [160:1]       clkout_name;
    input integer           div;
    input real              phase;
    input real              duty;
    input reg               prediv2;

    output reg [4:0] pi; // Interpolator control
    output reg       edg;  // edge.
    output reg [7:0] dt; //output counter delay setting
    output reg [7:0] ht; //high time
    output reg [7:0] lt; //low time
    output reg       p5_fedge;
    output reg       p5_en;
    output reg       start_h;

    real dt_rl;
    real pi_rl;
    reg [9:0] ht_int; //high time internal
    integer  val_edge;
    reg [8:0] dt_initial;

begin

  start_h = 0;
  p5_en = 0;
  p5_fedge = 0; 
  val_edge = 0;

  dt_rl = 1.0*div*(phase/360.0); //Put phase in terms of decimal number of VCO clock cycles.
  get_int_frac_parts(dt_rl, 32, dt_initial, pi );
  
  get_int_frac_parts((duty*div),2,ht_int,edg );
  ht = ht_int;

  dt = dt_initial;
  
  if(prediv2==1'b1) begin
    get_int_frac_parts((duty*div/2.0), 4, ht, val_edge);
    edg       = val_edge/2;
    p5_fedge  = val_edge%2;
    start_h   = dt_initial%2;
    p5_en     = div%2;
    div       = div/2; // notes: change nDiv value to divided by 2.
    dt        = dt_initial/2;
  end

  // The following two conditional stmts are for when the nearest 0.5 value 
  // is not allowed because of h/w limitations
  // HT cannot be 0
  if (ht == 0 && div>1)
  begin
    ht       = 1;
    edg      = 0;
    p5_fedge = 0;
  end

  // HT and edge cannot be equal to DIVIDE because then LT would need to be 0, fix this 
  if (ht + edg == div) 
  begin
    ht       = div-1;
    edg      = 0; 
    p5_fedge = 0;
   
    if(prediv2==1'b1) begin
      if(div==1 && p5_en==1 && duty>=0.5 ) p5_fedge = 1;
      if(div==1 && p5_en==0 && duty>=0.75) p5_fedge = 1;
    
      if(div>1 && p5_en==1 && duty>=((ht+0.25)/(div+0.5))) p5_fedge = 1;
      if(div>1 && p5_en==0 && duty>=((ht+0.25)/(div+0.0))) p5_fedge = 1;
    end
     
   end

   if(div==1) 
   begin
     ht  = 0;
     edg = 0;
     lt  = 0;
   end 
   else 
     lt = div - ht - edg;

         
end
endtask //attr_to_mc

task get_int_frac_parts;
  input real fDec;
  input integer nPrec;
  output integer nInt;
  output integer nFrac;

  real       dDecPrec;
  integer    nDecPrecInt;
begin
 
   // this task takes a decimal number and splits it into its integer part and
   //  fractional part after rounding it to the nearest 1/precision
   // the fractional part is represented as an integer which when divided by
   //  the precision gives the decimal version of the fractional part
   // ie. int_part and frac_part calculated such that
   //  (int_part + frac_part / precision) is closest possible to input decimal

  dDecPrec = fDec * nPrec;//0.5*3 *2=3
  nDecPrecInt = $rtoi(dDecPrec); //3
  if ((dDecPrec - nDecPrecInt) >= 0.5) begin //3-3=0
    nDecPrecInt = nDecPrecInt + 1; //3
  end

  nInt = nDecPrecInt / nPrec; // 3/2=1
  nFrac = nDecPrecInt - (nInt * nPrec);//3-1*2=1
end
endtask //get_int_frac_parts

task mod_phase;
  
  input real phase_reg;
  output real clk_phase;

begin

  // Make sure phase is positive.
  if (phase_reg > 360.0)
    clk_phase = phase_reg - 360.0;
  else if (phase_reg < 0.0)
    clk_phase = phase_reg + 360.0;
  else 
    clk_phase = phase_reg;

end
endtask //mod_phase

task GetMultVal (
  input integer    fClkFbOutMultF, 
  //input integer    nBandwidth, 
  output reg [3:0] cp, 
  output reg [3:0] res, 
  output reg [1:0] lfhf
);
 begin
   //if ((nBandwidth == BANDWIDTH_HIGH) || (nBandwidth == BANDWIDTH_OPTIMIZED) || (nBandwidth == BANDWIDTH_LOW))
      lfhf = 2'd3;
      case (fClkFbOutMultF)
         4: begin
              cp = 4'd3; res = 4'd9; 
            end
         5: begin
              cp = 4'd3; res = 4'd14; 
            end
         6: begin
              cp = 4'd4; res = 4'd14;
            end
         7: begin
              cp = 4'd3; res = 4'd6;
            end
         8: begin
              cp = 4'd3; res = 4'd10;
            end
         9: begin
              cp = 4'd4; res = 4'd6;
            end
         10: begin
              cp = 4'd4; res = 4'd10;
            end
         11,12,13,14: begin
              cp = 4'd3; res = 4'd12;
            end
         15,16,17: begin
              cp = 4'd3; res = 4'd2;
            end
         18,19: begin
              cp = 4'd5; res = 4'd12;
            end
         20,21: begin
              cp = 4'd4; res = 4'd2;
            end
         22,23: begin
              cp = 4'd6; res = 4'd12;
            end
         24,25,26,27: begin
              cp = 4'd5; res = 4'd2;
            end
         28,29,30,31,32,33: begin
              cp = 4'd3; res = 4'd4;
            end
         34,35: begin
              cp = 4'd7; res = 4'd2;
            end
         36,37,38,39,40,41,42: begin
              cp = 4'd4; res = 4'd4;
            end
         43: begin
              cp = 4'd3; res = 4'd8;
            end
	 default:
	   begin
	      cp = 4'd4; res = 4'd2;
	   end
      endcase
 end 
endtask

task GetLockDetSettings (
  input integer   fClkFbOutMultF, 
  output reg[4:0] lock_ref_dly, 
  output reg[4:0] lock_fb_dly, 
  output reg[9:0] lock_cnt, 
  output reg[9:0] lock_sat_high, 
  output reg[9:0] unlock_cnt);
begin
  lock_sat_high = 10'd1001;
  unlock_cnt = 10'd1;
  case (fClkFbOutMultF) 
    4:
    begin
      lock_ref_dly = 8;
      lock_fb_dly = 8;
      lock_cnt = 1000;
    end
    5:
    begin
      lock_ref_dly = 11;
      lock_fb_dly = 11;
      lock_cnt = 1000;
    end
    6,7:
    begin
      lock_ref_dly = 14;
      lock_fb_dly = 14;
      lock_cnt = 1000;
    end
    8:
    begin
      lock_ref_dly = 17;
      lock_fb_dly = 17;
      lock_cnt = 1000;
    end
    9,10:
    begin
      lock_ref_dly = 19;
      lock_fb_dly = 19;
      lock_cnt = 1000;
    end
    11:
    begin
      lock_ref_dly = 22;
      lock_fb_dly = 22;
      lock_cnt = 1000;
    end
    12:
    begin
      lock_ref_dly = 25;
      lock_fb_dly = 25;
      lock_cnt = 1000;
    end
    13,14:
    begin
      lock_ref_dly = 28;
      lock_fb_dly = 28;
      lock_cnt = 1000;
    end
    15:
    begin
      lock_ref_dly = 31;
      lock_fb_dly = 31;
      lock_cnt = 900;
    end
    16,17:
    begin
      lock_ref_dly = 31;
      lock_fb_dly = 31;
      lock_cnt = 825;
    end
    18:
    begin
      lock_ref_dly = 31;
      lock_fb_dly = 31;
      lock_cnt = 750;
    end
    19,20:
    begin
      lock_ref_dly = 31;
      lock_fb_dly = 31;
      lock_cnt = 700;
    end
    21:
    begin
      lock_ref_dly = 31;
      lock_fb_dly = 31;
      lock_cnt = 650;
    end
    22,23:
    begin
      lock_ref_dly = 31;
      lock_fb_dly = 31;
      lock_cnt = 625;
    end
    24:
    begin
      lock_ref_dly = 31;
      lock_fb_dly = 31;
      lock_cnt = 575;
    end
    25:
    begin
      lock_ref_dly = 31;
      lock_fb_dly = 31;
      lock_cnt = 550;
    end
    26,27,28:
    begin
      lock_ref_dly = 31;
      lock_fb_dly = 31;
      lock_cnt = 525;
    end
    29,30:
    begin
      lock_ref_dly = 31;
      lock_fb_dly = 31;
      lock_cnt = 475;
    end
    31:
    begin
      lock_ref_dly = 31;
      lock_fb_dly = 31;
      lock_cnt = 450;
    end
    32,33:
    begin
      lock_ref_dly = 31;
      lock_fb_dly = 31;
      lock_cnt = 425;
    end
    34,35,36:
    begin
      lock_ref_dly = 31;
      lock_fb_dly = 31;
      lock_cnt = 400;
    end
    37:
    begin
      lock_ref_dly = 31;
      lock_fb_dly = 31;
      lock_cnt = 375;
    end
    38,39,40:
    begin
      lock_ref_dly = 31;
      lock_fb_dly = 31;
      lock_cnt = 350;
    end
    41,42,43:
    begin
      lock_ref_dly = 31;
      lock_fb_dly = 31;
      lock_cnt = 325;
    end
  endcase
end
endtask

task GetClkOutPhyDivMode;
  
  input reg [2:0] clkoutphy_divide;
  output reg [2:0] clkoutphy_divmode;

begin
  case (clkoutphy_divide)
    CLKOUTPHY_DIVIDE_DIV1:
    begin
      clkoutphy_divmode = 3'b000;
    end
    CLKOUTPHY_DIVIDE_DIV2:
    begin
      clkoutphy_divmode = 3'b001;
    end
    CLKOUTPHY_DIVIDE_DIV4:
    begin
      clkoutphy_divmode = 3'b010;
    end
    CLKOUTPHY_DIVIDE_DIV8:
    begin
      clkoutphy_divmode = 3'b011;
    end
    CLKOUTPHY_DIVIDE_DIV16:
    begin
      clkoutphy_divmode = 3'b100;
    end     
    default: //DIV8
      clkoutphy_divmode = 3'b011;
  endcase

end
endtask

// end behavioral model

`ifndef XIL_XECLIB
  specify
    (CLKIN => CLKOUT0) = (0:0:0, 0:0:0);
    (CLKIN => CLKOUT1) = (0:0:0, 0:0:0);
    (CLKIN => CLKOUT2) = (0:0:0, 0:0:0);
    (CLKIN => CLKOUT3) = (0:0:0, 0:0:0);
    (CLKIN => CLKOUTPHY) = (0:0:0, 0:0:0);
    (DCLK => DO[0]) = (100:100:100, 100:100:100);
    (DCLK => DO[10]) = (100:100:100, 100:100:100);
    (DCLK => DO[11]) = (100:100:100, 100:100:100);
    (DCLK => DO[12]) = (100:100:100, 100:100:100);
    (DCLK => DO[13]) = (100:100:100, 100:100:100);
    (DCLK => DO[14]) = (100:100:100, 100:100:100);
    (DCLK => DO[15]) = (100:100:100, 100:100:100);
    (DCLK => DO[1]) = (100:100:100, 100:100:100);
    (DCLK => DO[2]) = (100:100:100, 100:100:100);
    (DCLK => DO[3]) = (100:100:100, 100:100:100);
    (DCLK => DO[4]) = (100:100:100, 100:100:100);
    (DCLK => DO[5]) = (100:100:100, 100:100:100);
    (DCLK => DO[6]) = (100:100:100, 100:100:100);
    (DCLK => DO[7]) = (100:100:100, 100:100:100);
    (DCLK => DO[8]) = (100:100:100, 100:100:100);
    (DCLK => DO[9]) = (100:100:100, 100:100:100);
    (DCLK => DRDY) = (100:100:100, 100:100:100);
    (PSCLK => PSDONE) = (100:100:100, 100:100:100);
    (PWRDWN => LOCKED) = (0:0:0, 0:0:0);
    (PWRDWN => LOCKED1_DESKEW) = (0:0:0, 0:0:0);
    (PWRDWN => LOCKED2_DESKEW) = (0:0:0, 0:0:0);
    (PWRDWN => LOCKED_FB) = (0:0:0, 0:0:0);
    (RIU_CLK => RIU_RD_DATA[0]) = (100:100:100, 100:100:100);
    (RIU_CLK => RIU_RD_DATA[10]) = (100:100:100, 100:100:100);
    (RIU_CLK => RIU_RD_DATA[11]) = (100:100:100, 100:100:100);
    (RIU_CLK => RIU_RD_DATA[12]) = (100:100:100, 100:100:100);
    (RIU_CLK => RIU_RD_DATA[13]) = (100:100:100, 100:100:100);
    (RIU_CLK => RIU_RD_DATA[14]) = (100:100:100, 100:100:100);
    (RIU_CLK => RIU_RD_DATA[15]) = (100:100:100, 100:100:100);
    (RIU_CLK => RIU_RD_DATA[1]) = (100:100:100, 100:100:100);
    (RIU_CLK => RIU_RD_DATA[2]) = (100:100:100, 100:100:100);
    (RIU_CLK => RIU_RD_DATA[3]) = (100:100:100, 100:100:100);
    (RIU_CLK => RIU_RD_DATA[4]) = (100:100:100, 100:100:100);
    (RIU_CLK => RIU_RD_DATA[5]) = (100:100:100, 100:100:100);
    (RIU_CLK => RIU_RD_DATA[6]) = (100:100:100, 100:100:100);
    (RIU_CLK => RIU_RD_DATA[7]) = (100:100:100, 100:100:100);
    (RIU_CLK => RIU_RD_DATA[8]) = (100:100:100, 100:100:100);
    (RIU_CLK => RIU_RD_DATA[9]) = (100:100:100, 100:100:100);
    (RIU_CLK => RIU_VALID) = (100:100:100, 100:100:100);
    (RST => LOCKED) = (0:0:0, 0:0:0);
    (RST => LOCKED1_DESKEW) = (0:0:0, 0:0:0);
    (RST => LOCKED2_DESKEW) = (0:0:0, 0:0:0);
    (RST => LOCKED_FB) = (0:0:0, 0:0:0);
`ifdef XIL_TIMING
    $period (negedge CLKIN, 0:0:0, notifier);
    $period (negedge CLKOUT0, 0:0:0, notifier);
    $period (negedge CLKOUT1, 0:0:0, notifier);
    $period (negedge CLKOUT2, 0:0:0, notifier);
    $period (negedge CLKOUT3, 0:0:0, notifier);
    $period (negedge CLKOUTPHY, 0:0:0, notifier);
    $period (negedge DCLK, 0:0:0, notifier);
    $period (negedge PSCLK, 0:0:0, notifier);
    $period (posedge CLKIN, 0:0:0, notifier);
    $period (posedge CLKOUT0, 0:0:0, notifier);
    $period (posedge CLKOUT1, 0:0:0, notifier);
    $period (posedge CLKOUT2, 0:0:0, notifier);
    $period (posedge CLKOUT3, 0:0:0, notifier);
    $period (posedge CLKOUTPHY, 0:0:0, notifier);
    $period (posedge DCLK, 0:0:0, notifier);
    $period (posedge PSCLK, 0:0:0, notifier);
    $setuphold (posedge DCLK, negedge DADDR[0], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DADDR_delay[0]);
    $setuphold (posedge DCLK, negedge DADDR[1], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DADDR_delay[1]);
    $setuphold (posedge DCLK, negedge DADDR[2], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DADDR_delay[2]);
    $setuphold (posedge DCLK, negedge DADDR[3], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DADDR_delay[3]);
    $setuphold (posedge DCLK, negedge DADDR[4], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DADDR_delay[4]);
    $setuphold (posedge DCLK, negedge DADDR[5], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DADDR_delay[5]);
    $setuphold (posedge DCLK, negedge DADDR[6], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DADDR_delay[6]);
    $setuphold (posedge DCLK, negedge DEN, 0:0:0, 0:0:0, notifier, , , DCLK_delay, DEN_delay);
    $setuphold (posedge DCLK, negedge DI[0], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[0]);
    $setuphold (posedge DCLK, negedge DI[10], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[10]);
    $setuphold (posedge DCLK, negedge DI[11], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[11]);
    $setuphold (posedge DCLK, negedge DI[12], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[12]);
    $setuphold (posedge DCLK, negedge DI[13], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[13]);
    $setuphold (posedge DCLK, negedge DI[14], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[14]);
    $setuphold (posedge DCLK, negedge DI[15], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[15]);
    $setuphold (posedge DCLK, negedge DI[1], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[1]);
    $setuphold (posedge DCLK, negedge DI[2], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[2]);
    $setuphold (posedge DCLK, negedge DI[3], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[3]);
    $setuphold (posedge DCLK, negedge DI[4], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[4]);
    $setuphold (posedge DCLK, negedge DI[5], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[5]);
    $setuphold (posedge DCLK, negedge DI[6], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[6]);
    $setuphold (posedge DCLK, negedge DI[7], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[7]);
    $setuphold (posedge DCLK, negedge DI[8], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[8]);
    $setuphold (posedge DCLK, negedge DI[9], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[9]);
    $setuphold (posedge DCLK, negedge DWE, 0:0:0, 0:0:0, notifier, , , DCLK_delay, DWE_delay);
    $setuphold (posedge DCLK, posedge DADDR[0], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DADDR_delay[0]);
    $setuphold (posedge DCLK, posedge DADDR[1], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DADDR_delay[1]);
    $setuphold (posedge DCLK, posedge DADDR[2], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DADDR_delay[2]);
    $setuphold (posedge DCLK, posedge DADDR[3], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DADDR_delay[3]);
    $setuphold (posedge DCLK, posedge DADDR[4], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DADDR_delay[4]);
    $setuphold (posedge DCLK, posedge DADDR[5], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DADDR_delay[5]);
    $setuphold (posedge DCLK, posedge DADDR[6], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DADDR_delay[6]);
    $setuphold (posedge DCLK, posedge DEN, 0:0:0, 0:0:0, notifier, , , DCLK_delay, DEN_delay);
    $setuphold (posedge DCLK, posedge DI[0], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[0]);
    $setuphold (posedge DCLK, posedge DI[10], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[10]);
    $setuphold (posedge DCLK, posedge DI[11], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[11]);
    $setuphold (posedge DCLK, posedge DI[12], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[12]);
    $setuphold (posedge DCLK, posedge DI[13], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[13]);
    $setuphold (posedge DCLK, posedge DI[14], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[14]);
    $setuphold (posedge DCLK, posedge DI[15], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[15]);
    $setuphold (posedge DCLK, posedge DI[1], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[1]);
    $setuphold (posedge DCLK, posedge DI[2], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[2]);
    $setuphold (posedge DCLK, posedge DI[3], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[3]);
    $setuphold (posedge DCLK, posedge DI[4], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[4]);
    $setuphold (posedge DCLK, posedge DI[5], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[5]);
    $setuphold (posedge DCLK, posedge DI[6], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[6]);
    $setuphold (posedge DCLK, posedge DI[7], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[7]);
    $setuphold (posedge DCLK, posedge DI[8], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[8]);
    $setuphold (posedge DCLK, posedge DI[9], 0:0:0, 0:0:0, notifier, , , DCLK_delay, DI_delay[9]);
    $setuphold (posedge DCLK, posedge DWE, 0:0:0, 0:0:0, notifier, , , DCLK_delay, DWE_delay);
    $setuphold (posedge PSCLK, negedge PSEN, 0:0:0, 0:0:0, notifier, , , PSCLK_delay, PSEN_delay);
    $setuphold (posedge PSCLK, negedge PSINCDEC, 0:0:0, 0:0:0, notifier, , , PSCLK_delay, PSINCDEC_delay);
    $setuphold (posedge PSCLK, posedge PSEN, 0:0:0, 0:0:0, notifier, , , PSCLK_delay, PSEN_delay);
    $setuphold (posedge PSCLK, posedge PSINCDEC, 0:0:0, 0:0:0, notifier, , , PSCLK_delay, PSINCDEC_delay);
    $setuphold (posedge RIU_CLK, negedge RIU_ADDR[0], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_ADDR_delay[0]);
    $setuphold (posedge RIU_CLK, negedge RIU_ADDR[1], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_ADDR_delay[1]);
    $setuphold (posedge RIU_CLK, negedge RIU_ADDR[2], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_ADDR_delay[2]);
    $setuphold (posedge RIU_CLK, negedge RIU_ADDR[3], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_ADDR_delay[3]);
    $setuphold (posedge RIU_CLK, negedge RIU_ADDR[4], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_ADDR_delay[4]);
    $setuphold (posedge RIU_CLK, negedge RIU_ADDR[5], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_ADDR_delay[5]);
    $setuphold (posedge RIU_CLK, negedge RIU_ADDR[6], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_ADDR_delay[6]);
    $setuphold (posedge RIU_CLK, negedge RIU_ADDR[7], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_ADDR_delay[7]);
    $setuphold (posedge RIU_CLK, negedge RIU_NIBBLE_SEL, 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_NIBBLE_SEL_delay);
    $setuphold (posedge RIU_CLK, negedge RIU_WR_DATA[0], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[0]);
    $setuphold (posedge RIU_CLK, negedge RIU_WR_DATA[10], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[10]);
    $setuphold (posedge RIU_CLK, negedge RIU_WR_DATA[11], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[11]);
    $setuphold (posedge RIU_CLK, negedge RIU_WR_DATA[12], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[12]);
    $setuphold (posedge RIU_CLK, negedge RIU_WR_DATA[13], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[13]);
    $setuphold (posedge RIU_CLK, negedge RIU_WR_DATA[14], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[14]);
    $setuphold (posedge RIU_CLK, negedge RIU_WR_DATA[15], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[15]);
    $setuphold (posedge RIU_CLK, negedge RIU_WR_DATA[1], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[1]);
    $setuphold (posedge RIU_CLK, negedge RIU_WR_DATA[2], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[2]);
    $setuphold (posedge RIU_CLK, negedge RIU_WR_DATA[3], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[3]);
    $setuphold (posedge RIU_CLK, negedge RIU_WR_DATA[4], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[4]);
    $setuphold (posedge RIU_CLK, negedge RIU_WR_DATA[5], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[5]);
    $setuphold (posedge RIU_CLK, negedge RIU_WR_DATA[6], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[6]);
    $setuphold (posedge RIU_CLK, negedge RIU_WR_DATA[7], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[7]);
    $setuphold (posedge RIU_CLK, negedge RIU_WR_DATA[8], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[8]);
    $setuphold (posedge RIU_CLK, negedge RIU_WR_DATA[9], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[9]);
    $setuphold (posedge RIU_CLK, negedge RIU_WR_EN, 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_EN_delay);
    $setuphold (posedge RIU_CLK, posedge RIU_ADDR[0], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_ADDR_delay[0]);
    $setuphold (posedge RIU_CLK, posedge RIU_ADDR[1], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_ADDR_delay[1]);
    $setuphold (posedge RIU_CLK, posedge RIU_ADDR[2], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_ADDR_delay[2]);
    $setuphold (posedge RIU_CLK, posedge RIU_ADDR[3], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_ADDR_delay[3]);
    $setuphold (posedge RIU_CLK, posedge RIU_ADDR[4], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_ADDR_delay[4]);
    $setuphold (posedge RIU_CLK, posedge RIU_ADDR[5], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_ADDR_delay[5]);
    $setuphold (posedge RIU_CLK, posedge RIU_ADDR[6], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_ADDR_delay[6]);
    $setuphold (posedge RIU_CLK, posedge RIU_ADDR[7], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_ADDR_delay[7]);
    $setuphold (posedge RIU_CLK, posedge RIU_NIBBLE_SEL, 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_NIBBLE_SEL_delay);
    $setuphold (posedge RIU_CLK, posedge RIU_WR_DATA[0], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[0]);
    $setuphold (posedge RIU_CLK, posedge RIU_WR_DATA[10], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[10]);
    $setuphold (posedge RIU_CLK, posedge RIU_WR_DATA[11], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[11]);
    $setuphold (posedge RIU_CLK, posedge RIU_WR_DATA[12], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[12]);
    $setuphold (posedge RIU_CLK, posedge RIU_WR_DATA[13], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[13]);
    $setuphold (posedge RIU_CLK, posedge RIU_WR_DATA[14], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[14]);
    $setuphold (posedge RIU_CLK, posedge RIU_WR_DATA[15], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[15]);
    $setuphold (posedge RIU_CLK, posedge RIU_WR_DATA[1], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[1]);
    $setuphold (posedge RIU_CLK, posedge RIU_WR_DATA[2], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[2]);
    $setuphold (posedge RIU_CLK, posedge RIU_WR_DATA[3], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[3]);
    $setuphold (posedge RIU_CLK, posedge RIU_WR_DATA[4], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[4]);
    $setuphold (posedge RIU_CLK, posedge RIU_WR_DATA[5], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[5]);
    $setuphold (posedge RIU_CLK, posedge RIU_WR_DATA[6], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[6]);
    $setuphold (posedge RIU_CLK, posedge RIU_WR_DATA[7], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[7]);
    $setuphold (posedge RIU_CLK, posedge RIU_WR_DATA[8], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[8]);
    $setuphold (posedge RIU_CLK, posedge RIU_WR_DATA[9], 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_DATA_delay[9]);
    $setuphold (posedge RIU_CLK, posedge RIU_WR_EN, 0:0:0, 0:0:0, notifier, , , RIU_CLK_delay, RIU_WR_EN_delay);
    $width (negedge CLKIN, 0:0:0, 0, notifier);
    $width (negedge CLKOUTPHYEN, 0:0:0, 0, notifier);
    $width (negedge PWRDWN, 0:0:0, 0, notifier);
    $width (negedge RST, 0:0:0, 0, notifier);
    $width (posedge CLKIN, 0:0:0, 0, notifier);
    $width (posedge CLKOUTPHYEN, 0:0:0, 0, notifier);
    $width (posedge PWRDWN, 0:0:0, 0, notifier);
    $width (posedge RST, 0:0:0, 0, notifier);
`endif
    specparam PATHPULSE$ = 0;
  endspecify
`endif
endmodule

`endcelldefine
