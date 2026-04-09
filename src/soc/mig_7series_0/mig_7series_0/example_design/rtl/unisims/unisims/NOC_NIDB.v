///////////////////////////////////////////////////////////////////////////////
//  Copyright (c) 1995/2018 Xilinx, Inc.
//  All Right Reserved.
///////////////////////////////////////////////////////////////////////////////
//   ____  ____
//  /   /\/   /
// /___/  \  /     Vendor      : Xilinx
// \   \   \/      Version     : 2019.1
//  \   \          Description : Xilinx Unified Simulation Library Component
//  /   /                        NOC_NIDB
// /___/   /\      Filename    : NOC_NIDB.v
// \   \  /  \
//  \___\/\___\
//
///////////////////////////////////////////////////////////////////////////////
//  Revision:
//
//  End Revision:
///////////////////////////////////////////////////////////////////////////////

`timescale 1 ps / 1 ps

`celldefine

module NOC_NIDB #(
  parameter [9:0] REG_ID = 10'h000,
  parameter [15:0] REG_NOC_CTL = 16'hFF00,
  parameter [31:0] REG_P0_0_VCA_TOKEN = 32'h10101010,
  parameter [31:0] REG_P0_1_VCA_TOKEN = 32'h10101010
)(
  output [7:0] IF_NOC_NPP_IN0_NOC_CREDIT_RETURN,
  output IF_NOC_NPP_IN0_NOC_CREDIT_RETURN_EN,
  output IF_NOC_NPP_OUT0_NOC_CREDIT_RDY,
  output [181:0] IF_NOC_NPP_OUT0_NOC_FLIT,
  output IF_NOC_NPP_OUT0_NOC_FLIT_EN,
  output [7:0] IF_NOC_NPP_OUT0_NOC_VALID,
  output IF_NOC_NPP_OUT0_NOC_VALID_EN,

  input IF_NOC_NPP_IN0_NOC_CREDIT_RDY,
  input [181:0] IF_NOC_NPP_IN0_NOC_FLIT,
  input IF_NOC_NPP_IN0_NOC_FLIT_EN,
  input [7:0] IF_NOC_NPP_IN0_NOC_VALID,
  input IF_NOC_NPP_IN0_NOC_VALID_EN,
  input [7:0] IF_NOC_NPP_OUT0_NOC_CREDIT_RETURN,
  input IF_NOC_NPP_OUT0_NOC_CREDIT_RETURN_EN
);

// define constants
  localparam MODULE_NAME = "NOC_NIDB";
  

      BM_NOC_NIDB #(
      .REG_ID (REG_ID),
      .REG_NOC_CTL (REG_NOC_CTL),
      .REG_P0_0_VCA_TOKEN (REG_P0_0_VCA_TOKEN),
      .REG_P0_1_VCA_TOKEN (REG_P0_1_VCA_TOKEN)
) BM_NOC_NIDB_INST (
      .IF_NOC_NPP_IN0_NOC_CREDIT_RETURN (IF_NOC_NPP_IN0_NOC_CREDIT_RETURN),
      .IF_NOC_NPP_IN0_NOC_CREDIT_RETURN_EN (IF_NOC_NPP_IN0_NOC_CREDIT_RETURN_EN),
      .IF_NOC_NPP_OUT0_NOC_CREDIT_RDY (IF_NOC_NPP_OUT0_NOC_CREDIT_RDY),
      .IF_NOC_NPP_OUT0_NOC_FLIT (IF_NOC_NPP_OUT0_NOC_FLIT),
      .IF_NOC_NPP_OUT0_NOC_FLIT_EN (IF_NOC_NPP_OUT0_NOC_FLIT_EN),
      .IF_NOC_NPP_OUT0_NOC_VALID (IF_NOC_NPP_OUT0_NOC_VALID),
      .IF_NOC_NPP_OUT0_NOC_VALID_EN (IF_NOC_NPP_OUT0_NOC_VALID_EN),
      .IF_NOC_NPP_IN0_NOC_CREDIT_RDY (IF_NOC_NPP_IN0_NOC_CREDIT_RDY),
      .IF_NOC_NPP_IN0_NOC_FLIT (IF_NOC_NPP_IN0_NOC_FLIT),
      .IF_NOC_NPP_IN0_NOC_FLIT_EN (IF_NOC_NPP_IN0_NOC_FLIT_EN),
      .IF_NOC_NPP_IN0_NOC_VALID (IF_NOC_NPP_IN0_NOC_VALID),
      .IF_NOC_NPP_IN0_NOC_VALID_EN (IF_NOC_NPP_IN0_NOC_VALID_EN),
      .IF_NOC_NPP_OUT0_NOC_CREDIT_RETURN (IF_NOC_NPP_OUT0_NOC_CREDIT_RETURN),
      .IF_NOC_NPP_OUT0_NOC_CREDIT_RETURN_EN (IF_NOC_NPP_OUT0_NOC_CREDIT_RETURN_EN)
    );
// begin behavioral model

// end behavioral model

endmodule

`endcelldefine
