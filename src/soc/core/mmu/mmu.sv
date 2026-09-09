///////////////////////////////////////////
// mmu.sv
//
// Written: david_harris@hmc.edu and kmacsaigoren@hmc.edu 4 June 2021
// Modified:
//
// Purpose: Memory management unit, including TLB, PMA, PMP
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

module mmu import cvw::*;  #(parameter cvw_t P,
                             parameter TLB_ENTRIES = 8, IMMU = 0) (
  input  logic                 clk, reset,
  input  logic [P.XLEN-1:0]    SATP_REGW,          // Current value of satp CSR (from privileged unit)
  input  logic                 STATUS_MXR,         // Status CSR: make executable page readable
  input  logic                 STATUS_SUM,         // Status CSR: Supervisor access to user memory
  input  logic                 STATUS_MPRV,        // Status CSR: modify machine privilege
  input  logic [1:0]           STATUS_MPP,         // Status CSR: previous machine privilege level
  input  logic                 ENVCFG_PBMTE,       // Page-based memory types enabled
  input  logic                 ENVCFG_ADUE,        // HPTW A/D Update enable
  input  logic [1:0]           PrivilegeModeW,     // Current privilege level of the processeor
  input  logic                 DisableTranslation, // virtual address translation disabled during D$ flush and HPTW walk that use physical addresses
  input  logic [P.XLEN+1:0]    VAdr,               // virtual/physical address from IEU or physical address from HPTW
  input  logic [1:0]           Size,               // access size: 00 = 8 bits, 01 = 16 bits, 10 = 32 bits , 11 = 64 bits
  input  logic [P.XLEN-1:0]    PTE,                // page table entry
  input  logic [1:0]           PageTypeWriteVal,   // page type
  input  logic                 TLBWrite,           // write TLB entry
  input  logic                 TLBFlush,           // Invalidate all TLB entries
  output logic [P.PA_BITS-1:0] PhysicalAddress,    // PAdr when no translation, or translated VAdr (TLBPAdr) when there is translation
  output logic                 TLBMiss,            // Miss TLB
  output logic                 Cacheable,          // PMA indicates memory address is cacheable
  output logic                 Idempotent,         // PMA indicates memory address is idempotent
  output logic                 SelTIM,             // Select a tightly integrated memory
  // Faults
  output logic                 InstrAccessFaultF, LoadAccessFaultM, StoreAmoAccessFaultM, // access fault sources
  output logic                 InstrPageFaultF, LoadPageFaultM, StoreAmoPageFaultM,       // page fault sources
  output logic                 UpdateDA,                                                  // page fault due to setting dirty or access bit
  output logic                 LoadMisalignedFaultM, StoreAmoMisalignedFaultM,            // misaligned fault sources
  // PMA checker signals
  input  logic [3:0]           CMOpM,                                                     // Cache management instructions
  input  logic                 AtomicAccessM, ExecuteAccessF, WriteAccessM, ReadAccessM,  // access type
  input var logic [7:0]        PMPCFG_ARRAY_REGW[P.PMP_ENTRIES-1:0],                      // PMP configuration
  input var logic [P.PA_BITS-3:0] PMPADDR_ARRAY_REGW[P.PMP_ENTRIES-1:0]                   // PMP addresses
`ifdef UCPDBG
  // UCPDBG (2026-06-21, UCP4): pass-through of the DTLB CAM-internal match state for the
  // silicon DTLB-multimatch ILA. Pure observation; macro-off byte-identical.
  ,output logic [TLB_ENTRIES-1:0] dbg_Matches      // raw per-entry CAM match vector
  ,output logic [1:0]            dbg_HitPageType  // page-type of the (OR-merged) hit
`endif
);

  logic [P.PA_BITS-1:0]        TLBPAdr;                  // physical address for TLB
  logic                        PMAInstrAccessFaultF;     // Instruction access fault from PMA
  logic                        PMPInstrAccessFaultF;     // Instruction access fault from PMP
  logic                        PMALoadAccessFaultM;      // Load access fault from PMA
  logic                        PMPLoadAccessFaultM;      // Load access fault from PMP
  logic                        PMAStoreAmoAccessFaultM;  // Store or AMO access fault from PMA
  logic                        PMPStoreAmoAccessFaultM;  // Store or AMO access fault from PMP
  logic                        DataMisalignedM;          // load or store misaligned
  logic                        Translate;                // Translation occurs when virtual memory is active and DisableTranslation is off
  logic                        TLBPageFault;             // Page fault from TLB
  logic                        ReadNoAmoAccessM;         // Read that is not part of atomic operation causes Load faults.  Otherwise StoreAmo faults
  logic [1:0]                  PBMemoryType;             // PBMT field of PTE during TLB hit, or 00 otherwise
  logic                        AtomicMisalignedCausesAccessFaultM; // Misaligned atomics are not handled by hardware even with ZICCLSM, so it throws an access fault instead of misaligned with ZICCLSM
  logic [1:0]                  EffectivePrivilegeModeW;  // Effective privilege mode accounting for MPRV


  // Get Effective Privilege Mode
  // for DLB, when mstatus.MPRV=1, use mstatus.MPP rather than the current privilege mode
  assign EffectivePrivilegeModeW = IMMU ? PrivilegeModeW : (STATUS_MPRV ? STATUS_MPP : PrivilegeModeW);

  // only instantiate TLB if Virtual Memory is supported
  if (P.VIRTMEM_SUPPORTED) begin:tlb
    logic ReadAccess, WriteAccess;
    assign ReadAccess = ExecuteAccessF | ReadAccessM; // execute also acts as a TLB read.  Execute and Read are never active for the same MMU, so safe to mix pipestages
    assign WriteAccess = WriteAccessM;
    tlb #(.P(P), .TLB_ENTRIES(TLB_ENTRIES), .ITLB(IMMU)) tlb(
          .clk, .reset,
          .SATP_MODE(SATP_REGW[P.XLEN-1:P.XLEN-P.SVMODE_BITS]),
          .SATP_ASID(SATP_REGW[P.ASID_BASE+P.ASID_BITS-1:P.ASID_BASE]),
          .VAdr(VAdr[P.XLEN-1:0]), .STATUS_MXR, .STATUS_SUM, .STATUS_MPRV, .STATUS_MPP, .ENVCFG_PBMTE, .ENVCFG_ADUE,
          .EffectivePrivilegeModeW, .ReadAccess, .WriteAccess, .CMOpM,
          .DisableTranslation, .PTE, .PageTypeWriteVal,
          .TLBWrite, .TLBFlush, .TLBPAdr, .TLBMiss,
          .Translate, .TLBPageFault, .UpdateDA, .PBMemoryType
`ifdef UCPDBG
          , .dbg_Matches, .dbg_HitPageType
`endif
          );
  end else begin:tlb // just pass address through as physical
    assign Translate    = 1'b0;
    assign TLBMiss      = 1'b0;
    assign TLBPageFault = 1'b0;
    assign PBMemoryType = 2'b00;
    assign UpdateDA     = 1'b0;
    assign TLBPAdr      = '0;
`ifdef UCPDBG
    assign dbg_Matches     = '0;
    assign dbg_HitPageType = 2'b00;
`endif
  end

  // If translation is occurring, select translated physical address from TLB
  // the lower 12 bits are the page offset. These are never changed from the original
  // non translated address.
  mux2 #(P.PA_BITS-12) addressmux(VAdr[P.PA_BITS-1:12], TLBPAdr[P.PA_BITS-1:12], Translate, PhysicalAddress[P.PA_BITS-1:12]);
  assign PhysicalAddress[11:0] = VAdr[11:0];

  ///////////////////////////////////////////
  // Check physical memory accesses
  ///////////////////////////////////////////

  pmachecker #(P) pmachecker(.PhysicalAddress, .Size, .CMOpM,
    .AtomicAccessM, .ExecuteAccessF, .WriteAccessM, .ReadAccessM, .PBMemoryType,
    .Cacheable, .Idempotent, .SelTIM,
    .PMAInstrAccessFaultF, .PMALoadAccessFaultM, .PMAStoreAmoAccessFaultM);

  // D-2: register PMP inputs (PA + access-type signals) to break the
  // critical-path back-edge through the csr_file PMP CARRY4 cascade.
  // PMP fault on TLB-hit accesses now arrives 1 cycle later, but this is
  // SAFE because:
  //   (a) The exception path uses ONLY pma_load_fault_mem (data_path.sv:1847),
  //       never the PMP-augmented mmu.LoadAccessFaultM/StoreAmoAccessFaultM.
  //   (b) PMP faults are consumed only by HPTW, which (under Cut D-1)
  //       already registers them at its input — walker FSM sees fault 1
  //       extra cycle late on top of D-1. Walks are multi-cycle anyway.
  //   (c) Cache fires combinationally on (unregistered) mem_addr_mem and is
  //       unaffected. A faulty cached load is squashed at WB by the
  //       (delayed) PMP fault flowing through HPTW.
  // All PMP inputs must be registered together to keep PA and access-type
  // coherent — registering PA alone would let pmpchecker compare stale PA
  // against current access type.
  logic [P.PA_BITS-1:0]   PhysicalAddress_q;
  logic                   ReadAccessM_q, WriteAccessM_q, ExecuteAccessF_q;
  logic [1:0]             Size_q;
  logic [3:0]             CMOpM_q;
  logic [1:0]             EffectivePrivilegeModeW_q;

  // AUDIT-FIX PMP-P1 (cvw mmu.sv:124,159-160 — pmpchecker is COMBINATIONAL on the
  // un-registered PhysicalAddress and PMP is ORed into LoadAccessFaultM/
  // StoreAmoAccessFaultM the SAME cycle as the access): the D-2 cut above
  // registered ALL pmpchecker inputs (PmpInputReg) and the data-side trap path was
  // declared to use only the PMA fault, so a PMP-ONLY data violation (PMA permits,
  // PMP denies a locked region) on a normal load/store was taken 1 cycle late and
  // tagged the wrong instruction, under-enforcing M-mode locked regions.
  // Under PMP_DATA_FAULT_ENFORCE, the DATA-side MMU (IMMU==0) runs pmpchecker
  // COMBINATIONALLY on the live MEM-stage PA/access-type, so PMPLoadAccessFaultM/
  // PMPStoreAmoAccessFaultM are coherent with the access and the existing OR into
  // LoadAccessFaultM/StoreAmoAccessFaultM (:241-242) is taken same-effective-cycle
  // at MEM — exactly like the PMA fault, no extra stall needed (no double-count vs
  // PMA: distinct PMP* / PMA* terms ORed into the same access-fault cause, which is
  // spec-legal). The I-side MMU keeps the registered cut (its fetch-fault timing is
  // out of P1 scope). Macro-off path is byte-identical to the registered design.
`ifdef PMP_DATA_FAULT_ENFORCE
  if (IMMU == 0) begin : pmp_comb
    if (P.PMP_ENTRIES > 0) begin : pmp
      pmpchecker #(P) pmpchecker(.PhysicalAddress(PhysicalAddress), .EffectivePrivilegeModeW(EffectivePrivilegeModeW),
        .PMPCFG_ARRAY_REGW, .PMPADDR_ARRAY_REGW,
        .ExecuteAccessF(ExecuteAccessF), .WriteAccessM(WriteAccessM), .ReadAccessM(ReadAccessM), .Size(Size), .CMOpM(CMOpM),
        .PMPInstrAccessFaultF, .PMPLoadAccessFaultM, .PMPStoreAmoAccessFaultM);
    end else begin
      assign PMPInstrAccessFaultF     = 1'b0;
      assign PMPStoreAmoAccessFaultM  = 1'b0;
      assign PMPLoadAccessFaultM      = 1'b0;
    end
    // Drive the *_q nets so they are not dangling; unused on this path.
    assign PhysicalAddress_q         = PhysicalAddress;
    assign ReadAccessM_q             = ReadAccessM;
    assign WriteAccessM_q            = WriteAccessM;
    assign ExecuteAccessF_q          = ExecuteAccessF;
    assign Size_q                    = Size;
    assign CMOpM_q                   = CMOpM;
    assign EffectivePrivilegeModeW_q = EffectivePrivilegeModeW;
  end else begin : pmp_reg
    flopr #(P.PA_BITS + 3 + 2 + 4 + 2) PmpInputReg(
      .clk, .reset,
      .d({PhysicalAddress, ReadAccessM, WriteAccessM, ExecuteAccessF,
          Size, CMOpM, EffectivePrivilegeModeW}),
      .q({PhysicalAddress_q, ReadAccessM_q, WriteAccessM_q, ExecuteAccessF_q,
          Size_q, CMOpM_q, EffectivePrivilegeModeW_q}));

    if (P.PMP_ENTRIES > 0) begin : pmp
      pmpchecker #(P) pmpchecker(.PhysicalAddress(PhysicalAddress_q), .EffectivePrivilegeModeW(EffectivePrivilegeModeW_q),
        .PMPCFG_ARRAY_REGW, .PMPADDR_ARRAY_REGW,
        .ExecuteAccessF(ExecuteAccessF_q), .WriteAccessM(WriteAccessM_q), .ReadAccessM(ReadAccessM_q), .Size(Size_q), .CMOpM(CMOpM_q),
        .PMPInstrAccessFaultF, .PMPLoadAccessFaultM, .PMPStoreAmoAccessFaultM);
    end else begin
      assign PMPInstrAccessFaultF     = 1'b0;
      assign PMPStoreAmoAccessFaultM  = 1'b0;
      assign PMPLoadAccessFaultM      = 1'b0;
    end
  end
`else
  flopr #(P.PA_BITS + 3 + 2 + 4 + 2) PmpInputReg(
    .clk, .reset,
    .d({PhysicalAddress, ReadAccessM, WriteAccessM, ExecuteAccessF,
        Size, CMOpM, EffectivePrivilegeModeW}),
    .q({PhysicalAddress_q, ReadAccessM_q, WriteAccessM_q, ExecuteAccessF_q,
        Size_q, CMOpM_q, EffectivePrivilegeModeW_q}));

  if (P.PMP_ENTRIES > 0) begin : pmp
    pmpchecker #(P) pmpchecker(.PhysicalAddress(PhysicalAddress_q), .EffectivePrivilegeModeW(EffectivePrivilegeModeW_q),
      .PMPCFG_ARRAY_REGW, .PMPADDR_ARRAY_REGW,
      .ExecuteAccessF(ExecuteAccessF_q), .WriteAccessM(WriteAccessM_q), .ReadAccessM(ReadAccessM_q), .Size(Size_q), .CMOpM(CMOpM_q),
      .PMPInstrAccessFaultF, .PMPLoadAccessFaultM, .PMPStoreAmoAccessFaultM);
  end else begin
    assign PMPInstrAccessFaultF     = 1'b0;
    assign PMPStoreAmoAccessFaultM  = 1'b0;
    assign PMPLoadAccessFaultM      = 1'b0;
  end
`endif

  assign ReadNoAmoAccessM  = ReadAccessM & ~WriteAccessM;// AMO causes StoreAmo rather than Load fault

  // Misaligned faults
  always_comb // exclusion-tag: immu-wordaccess
    case(Size)
      2'b00:  DataMisalignedM = 1'b0;              // lb, sb, lbu
      2'b01:  DataMisalignedM = VAdr[0];           // lh, sh, lhu
      2'b10:  DataMisalignedM = VAdr[1] | VAdr[0]; // lw, sw, flw, fsw, lwu
      2'b11:  DataMisalignedM = |VAdr[2:0];        // ld, sd, fld, fsd
    endcase
  // When ZiCCLSM_SUPPORTED, misalgined cacheable loads and stores are handled in hardware so they do not throw a misaligned fault
  assign LoadMisalignedFaultM     = DataMisalignedM & ReadNoAmoAccessM & ~(P.ZICCLSM_SUPPORTED & Cacheable) & ~TLBMiss;
  assign StoreAmoMisalignedFaultM = DataMisalignedM & WriteAccessM & ~(P.ZICCLSM_SUPPORTED & Cacheable) & ~TLBMiss; // Store and AMO both assert WriteAccess

  // a misaligned Atomic causes an access fault rather than a misaligned fault if a misaligned load/store is handled in hardware
  // this is subtle - see privileged spec 3.6.3.3
  assign AtomicMisalignedCausesAccessFaultM = DataMisalignedM & AtomicAccessM & (P.ZICCLSM_SUPPORTED & Cacheable);

  // Access faults
  // If TLB miss and translating we want to not have faults from the PMA and PMP checkers.
  // A page fault (invalid/illegal PTE) means address translation FAILED, so the
  // physical access never happens and any PMA/PMP access fault on the bogus
  // physical address (e.g. PPN=0 from an invalid leaf) must be suppressed —
  // page fault has priority over access fault per the privileged spec. Without
  // the ~TLBPageFault gate an invalid PTE reports mcause=1/5/7 (access fault)
  // instead of 12/13/15 (page fault); on silicon this stopped the kernel oops
  // from being delegated to S-mode (OpenSBI medeleg has the page-fault bits but
  // not the access-fault bits). Reproduced by hptw_invalid_pte_fault.S.
  assign InstrAccessFaultF    = (PMAInstrAccessFaultF    | PMPInstrAccessFaultF)    & ~TLBMiss & ~TLBPageFault;

`ifdef MRET_PRIV_DBG
  // mret-priv-vs-fetch race probe (2026-06-20): every cycle the I-MMU sees a
  // fetch VA in the faulting kernel page (0x...9100-0x...91ff) OR raises an
  // access fault, dump the translate gate inputs so the cycle relationship of
  // PrivilegeModeW / Translate vs the redirected fetch can be read off the log.
  if (IMMU) begin : mret_priv_probe
    // Catch the exact faulting kernel-VA window (0xffffffff80009xxx) AND any
    // I-side access fault. Dump the FULL satp word + every translate-gate input
    // so we can read off whether Translate=0 is due to priv (EffPriv==M) or satp
    // (SATP_MODE==0/Bare) at the redirected post-mret fetch cycle.
    always @(posedge clk) begin
      if ( (VAdr[31:12] == 20'hff809) || (VAdr[15:0] == 16'h9158) || InstrAccessFaultF ) begin
        $display("IMMU_RACE @t=%0t VAdr=%h PA=%h Translate=%b satp=%h SATPmode=%h EffPriv=%b CurPriv=%b MPRV=%b MPP=%b IAF=%b PMAIAF=%b PMPIAF=%b TLBMiss=%b TLBPF=%b",
                 $time, VAdr, PhysicalAddress, Translate, SATP_REGW,
                 SATP_REGW[P.XLEN-1:P.XLEN-P.SVMODE_BITS], EffectivePrivilegeModeW,
                 PrivilegeModeW, STATUS_MPRV, STATUS_MPP, InstrAccessFaultF,
                 PMAInstrAccessFaultF, PMPInstrAccessFaultF, TLBMiss, TLBPageFault);
      end
    end
  end
`endif

`ifdef MRET_PRIV_DATA_DBG
  // OBSERVATIONAL PROBE (2026-06-26): D-MMU post-mret priv-settle race hunt.
  // For the DATA MMU (IMMU==0): every cycle a data access targets a high
  // canonical kernel VA (VAdr[63:39] all 1s), dump the translate-gate inputs.
  // Smoking gun = a high kernel VA with Translate=0 / EffPriv=M while paging is
  // on (SATP_MODE!=0) -> the VA is being sent to PMA un-translated (Bare). Pure
  // observation; macro-off byte-identical.
  if (IMMU == 0) begin : dmmu_priv_probe
    always @(posedge clk) begin
      // Fire on a high-canonical kernel VA (bits 63:39 all 1) OR the directed
      // silent-variant test data page (VA 0x80400xxx — a LOW canonical VA whose
      // Bare-mode truncation lands in-DRAM at PA 0x80400xxx, NOT the mapped PA
      // 0x80600xxx, so the unfixed race reads a WRONG value with NO fault).
      if ( ( (&VAdr[P.XLEN-1:39]) || (VAdr[31:12] == 20'h80400) )
           && (ReadAccessM | WriteAccessM) && ~DisableTranslation ) begin
        $display("DMMU_RACE @t=%0t VA=%h PA=%h Translate=%b satp=%h SATPmode=%h EffPriv=%b CurPriv=%b MPRV=%b MPP=%b Rd=%b Wr=%b TLBMiss=%b LAF=%b SAF=%b",
                 $time, VAdr, PhysicalAddress, Translate, SATP_REGW,
                 SATP_REGW[P.XLEN-1:P.XLEN-P.SVMODE_BITS], EffectivePrivilegeModeW,
                 PrivilegeModeW, STATUS_MPRV, STATUS_MPP, ReadAccessM, WriteAccessM,
                 TLBMiss, LoadAccessFaultM, StoreAmoAccessFaultM);
      end
    end
  end
`endif

  // hw_013/hw_014 diag (2026-06-06): show I-side, D-side load, and D-side store fault paths
  always @(posedge clk) if (InstrAccessFaultF) begin
    $display("MMU_DBG[%s]: InstrAccessFault VA=%h PA=%h PMA=%b PMP=%b TLBMiss=%b",
             IMMU ? "I" : "D", VAdr, PhysicalAddress, PMAInstrAccessFaultF, PMPInstrAccessFaultF, TLBMiss);
  end
  always @(posedge clk) if (LoadAccessFaultM) begin
    $display("MMU_DBG[%s]: LoadAccessFault  VA=%h PA=%h PMA=%b PMP=%b TLBMiss=%b",
             IMMU ? "I" : "D", VAdr, PhysicalAddress, PMALoadAccessFaultM, PMPLoadAccessFaultM, TLBMiss);
  end
  always @(posedge clk) if (StoreAmoAccessFaultM) begin
    $display("MMU_DBG[%s]: StoreAccessFault VA=%h PA=%h PMA=%b PMP=%b TLBMiss=%b",
             IMMU ? "I" : "D", VAdr, PhysicalAddress, PMAStoreAmoAccessFaultM, PMPStoreAmoAccessFaultM, TLBMiss);
  end
  assign LoadAccessFaultM     = (PMALoadAccessFaultM     | PMPLoadAccessFaultM     | AtomicMisalignedCausesAccessFaultM & ReadNoAmoAccessM)     & ~TLBMiss & ~TLBPageFault;
  assign StoreAmoAccessFaultM = (PMAStoreAmoAccessFaultM | PMPStoreAmoAccessFaultM | AtomicMisalignedCausesAccessFaultM & WriteAccessM) & ~TLBMiss & ~TLBPageFault;

  // diag (2026-06-15): show page-fault path so the access-fault-vs-page-fault
  // priority can be confirmed in sim (hptw_invalid_pte_fault.S).
  always @(posedge clk) if (LoadPageFaultM | StoreAmoPageFaultM | InstrPageFaultF) begin
    $display("MMU_DBG[%s]: PageFault VA=%h Load=%b Store=%b Instr=%b TLBPageFault=%b",
             IMMU ? "I" : "D", VAdr, LoadPageFaultM, StoreAmoPageFaultM, InstrPageFaultF, TLBPageFault);
  end

  // Specify which type of page fault is occurring
  assign InstrPageFaultF    = TLBPageFault & ExecuteAccessF;
  assign LoadPageFaultM     = TLBPageFault & ReadNoAmoAccessM;
  assign StoreAmoPageFaultM = TLBPageFault & (WriteAccessM | (|CMOpM));
endmodule
