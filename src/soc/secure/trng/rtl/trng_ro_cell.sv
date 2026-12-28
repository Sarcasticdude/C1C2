// Copyright FYP project contributors.
// SPDX-License-Identifier: LicenseRef-FYP-Unspecified
// trng_ro_cell: Hybrid KMS hardware source.

`timescale 1ns / 1ps
`include "trng_assertions.svh"

// -----------------------------------------------------------------------------
// Gated physical ring-oscillator cell for Xilinx 7-series FPGAs.
//
// Hardware build:
//   NumStages LUT inversions form an intentional combinational feedback loop.
//   The total includes one inverting enable gate and NumStages-1 inverters.
//   NumStages must be odd and at least three; the exported array selects 7 for every ring.
//   The matching implementation-only XDC preserves and acknowledges that loop.
//
// Simulation build:
//   The non-synthesis branch uses a deterministic behavioural oscillator.  This
//   model verifies connectivity and control only;
//   it cannot model physical jitter and is not evidence of entropy quality.
//
// ASIC note:
//   Replace this module with a foundry-approved RO macro.  The array, sampler,
//   health tests, and their interfaces can remain unchanged.
// -----------------------------------------------------------------------------
(* KEEP_HIERARCHY = "yes", DONT_TOUCH = "yes" *)
module trng_ro_cell #(
    parameter int unsigned NumStages       = 32'd7,
    parameter int unsigned SimHalfPeriodNs = NumStages,
    parameter int unsigned SimStartDelayNs = '0
) (
    input  logic enable_i,
    output logic ro_o
);

`ifndef SYNTHESIS
  logic ro_q;

  // Combinational gating guarantees an immediate quiet output while disabled.
  assign ro_o = enable_i ? ro_q : 1'b0;

  initial begin
    ro_q = 1'b0;
    forever begin
      wait (enable_i === 1'b1);
      // Apply the phase offset after each enable, not at time zero.
      #(SimStartDelayNs);
      while (enable_i === 1'b1) begin
        #(SimHalfPeriodNs);
        if (enable_i === 1'b1) ro_q = ~ro_q;
      end
      ro_q = 1'b0;
    end
  end
`else
  // With enable_i low, n0 is forced low. An even number of following inverters
  // makes the final node low too. When enabled, u_gate inverts the final node,
  // closing the odd-inversion loop. Preserve n0 for the targeted XDC exception.
  (* KEEP = "TRUE", DONT_TOUCH = "TRUE" *) logic n0;
  (* KEEP = "TRUE", DONT_TOUCH = "TRUE" *) logic [NumStages-32'd2:32'd0] inv_nodes_w;

  // LUT2 input index is {I1,I0}; INIT=0100 implements enable_i & ~last_node.
  (* DONT_TOUCH = "TRUE" *)
  LUT2 #(
      .INIT(4'b0100)
  ) u_gate (
      .I0(inv_nodes_w[NumStages-32'd2]),
      .I1(enable_i),
      .O (n0)
  );

  // Connect n0 directly to the first inverter. A separate preserved-wire alias
  // here can cause Vivado to insert an unwanted LUT buffer into the loop.
  (* DONT_TOUCH = "TRUE" *)
  LUT1 #(
      .INIT(2'b01)
  ) u_inv0 (
      .I0(n0),
      .O (inv_nodes_w[32'd0])
  );

  for (genvar stage = 32'd1; stage < NumStages - 32'd1; stage = stage + 32'd1) begin : gen_inv
    (* DONT_TOUCH = "TRUE" *)
    LUT1 #(
        .INIT(2'b01)
    ) u_inv (
        .I0(inv_nodes_w[stage-32'd1]),
        .O (inv_nodes_w[stage])
    );
  end

  assign ro_o = inv_nodes_w[NumStages-32'd2];
`endif

  `ASSERT_INIT(assert_valid_stages, (NumStages >= 32'd3) && ((NumStages % 32'd2) == 32'd1))
  `ASSERT_INIT(assert_valid_sim_period, SimHalfPeriodNs >= 32'd1)

endmodule
