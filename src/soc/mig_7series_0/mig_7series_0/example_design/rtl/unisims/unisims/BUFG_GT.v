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
// /___/   /\      Filename    : BUFG_GT.v
// \   \  /  \
//  \___\/\___\
//
///////////////////////////////////////////////////////////////////////////////
//  Revision:
//    03/20/13 - Initial version.
//    05/06/13 - 716311 - match with hardware
//    02/03/14 - update specify block, required value
//  End Revision:
///////////////////////////////////////////////////////////////////////////////

`timescale 1 ps / 1 ps

`celldefine

module BUFG_GT #(
`ifdef XIL_TIMING
  parameter LOC = "UNPLACED",
`endif
  parameter SIM_DEVICE = "ULTRASCALE",
  parameter STARTUP_SYNC = "FALSE"
)(
  output O,

  input CE,
  input CEMASK,
  input CLR,
  input CLRMASK,
  input [2:0] DIV,
  input I
);
  
// define constants
  localparam MODULE_NAME = "BUFG_GT";

// Parameter encodings and registers
  localparam SIM_DEVICE_ULTRASCALE = 0;
  localparam SIM_DEVICE_ULTRASCALE_PLUS = 1;
  localparam SIM_DEVICE_VERSAL = 2;
  localparam SIM_DEVICE_VERSAL_ES1 = 3;
  localparam SIM_DEVICE_VERSAL_ES2 = 4;
  localparam STARTUP_SYNC_FALSE = 0;
  localparam STARTUP_SYNC_TRUE = 1;

  reg trig_attr;
// include dynamic registers - XILINX test only
`ifdef XIL_DR
  `include "BUFG_GT_dr.v"
`else
  reg [120:1] SIM_DEVICE_REG = SIM_DEVICE;
  reg [40:1] STARTUP_SYNC_REG = STARTUP_SYNC;
`endif

`ifdef XIL_XECLIB
  wire [2:0] SIM_DEVICE_BIN;
  wire STARTUP_SYNC_BIN;
`else
  reg [2:0] SIM_DEVICE_BIN;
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
  assign SIM_DEVICE_BIN =
      (SIM_DEVICE_REG == "ULTRASCALE") ? SIM_DEVICE_ULTRASCALE :
      (SIM_DEVICE_REG == "ULTRASCALE_PLUS") ? SIM_DEVICE_ULTRASCALE_PLUS :
      (SIM_DEVICE_REG == "VERSAL") ? SIM_DEVICE_VERSAL :
      (SIM_DEVICE_REG == "VERSAL_ES1") ? SIM_DEVICE_VERSAL_ES1 :
      (SIM_DEVICE_REG == "VERSAL_ES2") ? SIM_DEVICE_VERSAL_ES2 :
       SIM_DEVICE_ULTRASCALE;
  
  assign STARTUP_SYNC_BIN =
      (STARTUP_SYNC_REG == "FALSE") ? STARTUP_SYNC_FALSE :
      (STARTUP_SYNC_REG == "TRUE") ? STARTUP_SYNC_TRUE :
       STARTUP_SYNC_FALSE;
  
`else
  always @ (trig_attr) begin
  #1;
  SIM_DEVICE_BIN =
      (SIM_DEVICE_REG == "ULTRASCALE") ? SIM_DEVICE_ULTRASCALE :
      (SIM_DEVICE_REG == "ULTRASCALE_PLUS") ? SIM_DEVICE_ULTRASCALE_PLUS :
      (SIM_DEVICE_REG == "VERSAL") ? SIM_DEVICE_VERSAL :
      (SIM_DEVICE_REG == "VERSAL_ES1") ? SIM_DEVICE_VERSAL_ES1 :
      (SIM_DEVICE_REG == "VERSAL_ES2") ? SIM_DEVICE_VERSAL_ES2 :
       SIM_DEVICE_ULTRASCALE;
  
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
        ((SIM_DEVICE_REG != "ULTRASCALE") &&
         (SIM_DEVICE_REG != "ULTRASCALE_PLUS") &&
         (SIM_DEVICE_REG != "VERSAL") &&
         (SIM_DEVICE_REG != "VERSAL_ES1") &&
         (SIM_DEVICE_REG != "VERSAL_ES2"))) begin
      $display("Error: [Unisim %s-101] SIM_DEVICE attribute is set to %s.  Legal values for this attribute are ULTRASCALE, ULTRASCALE_PLUS, VERSAL, VERSAL_ES1 or VERSAL_ES2. Instance: %m", MODULE_NAME, SIM_DEVICE_REG);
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

  integer clk_count=1, first_toggle_count=1, second_toggle_count=1;
  reg first_rise = 1'b0, first_half_period = 1'b0;
  reg  O_out_gl = 0;
  wire i_ce, i_inv, clr_inv, clr_out;
  wire ce_masked, clrmask_inv, clr_masked;
  reg ce_en = 1'b0;
  reg ce_sync1 = 1'b0, ce_sync = 1'b0, clr_sync1 = 1'b0, clr_sync = 1'b0;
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
                  (STARTUP_SYNC_BIN == STARTUP_SYNC_FALSE) || enable_I[2]) && I_in;

  always @(posedge I or posedge glblGSR) begin
  if (glblGSR || ((SIM_DEVICE_REG != "VERSAL") &&
                  (SIM_DEVICE_REG != "VERSAL_ES1") &&
                  (SIM_DEVICE_REG != "VERSAL_ES2")) || 
                 (STARTUP_SYNC_BIN == STARTUP_SYNC_FALSE)) begin
    enable_I <= 3'b000;
  end else
    enable_I <= {enable_I[1:0], 1'b1};
  end

always@(DIV_in)
  begin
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

  end //

  always
  begin
    if (glblGSR == 1'b1) begin
      assign O_out_gl = 1'b0;
      assign clk_count = 0;
      assign first_rise = 1'b1;
      assign first_half_period = 1'b0;
    end
    else if (glblGSR == 1'b0) begin
      deassign O_out_gl;
      deassign clk_count;
      deassign first_rise;
      deassign first_half_period;
    end
    @(glblGSR);
  end

  always @(posedge I_int, posedge glblGSR)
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

  assign clr_inv = ~CLR_in;

  always @(posedge I_int, negedge clr_inv)
  begin
    if(~clr_inv)
    begin
      clr_sync1 <= 1'b0;
      clr_sync  <= 1'b0;
    end
    else
      {clr_sync, clr_sync1} <= {clr_sync1, 1'b1};
  end

  assign clr_out = ~clr_sync;
  assign i_inv = ~I_int;
  assign clrmask_inv = ~CLRMASK_in;
  assign ce_masked = ce_sync | CEMASK_in;
  assign clr_masked = clr_out & clrmask_inv;

  always @(i_inv, glblGSR, ce_masked, clr_masked)
  begin
    if (glblGSR || clr_masked)
      ce_en <= 1'b0;
    else if (i_inv)
      ce_en <= ce_masked;
  end

  assign i_ce = I_int & ce_en;

  always @(i_ce or posedge glblGSR or posedge clr_masked) begin
    if (first_toggle_count == 1) begin
      O_out_gl = i_ce;
    end
    else begin
      if(clr_masked == 1'b1 || glblGSR == 1'b1) begin
        O_out_gl = 1'b0;
        clk_count = 1;
        first_half_period = 1'b1;
        first_rise = 1'b1;
      end
      else if(clr_masked == 1'b0 && glblGSR == 1'b0) begin
        if (i_ce == 1'b1 && first_rise == 1'b1) begin
          O_out_gl = 1'b1;
          clk_count = 1;
          first_half_period = 1'b1;
          first_rise = 1'b0;
        end
        else if (clk_count == second_toggle_count && first_half_period == 1'b0) begin
          O_out_gl = ~O_out_gl;
          clk_count = 1;
          first_half_period = 1'b1;
        end
        else if (clk_count == first_toggle_count && first_half_period == 1'b1) begin
          O_out_gl = ~O_out_gl;
          clk_count = 1;
          first_half_period = 1'b0;
        end
        else if (first_rise == 1'b0) begin
          clk_count = clk_count + 1;
        end
      end
    end
  end

  assign #1 O =  O_out_gl;

// end behavioral model

`ifndef XIL_XECLIB
`ifdef XIL_TIMING
  specify
    (I => O) = (0:0:0, 0:0:0);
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
