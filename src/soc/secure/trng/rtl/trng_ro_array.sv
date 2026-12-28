// Copyright FYP project contributors.
// SPDX-License-Identifier: LicenseRef-FYP-Unspecified
// trng_ro_array: Hybrid KMS hardware source.

`timescale 1ns / 1ps

// -----------------------------------------------------------------------------
// Array of independently instantiated ring oscillators.
//
// The default count is fixed at the project architecture's 16 ROs.  Instance
// names intentionally remain gen_ro[index].u_ro because the implementation-only
// XDC uses those exact hierarchical names for loop exceptions and floorplanning.
//
// CSP-lite: every ring has a DISTINCT odd stage count (inverting enable gate
// included).  Identical rings drift toward a common frequency and can lock to
// each other or to an injected supply tone; unequal lengths keep their nominal
// frequencies apart.  Lengths are mostly prime so no two rings sit at a simple
// integer ratio.  These are starting values for characterization, not tuned
// results: placed-and-routed frequencies must be measured per ring.
// -----------------------------------------------------------------------------
(* KEEP_HIERARCHY = "yes", DONT_TOUCH = "yes" *)
module trng_ro_array #(
    parameter int unsigned NumRo = 32'sd16
) (
    input  logic                       enable_i,
    output logic [NumRo-32'sd1:32'sd0] ro_o
);

  genvar g;

  // Stage count per ring index. Must be odd, >= 3, and distinct.
  function automatic int unsigned ro_stages(input int unsigned idx);
    case (idx % 32'd16)
      32'd0:   return 32'd7;
      32'd1:   return 32'd9;
      32'd2:   return 32'd11;
      32'd3:   return 32'd13;
      32'd4:   return 32'd15;
      32'd5:   return 32'd17;
      32'd6:   return 32'd19;
      32'd7:   return 32'd21;
      32'd8:   return 32'd23;
      32'd9:   return 32'd25;
      32'd10:  return 32'd29;
      32'd11:  return 32'd31;
      32'd12:  return 32'd37;
      32'd13:  return 32'd41;
      32'd14:  return 32'd43;
      default: return 32'd47;
    endcase
  endfunction

  for (g = 32'sd0; g < NumRo; g = g + 32'sd1) begin : gen_ro
    localparam int unsigned RO_STAGES = ro_stages(g);

    // Synthetic, distinct periods/phases exercise all 16 rings in
    // behavioural simulation. These delays do not predict physical frequency
    // or jitter; hardware frequencies depend on the placed-and-routed loops.
    trng_ro_cell #(
        .NumStages      (RO_STAGES),
        .SimHalfPeriodNs(32'd8 * (g + 32'd1) + 32'd7),
        .SimStartDelayNs(g)
    ) u_ro (
        .enable_i(enable_i),
        .ro_o    (ro_o[g])
    );
  end

`ifndef SYNTHESIS
  initial begin
    if (NumRo < 32'sd2) $error("NUM_RO must be at least 2");
    if (NumRo > 32'sd16) $error("NUM_RO above 16 would repeat ring lengths");
  end
`endif

endmodule
