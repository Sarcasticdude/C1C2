///////////////////////////////////////////
// tlb.sv
//
// Written: jtorrey@hmc.edu 16 February 2021
// Modified: kmacsaigoren@hmc.edu 1 June 2021
//            Implemented SV48 on top of SV39. This included adding the SvMode signal,
//            and using it to decide the translate signal and get the virtual page number
//
// Purpose: Translation lookaside buffer
//          Cache of virtural-to-physical address translations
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

/**
 * SV32 specs
 * ----------
 * Virtual address [31:0] (32 bits)
 *    [________________________________]
 *     |--VPN1--||--VPN0--||----OFF---|
 *         10        10         12
 *
 * Physical address [33:0] (34 bits)
 *  [__________________________________]
 *   |---PPN1---||--PPN0--||----OFF---|
 *        12         10         12
 *
 * Page Table Entry [31:0] (32 bits)
 *    [________________________________]
 *     |---PPN1---||--PPN0--|||DAGUXWRV
 *          12         10    ^^
 *                         RSW(2) -- for OS
 */

// The TLB will have 2**ENTRY_BITS total entries
module tlb import cvw::*;  #(parameter cvw_t P,
                             parameter TLB_ENTRIES = 8, ITLB = 0) (
  input logic                      clk, reset,
  input  logic [P.SVMODE_BITS-1:0] SATP_MODE,        // Current address translation mode
  input  logic [P.ASID_BITS-1:0]   SATP_ASID,
  input  logic                     STATUS_MXR, STATUS_SUM, STATUS_MPRV,
  input  logic [1:0]               STATUS_MPP,
  input  logic                     ENVCFG_PBMTE,     // Page-based memory types enabled
  input  logic                     ENVCFG_ADUE,      // HPTW A/D Update enable
  input  logic [1:0]               EffectivePrivilegeModeW,   // Current privilege level of the processeor, accounting for mstatus.MPRV
  input  logic                     ReadAccess,
  input  logic                     WriteAccess,
  input  logic [3:0]               CMOpM,
  input  logic                     DisableTranslation,
  input  logic [P.XLEN-1:0]        VAdr,             // address input before translation (could be physical or virtual)
  input  logic [P.XLEN-1:0]        PTE,              // page table entry to write
  input  logic [1:0]               PageTypeWriteVal,
  input  logic                     TLBWrite,
  input  logic                     TLBFlush,
  output logic [P.PA_BITS-1:0]     TLBPAdr,
  output logic                     TLBMiss,
  output logic                     Translate,
  output logic                     TLBPageFault,
  output logic                     UpdateDA,
  output logic [1:0]               PBMemoryType,    // PBMT field of PTE during TLB hit, or 00 otherwise
  output logic                     TLBNotReady      // DMMU_2CYCLE: a translated access whose lookup is not registered yet
);

  logic [TLB_ENTRIES-1:0]         Matches, WriteEnables, PTE_Gs, PTE_NAPOTs; // used as the one-hot encoding of WriteIndex
  // Sections of the virtual and physical addresses
  logic [P.VPN_BITS-1:0]          VPN;
  logic [P.PPN_BITS-1:0]          PPN;
  // Sections of the page table entry
  logic [11:0]                    PTEAccessBits;
  logic [1:0]                     HitPageType;
  logic                           CAMHit;
  logic                           TLBHit;
  logic                           SV39Mode;
  logic                           Misaligned;
  logic                           MegapageMisaligned;
  logic                           PTE_N;         // NAPOT page table entry
  logic                           NAPOT4;        // pte.ppn[3:0] = 1000, indicating 64 KiB continuous NAPOT region

  if(P.XLEN == 32) begin
    assign MegapageMisaligned = |(PPN[9:0]); // must have zero PPN0
    assign Misaligned = (HitPageType == 2'b01) & MegapageMisaligned;
  end else begin // 64-bit
    logic  GigapageMisaligned, TerapageMisaligned;
    assign TerapageMisaligned = |(PPN[26:0]); // must have zero PPN2, PPN1, PPN0
    assign GigapageMisaligned = |(PPN[17:0]); // must have zero PPN1 and PPN0
    assign MegapageMisaligned = |(PPN[8:0]); // must have zero PPN0
    assign Misaligned = ((HitPageType == 2'b11) & TerapageMisaligned) |
              ((HitPageType == 2'b10) & GigapageMisaligned) |
              ((HitPageType == 2'b01) & MegapageMisaligned);
  end

  assign VPN = VAdr[P.VPN_BITS+11:12];
  assign NAPOT4 = (PPN[3:0] == 4'b1000); // 64 KiB contiguous region with pte.napot_bits = 4

  // Lookup (CAM + PTE RAM select) results of THIS cycle's VPN
  logic [P.PPN_BITS-1:0] PPN_c;
  logic [11:0]           PTEAccessBits_c;
  logic [1:0]            HitPageType_c;
  logic                  CAMHit_c;
  logic                  TLBMiss_w, TLBPageFault_w, UpdateDA_w, Ready;
  wire                   TLBAccessAny = ReadAccess | WriteAccess | (|CMOpM);

  tlbcontrol #(P, ITLB) tlbcontrol(.SATP_MODE, .VAdr, .STATUS_MXR, .STATUS_SUM, .STATUS_MPRV, .STATUS_MPP, .ENVCFG_PBMTE, .ENVCFG_ADUE,
    .EffectivePrivilegeModeW, .ReadAccess, .WriteAccess, .CMOpM, .DisableTranslation,
    .PTEAccessBits, .CAMHit, .Misaligned, .NAPOT4,
    .TLBMiss(TLBMiss_w), .TLBHit, .TLBPageFault(TLBPageFault_w),
    .UpdateDA(UpdateDA_w), .SV39Mode, .Translate, .PTE_N, .PBMemoryType);

  // the LRU sees this cycle's lookup (replacement only; exact either way)
  tlblru #(TLB_ENTRIES) lru(.clk, .reset, .TLBWrite, .Matches, .TLBHit(CAMHit_c & (ReadAccess | WriteAccess | (|CMOpM))), .WriteEnables);
  tlbcam #(P, TLB_ENTRIES, P.VPN_BITS + P.ASID_BITS, P.VPN_SEGMENT_BITS)
    tlbcam(.clk, .reset, .VPN, .PageTypeWriteVal, .SV39Mode, .TLBFlush, .WriteEnables, .PTE_Gs, .PTE_NAPOTs,
           .SATP_ASID, .Matches, .HitPageType(HitPageType_c), .CAMHit(CAMHit_c));
  tlbram #(P, TLB_ENTRIES) tlbram(.clk, .reset, .PTE, .Matches, .WriteEnables, .PPN(PPN_c), .PTEAccessBits(PTEAccessBits_c), .PTE_Gs, .PTE_NAPOTs);

`ifdef DMMU_2CYCLE
  if (ITLB == 0) begin : xlat2
    // DMMU_2CYCLE (2026-10-19, CVA6-style D-MMU): cycle 1 is the CAM lookup + PTE select, REGISTERED here;
    // cycle 2 derives the PA (mixer), the permission / page-fault check (tlbcontrol) and, in mmu.sv, the
    // PMA/PMP checks from those registers. The registered lookup is used only when it is this cycle's
    // lookup too: the VPN did not change and the TLB was not written or flushed in between (Ready).
    // Otherwise the access is NOT READY: no miss, no fault, no A/D update this cycle (the next cycle
    // has the registered lookup). Exact: Ready implies CAM inputs and contents unchanged, so the
    // registered values equal this cycle's live lookup (a_xlat2_* compare with a live reference).
    logic [P.PPN_BITS-1:0] PPN_q;
    logic [11:0]           PTEAccessBits_q;
    logic [1:0]            HitPageType_q;
    logic                  CAMHit_q, lk_v_q;
    logic [P.VPN_BITS-1:0] VPN_q;
    always_ff @(posedge clk)
      if (reset) begin
        lk_v_q <= 1'b0; CAMHit_q <= 1'b0; PPN_q <= '0; PTEAccessBits_q <= '0; HitPageType_q <= '0; VPN_q <= '0;
      end else begin
        lk_v_q <= ~TLBWrite & ~TLBFlush;
        CAMHit_q <= CAMHit_c; PPN_q <= PPN_c; PTEAccessBits_q <= PTEAccessBits_c; HitPageType_q <= HitPageType_c;
        VPN_q <= VPN;
      end
    assign Ready         = lk_v_q & (VPN_q == VPN);
`ifndef SYNTHESIS
    // live (1-cycle) reference translation of this cycle's lookup: must equal the 2-cycle one when Ready
    logic r_miss, r_hit, r_pf, r_upd, r_sv39, r_tr, r_n; logic [1:0] r_pbmt; logic [P.PA_BITS-1:0] r_padr;
    logic r_mis, r_napot4;
    if (P.XLEN == 32) begin : rmis32
      assign r_mis = (HitPageType_c == 2'b01) & (|PPN_c[9:0]);
    end else begin : rmis64
      assign r_mis = ((HitPageType_c == 2'b11) & (|PPN_c[26:0])) | ((HitPageType_c == 2'b10) & (|PPN_c[17:0]))
                   | ((HitPageType_c == 2'b01) & (|PPN_c[8:0]));
    end
    assign r_napot4 = (PPN_c[3:0] == 4'b1000);
    tlbcontrol #(P, ITLB) ref_ctl(.SATP_MODE, .VAdr, .STATUS_MXR, .STATUS_SUM, .STATUS_MPRV, .STATUS_MPP, .ENVCFG_PBMTE,
      .ENVCFG_ADUE, .EffectivePrivilegeModeW, .ReadAccess, .WriteAccess, .CMOpM, .DisableTranslation,
      .PTEAccessBits(PTEAccessBits_c), .CAMHit(CAMHit_c), .Misaligned(r_mis), .NAPOT4(r_napot4),
      .TLBMiss(r_miss), .TLBHit(r_hit), .TLBPageFault(r_pf), .UpdateDA(r_upd), .SV39Mode(r_sv39), .Translate(r_tr),
      .PTE_N(r_n), .PBMemoryType(r_pbmt));
    tlbmixer #(P) ref_mix(.VPN, .PPN(PPN_c), .HitPageType(HitPageType_c), .Offset(VAdr[11:0]), .TLBHit(r_hit),
      .PTE_N(r_n), .TLBPAdr(r_padr));
    a_xlat2_equiv: assert property (@(posedge clk) disable iff (reset)
      (Ready & Translate & TLBAccessAny) |-> (TLBMiss_w == r_miss) && (TLBPageFault_w == r_pf)
                                          && (UpdateDA_w == r_upd) && (r_miss || (TLBPAdr == r_padr)));
    // liveness: a translated access is never held not-ready for two cycles in a row unless the VPN or
    // the TLB changes every cycle
    a_xlat2_notready_1: assert property (@(posedge clk) disable iff (reset)
      ($past(TLBNotReady) & TLBNotReady) |-> ($past(VPN) != VPN) || $past(TLBWrite | TLBFlush));
`endif
    assign CAMHit        = CAMHit_q;
    assign PPN           = PPN_q;
    assign PTEAccessBits = PTEAccessBits_q;
    assign HitPageType   = HitPageType_q;
  end else begin : xlat1
    assign Ready = 1'b1;
    assign CAMHit = CAMHit_c; assign PPN = PPN_c; assign PTEAccessBits = PTEAccessBits_c; assign HitPageType = HitPageType_c;
  end
`else
  assign Ready = 1'b1;
  assign CAMHit = CAMHit_c; assign PPN = PPN_c; assign PTEAccessBits = PTEAccessBits_c; assign HitPageType = HitPageType_c;
`endif
  assign TLBMiss      = TLBMiss_w      & Ready;
  assign TLBPageFault = TLBPageFault_w & Ready;
  assign UpdateDA     = UpdateDA_w     & Ready;
  assign TLBNotReady  = Translate & TLBAccessAny & ~Ready;

  // Replace segments of the virtual page number with segments of the physical
  // page number. For 4 KB pages, the entire virtual page number is replaced.
  // For superpages, some segments are considered offsets into a larger page.
  tlbmixer #(P) Mixer(.VPN, .PPN, .HitPageType, .Offset(VAdr[11:0]), .TLBHit, .PTE_N, .TLBPAdr);



endmodule
