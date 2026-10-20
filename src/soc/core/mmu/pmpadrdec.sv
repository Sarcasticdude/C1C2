///////////////////////////////////////////
// pmpadrdec.sv
//
// Written: tfleming@hmc.edu 28 April 2021
// Modified:
//
// Purpose: Address decoder for the PMP checker. Decides whether a given address
//          falls within the PMP range for each address-matching mode
//          (top-of-range/TOR, naturally aligned four-byte region/NA4, and
//          naturally aligned power-of-two region/NAPOT), then selects the
//          output based on which mode is input.
//
// Documentation: RISC-V System on Chip Design
//
// A component of the CORE-V-WALLY configurable RISC-V project.
// https://github.com/openhwgroup/cvw
//
// Copyright (C) 2021-23 Harvey Mudd College & Oklahoma State University
//
// SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1
//
// Licensed under the Solderpad Hardware License v 2.1 (the “License”); you may not use this file
// except in compliance with the License, or, at your option, the Apache License version 2.0. You
// may obtain a copy of the License at
//
// https://solderpad.org/licenses/SHL-2.1/
//
// Unless required by applicable law or agreed to in writing, any work distributed under the
// License is distributed on an “AS IS” BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
// either express or implied. See the License for the specific language governing permissions
// and limitations under the License.
////////////////////////////////////////////////////////////////////////////////////////////////

module pmpadrdec import cvw::*;  #(parameter cvw_t P) (
  input  logic                  clk,              // PMP_PREDECODE only (unused otherwise)
  input  logic [P.PA_BITS-1:0]  PhysicalAddress,
  input  logic [1:0]            Size,
  input  logic [7:0]            PMPCfg,
  input  logic [P.PA_BITS-3:0]  PMPAdr,
  input  logic                  FirstMatch,
  input  logic                  PAgePMPAdrIn,
  output logic                  PAgePMPAdrOut,
  output logic                  Match,
  output logic                  L, X, W, R
);

  // define PMP addressing mode codes
  localparam                    TOR   = 2'b01;
  localparam                    NAPOT = 2'b11;

  logic                         TORMatch, NAMatch;
  logic                         PAltPMPAdr;
  logic [1:0]                   AdrMode;

  assign AdrMode = PMPCfg[4:3];

  // Top-of-range (TOR)
  // Append two implicit trailing 0's to PMPAdr value
  // PMP_PA32 (2026-10-14, fmax): no PMA region lies at or above 2^32 (adrdecs.sv: every base and mask
  // is < 2^32), so every access with PA[PA_BITS-1:32] != 0 already takes a PMA access fault, which is
  // the same exception as a PMP access fault -- the PMP verdict for such a PA is never observable.
  // For PA < 2^32 the comparisons below are exact: pmpaddr's upper bits fold into CSR-only terms,
  // so the D-TLB/walker PA only drives a 32-bit compare (was 57) and a 32-bit NAPOT match (was 56).
  wire  pmpadr_hi_nz = |PMPAdr[P.PA_BITS-3:30];
  assign PAltPMPAdr = pmpadr_hi_nz | ({1'b0, PhysicalAddress[31:0]} < {1'b0, PMPAdr[29:0], 2'b00});
  assign PAgePMPAdrOut = ~PAltPMPAdr;
  assign TORMatch = PAgePMPAdrIn & PAltPMPAdr; // exclusion-tag: PAgePMPAdrIn

  // Naturally aligned regions
  logic [P.PA_BITS-1:0] NAMask, NABase;

  assign NAMask[1:0] = {2'b11};
  assign NAMask[P.PA_BITS-1:2] = (PMPAdr + {{(P.PA_BITS-3){1'b0}}, (AdrMode == NAPOT)}) ^ PMPAdr;
  // form a mask where the bottom k bits are 1, corresponding to a size of 2^k bytes for this memory region.
  // This assumes we're using at least an NA4 region, but works for any size NAPOT region.
  assign NABase = {(PMPAdr & ~NAMask[P.PA_BITS-1:2]), 2'b00}; // base physical address of the pmp region
  wire  na_hi_ok = &(~NABase[P.PA_BITS-1:32] | NAMask[P.PA_BITS-1:32]);   // CSR-only (PA upper bits are 0)
`ifdef PMP_PREDECODE
  // PMP_PREDECODE (Nexys Video fmax round 2, 2026-10-16): everything here that depends only on the
  // PMP CSRs (the NAPOT mask = (pmpaddr + 1) ^ pmpaddr carry chain, the base, the upper-bit terms)
  // is registered, so an access's PA meets a register instead of pmpcfg/pmpaddr -> adder -> compare
  // (the pmpcfg -> I-PMP -> fetch and satp -> D-PMP -> precheck families, -5.6 / -5.9 ns @100 MHz).
  // The upper-bit OR feeding PAltPMPAdr is 1-2 LUTs and stays live.
  // One cycle stale after a CSR write: a pmpcfg/pmpaddr write is a refetch barrier (csr_bar_mem),
  // so no access is checked in that cycle; a_pmp_predecode checks equality otherwise.
  logic [31:0] NAMask_q, NABase_q;
  logic        na_hi_ok_q;
  always_ff @(posedge clk) begin
    NAMask_q       <= NAMask[31:0];
    NABase_q       <= NABase[31:0];
    na_hi_ok_q     <= na_hi_ok;
  end
  assign NAMatch = na_hi_ok_q & (&((NABase_q ~^ PhysicalAddress[31:0]) | NAMask_q));
`ifndef SYNTHESIS
  logic [7:0]           PMPCfg_q;
  logic [P.PA_BITS-3:0] PMPAdr_q;
  logic                 seen_q = 1'b0;
  always_ff @(posedge clk) begin PMPCfg_q <= PMPCfg; PMPAdr_q <= PMPAdr; seen_q <= 1'b1; end
  always_comb if (seen_q && (PMPCfg_q == PMPCfg) && (PMPAdr_q == PMPAdr))
    a_pmp_predecode: assert ((NAMask_q == NAMask[31:0]) && (NABase_q == NABase[31:0])
                             && (na_hi_ok_q == na_hi_ok));
`endif
`else
  assign NAMatch = na_hi_ok & (&((NABase[31:0] ~^ PhysicalAddress[31:0]) | NAMask[31:0]));
`endif
`ifndef SYNTHESIS
  // Exactness for every PA the PMP verdict can matter for (PA < 2^32).
  wire  full_lt = {1'b0, PhysicalAddress} < {1'b0, PMPAdr, 2'b00};
  wire  full_na = &((NABase ~^ PhysicalAddress) | NAMask);
`ifdef PMP_PREDECODE
  // NAMatch is the registered form here (a_pmp_predecode checks it); PA32 exactness is a property of
  // the live decode.
  wire  na_live = na_hi_ok & (&((NABase[31:0] ~^ PhysicalAddress[31:0]) | NAMask[31:0]));
  always_comb if (PhysicalAddress[P.PA_BITS-1:32] == '0)
    a_pmp_pa32: assert ((PAltPMPAdr == full_lt) && (na_live == full_na));
`else
  always_comb if (PhysicalAddress[P.PA_BITS-1:32] == '0)
    a_pmp_pa32: assert ((PAltPMPAdr == full_lt) && (NAMatch == full_na));
`endif
`endif

  // finally pick the appropriate match for the access type
  assign Match = (AdrMode == TOR) ? TORMatch :
                 (AdrMode[1]) ? NAMatch : // NA4 or NAPOT
                 1'b0; // OFF never matches

  assign L = PMPCfg[7];
  assign X = PMPCfg[2];
  assign W = PMPCfg[1];
  assign R = PMPCfg[0];

endmodule
