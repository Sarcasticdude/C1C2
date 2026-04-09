///////////////////////////////////////////////////////////////////////////////
//  Copyright (c) 1995/2018 Xilinx, Inc.
// All Right Reserved.
///////////////////////////////////////////////////////////////////////////////
//   ____  ____
//  /   /\/   /
// /___/  \  /    Vendor : Xilinx
// \   \   \/      Version     : 2019.1
//  \   \         Description : Xilinx Unified Simulation Library Component
//  /   /                        A high-fanout buffer for low-skew distribution of the PS Clock signals
// /___/   /\     Filename : BUFG_PS.v
// \   \  /  \
//  \___\/\___\
//
///////////////////////////////////////////////////////////////////////////////
// Revision:
//    03/10/15 - Initial version.
//  End Revision:
///////////////////////////////////////////////////////////////////////////////

`timescale  1 ps / 1 ps

`celldefine

module BUFG_PS #(
`ifdef XIL_TIMING
  parameter LOC = "UNPLACED",
`endif
  parameter SIM_DEVICE = "ULTRASCALE_PLUS",
  parameter STARTUP_SYNC = "FALSE"
)(
  output O,

  input I
);

// define constants
  localparam MODULE_NAME = "BUFG_PS";
  
// Parameter encodings and registers
  localparam SIM_DEVICE_ULTRASCALE_PLUS = 0;
  localparam SIM_DEVICE_VERSAL = 1;
  localparam SIM_DEVICE_VERSAL_ES1 = 2;
  localparam SIM_DEVICE_VERSAL_ES2 = 3;
  localparam STARTUP_SYNC_FALSE = 0;
  localparam STARTUP_SYNC_TRUE = 1;

  reg trig_attr;
// include dynamic registers - XILINX test only
`ifdef XIL_DR
  `include "BUFG_PS_dr.v"
`else
  reg [120:1] SIM_DEVICE_REG = SIM_DEVICE;
  reg [40:1] STARTUP_SYNC_REG = STARTUP_SYNC;
`endif

`ifdef XIL_XECLIB
  wire [1:0] SIM_DEVICE_BIN;
  wire STARTUP_SYNC_BIN;
`else
  reg [1:0] SIM_DEVICE_BIN;
  reg STARTUP_SYNC_BIN;
`endif

`ifdef XIL_XECLIB
  reg glblGSR = 1'b0;
`else
  tri0 glblGSR = glbl.GSR;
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
  assign SIM_DEVICE_BIN =
      (SIM_DEVICE_REG == "ULTRASCALE_PLUS") ? SIM_DEVICE_ULTRASCALE_PLUS :
      (SIM_DEVICE_REG == "VERSAL") ? SIM_DEVICE_VERSAL :
      (SIM_DEVICE_REG == "VERSAL_ES1") ? SIM_DEVICE_VERSAL_ES1 :
      (SIM_DEVICE_REG == "VERSAL_ES2") ? SIM_DEVICE_VERSAL_ES2 :
       SIM_DEVICE_ULTRASCALE_PLUS;
  
  assign STARTUP_SYNC_BIN =
      (STARTUP_SYNC_REG == "FALSE") ? STARTUP_SYNC_FALSE :
      (STARTUP_SYNC_REG == "TRUE") ? STARTUP_SYNC_TRUE :
       STARTUP_SYNC_FALSE;
  
`else
  always @ (trig_attr) begin
  #1;
  SIM_DEVICE_BIN =
      (SIM_DEVICE_REG == "ULTRASCALE_PLUS") ? SIM_DEVICE_ULTRASCALE_PLUS :
      (SIM_DEVICE_REG == "VERSAL") ? SIM_DEVICE_VERSAL :
      (SIM_DEVICE_REG == "VERSAL_ES1") ? SIM_DEVICE_VERSAL_ES1 :
      (SIM_DEVICE_REG == "VERSAL_ES2") ? SIM_DEVICE_VERSAL_ES2 :
       SIM_DEVICE_ULTRASCALE_PLUS;
  
  STARTUP_SYNC_BIN =
      (STARTUP_SYNC_REG == "FALSE") ? STARTUP_SYNC_FALSE :
      (STARTUP_SYNC_REG == "TRUE") ? STARTUP_SYNC_TRUE :
       STARTUP_SYNC_FALSE;
  
  end
`endif

`ifndef XIL_XECLIB
  always @ (trig_attr) begin
    #1;
    if ((attr_test == 1'b1) ||
        ((SIM_DEVICE_REG != "ULTRASCALE_PLUS") &&
         (SIM_DEVICE_REG != "VERSAL") &&
         (SIM_DEVICE_REG != "VERSAL_ES1") &&
         (SIM_DEVICE_REG != "VERSAL_ES2"))) begin
      $display("Error: [Unisim %s-101] SIM_DEVICE attribute is set to %s.  Legal values for this attribute are ULTRASCALE_PLUS, VERSAL, VERSAL_ES1 or VERSAL_ES2. Instance: %m", MODULE_NAME, SIM_DEVICE_REG);
      attr_err = 1'b1;
    end
    
    if ((attr_test == 1'b1) ||
        ((STARTUP_SYNC_REG != "FALSE") &&
         (STARTUP_SYNC_REG != "TRUE"))) begin
      $display("Error: [Unisim %s-102] STARTUP_SYNC attribute is set to %s.  Legal values for this attribute are FALSE or TRUE. Instance: %m", MODULE_NAME, STARTUP_SYNC_REG);
      attr_err = 1'b1;
    end

    if (attr_err == 1'b1) #1 $finish;
  end
`endif

`ifdef XIL_TIMING
  reg notifier;
`endif

// begin behavioral model

  reg [2:0] enable_I;
  wire I_int;

// `ifndef XIL_XECLIB
//   always @ (trig_attr) begin
//     #1;
//     if ((attr_test == 1'b1) ||
//         ((STARTUP_SYNC_REG == "TRUE") &&
//          ((SIM_DEVICE_REG != "VERSAL") &&
//           (SIM_DEVICE_REG != "VERSAL_ES1") &&
//           (SIM_DEVICE_REG != "VERSAL_ES2")))) begin
//       $display("Error: [Unisim %s-102] SIM_DEVICE attribute is set to %s and STARTUP_SYNC is set to %s. STARTUP_SYNC functionality is not supported for this DEVICE. Instance: %m", MODULE_NAME, SIM_DEVICE_REG, STARTUP_SYNC_REG);
//       attr_err = 1'b1;
//     end
// 
//     if (attr_err == 1'b1) #1 $finish;
//   end
// `endif

  initial begin
    enable_I = 3'b000;
  end

  assign I_int = (((SIM_DEVICE_REG != "VERSAL") &&
                   (SIM_DEVICE_REG != "VERSAL_ES1") &&
                   (SIM_DEVICE_REG != "VERSAL_ES2")) ||
                  (STARTUP_SYNC_BIN == STARTUP_SYNC_FALSE) || enable_I[2]) && I;

  always @(posedge I or posedge glblGSR) begin
  if (glblGSR || ((SIM_DEVICE_REG != "VERSAL") &&
                  (SIM_DEVICE_REG != "VERSAL_ES1") &&
                  (SIM_DEVICE_REG != "VERSAL_ES2")) ||
                  (STARTUP_SYNC_BIN == STARTUP_SYNC_FALSE)) begin
    enable_I <= 3'b000;
  end else
    enable_I <= {enable_I[1:0], 1'b1};
  end

 assign O = I_int;

// end behavioral model

`ifndef XIL_XECLIB
`ifdef XIL_TIMING
  specify
    (I => O) = (0:0:0, 0:0:0);
    $period (negedge I, 0:0:0, notifier);
    $period (posedge I, 0:0:0, notifier);
    specparam PATHPULSE$ = 0;
  endspecify
`endif
`endif
endmodule

`endcelldefine
