// C2_DDR_512M: boards with 512 MB of DDR mapped at 0x8000_0000 (Nexys Video, VC707). Without it the
// core's own memory map ends at 128 MB and every access above faults, whatever the bus decodes.
`ifdef DDR3_NV
  `ifndef C2_DDR_512M
    `define C2_DDR_512M
  `endif
`endif
`ifdef DDR3_VC707
  `ifndef C2_DDR_512M
    `define C2_DDR_512M
  `endif
`endif
//////////////////////////////////////////
// config.vh
//
// Written: David_Harris@hmc.edu 4 January 2021
// Modified: Jordan Carlin jcarlin@hmc.edu 14 May 2024
//
// Purpose: Specify which features of Wally are enabled and set
//          configuration parameters
//
// A component of the Wally configurable RISC-V project.
//
// Copyright (C) 2021 Harvey Mudd College & Oklahoma State University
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

// `include "BranchPredictorType.vh"

// RV32 or RV64: XLEN = 32 or 64
localparam XLEN = 32'd64;

// IEEE 754 compliance
localparam logic IEEE754 = 0;

// RISC-V configuration per specification
// Base instruction set (defaults to I if E is not supported)
localparam logic E_SUPPORTED = 0;

// Integer instruction set extensions
localparam logic ZIFENCEI_SUPPORTED = 1; // Instruction-Fetch fence
localparam logic ZICSR_SUPPORTED    = 1; // CSR Instructions
localparam logic ZICCLSM_SUPPORTED  = 0; // Misaligned loads/stores: HW has NO misaligned-assembly in the LSU (a misaligned cacheable access silently returns/writes the aligned-down word — proven by misalign_zicclsm_data/store.S). Setting 1 suppressed the misalign trap for cacheable addrs => SILENT DATA CORRUPTION. Set 0 so ALL misaligned accesses trap (mcause 4/6, mtval=exact EA) into OpenSBI's byte-by-byte emulator (sbi_misaligned_ldst.c). 2026-07-28.
localparam logic ZICOND_SUPPORTED   = 1; // Integer conditional operations

// Multiplication & division extensions
// M implies (and in the configuration file requires) Zmmul
localparam logic M_SUPPORTED     = 1;
localparam logic ZMMUL_SUPPORTED = 1;

// Atomic extensions
// A extension is Zaamo + Zalrsc
localparam logic ZAAMO_SUPPORTED  = 1;
localparam logic ZALRSC_SUPPORTED = 1;

// Bit manipulation extensions
// B extension is Zba + Zbb + Zbs
localparam logic ZBA_SUPPORTED = 1;
localparam logic ZBB_SUPPORTED = 1;
localparam logic ZBS_SUPPORTED = 1;
localparam logic ZBC_SUPPORTED = 1;

// Scalar crypto extensions
// Zkn is all 6 of these
localparam logic ZBKB_SUPPORTED = 1;
localparam logic ZBKC_SUPPORTED = 1;
localparam logic ZBKX_SUPPORTED = 1;
localparam logic ZKND_SUPPORTED = 1;
localparam logic ZKNE_SUPPORTED = 1;
localparam logic ZKNH_SUPPORTED = 1;

// Compressed extensions
// C extension is Zca + Zcf (if RV32 and F supported) + Zcd (if D supported)
// All compressed extensions require Zca
localparam logic ZCA_SUPPORTED = 1;
localparam logic ZCB_SUPPORTED = 1;
localparam logic ZCF_SUPPORTED = 0; // RV32 only, requires F
localparam logic ZCD_SUPPORTED = 1; // requires D

// Floating point extensions
localparam logic F_SUPPORTED   = 1;
localparam logic D_SUPPORTED   = 1;
localparam logic Q_SUPPORTED   = 0;
localparam logic ZFH_SUPPORTED = 1;
localparam logic ZFA_SUPPORTED = 1;

// privilege modes
localparam logic S_SUPPORTED = 1; // Supervisor mode
localparam logic U_SUPPORTED = 1; // User mode

// Supervisor level extensions
localparam logic SSTC_SUPPORTED = 1; // Supervisor-mode timer interrupts

// Hardware performance counters
localparam logic ZICNTR_SUPPORTED = 1;
localparam logic ZIHPM_SUPPORTED  = 0;
localparam COUNTERS = 12'd4;

// Cache-management operation extensions
localparam logic ZICBOM_SUPPORTED = 1;
localparam logic ZICBOZ_SUPPORTED = 1;
localparam logic ZICBOP_SUPPORTED = 1;

// Virtual memory extensions
// AUDIT-FIX TLB-HYG (AUDIT_TLB_INTERNALS_VS_UPSTREAM.md #2): ISA is rv64imac_zicsr_zifencei
// (DTS riscv,isa) — the kernel never sets PTE.N (Svnapot) or PTE.PBMT (Svpbmt). Disabling
// these matches the advertised ISA and removes the ONLY latent DTLB multi-match surface
// (tlbcamline MatchNAPOT softening Match0). With N=0/PBMT=0 these were already inert, so
// disabling them is functionally a no-op for this OS but eliminates the latent hazard.
localparam logic SVPBMT_SUPPORTED  = 1; // REVERTED 2026-06-22: TLB-hyg=0 suspected trace_event_init regressor (ucp5 passed with =1); redo hygiene later
localparam logic SVNAPOT_SUPPORTED = 1; // REVERTED 2026-06-22: same
localparam logic SVINVAL_SUPPORTED = 1;
localparam logic SVADU_SUPPORTED   = 1;


// LSU microarchitectural Features
localparam logic BUS_SUPPORTED = 1;
localparam logic DCACHE_SUPPORTED = 1;
localparam logic ICACHE_SUPPORTED = 1;
localparam logic VIRTMEM_SUPPORTED = 1;
localparam logic VECTORED_INTERRUPTS_SUPPORTED = 1;
localparam logic BIGENDIAN_SUPPORTED = 1;

// TLB configuration.  Entries should be a power of 2
// ITLB_16 / DTLB_16 (2026-10-14, fmax): 16-entry TLBs halve the VA-bit fan-out into the CAM
// (66-114 at 32 entries) and take one LUT level out of the one-hot PTE read mux. The D-TLB ->
// PA -> PMP -> precheck cone headed every 152.9 MHz build. Capacity trade-off, not cycle-identical.
`ifdef ITLB_16
localparam ITLB_ENTRIES = 32'd16;
`else
localparam ITLB_ENTRIES = 32'd32;
`endif
`ifdef DTLB_16
localparam DTLB_ENTRIES = 32'd16;
`else
localparam DTLB_ENTRIES = 32'd32;
`endif

// Cache configuration.  Sizes should be a power of two
// typical configuration 4 ways, 4096 bytes per way, 256 bit or more lines
localparam DCACHE_NUMWAYS = 32'd4;
localparam DCACHE_WAYSIZEINBYTES = 32'd4096;
localparam DCACHE_LINELENINBITS = 32'd512;
localparam ICACHE_NUMWAYS = 32'd4;
localparam ICACHE_WAYSIZEINBYTES = 32'd4096;
localparam ICACHE_LINELENINBITS = 32'd512;
localparam CACHE_SRAMLEN = 32'd128;

// Integer Divider Configuration
// IDIV_BITSPERCYCLE must be 1, 2, or 4
localparam IDIV_BITSPERCYCLE = 32'd4;
localparam logic IDIV_ON_FPU = 1;

// Legal number of PMP entries are 0, 16, or 64
// PMP=8 reduces pmpchecker's CARRY4 cascade depth from 6 to 3 stages
// (csr_file PMP address compare). Standard OpenSBI/Linux configs use ≤8 regions.
localparam PMP_ENTRIES = 32'd8;

// grain size should be a full cache line to avoid problems with accesses within a cache line
// that span grain boundaries but are handled without a spill
// F-A9 (2026-06-06): aligned to csr_file.sv's hardcoded PMP_G=3 (32-byte grain),
// which is the value the live RTL has used since Yocto Phase 1+2. Reverting to
// 4 here without retuning csr_file.sv would mismatch pmpaddr_read_view alignment
// vs pmpadrdec NAPOT region size. See ZERO_BUG_TOLERANCE_POLICY_2026_06_06.md.
localparam PMP_G = 32'd3;  //e.g. 3 for 32-byte grains; matches csr_file.sv PMP_G

// Address space
localparam logic [63:0] RESET_VECTOR = 64'h0000000080000000;

// WFI Timeout Wait
localparam WFI_TIMEOUT_BIT = 32'd16;

// =============================================================================
// WARNING 2026-09-30: MOST OF THIS BLOCK IS DEAD CONFIG.
//
// adrdecs.sv (the PMA decoder, the only consumer) was rewritten for this SoC and
// uses the *_BASE_ADDRESS names further down -- UART1_BASE_ADDRESS 0x20000000,
// GPIO_BASE_ADDRESS 0x20000100, SPI2_BASE_ADDRESS 0x20000280, CLINT 0x20010000,
// PLIC 0x21000000. The stock CVW names below (UART_BASE 0x10000000, GPIO_BASE
// 0x10060000, SPI_BASE 0x10040000, CLINT_BASE 0x02000000, PLIC_BASE 0x0C000000,
// DTIM/IROM/EXT_MEM/SDC) match NOTHING in this design and have no decoder.
//
// They are NOT deleted because parameter-defs.vh copies every field into the
// cvw_t P struct and cvw.sv declares them, so removing one means editing three
// files -- risk with no functional gain.
//
// BOOTROM_BASE/RANGE are the EXCEPTION: they ARE live, read by adrdecs.sv's
// bootromdec. BOOTROM_BASE sat at the stock 0x00001000 for the life of this
// project, so no PMA region covered the 0xFFFFF000 reset PC and the boot ROM
// could never execute. Fixing that constant alone did nothing, because the stock
// bootromdec was commented out -- both had to change. See
// docs/BOOTROM_GATE1_RESULT.md. Before editing anything here, CHECK adrdecs.sv
// actually reads it.
// =============================================================================
// Peripheral Physical Addresses
// Peripheral memory space extends from BASE to BASE+RANGE
// Range should be a thermometer code with 0's in the upper bits and 1s in the lower bits
localparam logic DTIM_SUPPORTED = 0;
localparam logic [63:0] DTIM_BASE        = 64'h80000000;
localparam logic [63:0] DTIM_RANGE       = 64'h007FFFFF;
localparam logic IROM_SUPPORTED = 0;
localparam logic [63:0] IROM_BASE        = 64'h80000000;
localparam logic [63:0] IROM_RANGE       = 64'h007FFFFF;
localparam logic BOOTROM_SUPPORTED = 1;
// 2026-09-29: was 64'h00001000 -- the stock CVW default, never retargeted to this SoC.
// The reset PC is 0xFFFFF000 (data_path.sv PC_inst) and soc_top decodes
// 0xFFFFF000-0xFFFFFFFF, but no PMA execute region covered it, so every reset fetch
// took an instruction access fault (PMA=1 PMP=0). See docs/BOOTROM_GATE1_RESULT.md.
localparam logic [63:0] BOOTROM_BASE     = 64'hFFFFF000;
// 2026-09-29: 0xFFF -> 0x3FF. 1 KB, matching boot_rom_axi's WORDS=256 and the AXI
// decode rule. adrdec treats RANGE as a don't-care mask, so this is exactly
// 0xFFFFF000-0xFFFFF3FF with no aliasing above the ROM.
localparam logic [63:0] BOOTROM_RANGE    = 64'h000003FF;
localparam logic BOOTROM_PRELOAD = 1'b0;
localparam logic UNCORE_RAM_SUPPORTED = 1;
localparam logic [63:0] UNCORE_RAM_BASE  = 64'h80000000;
`ifdef C2_DDR_512M
localparam logic [63:0] UNCORE_RAM_RANGE = 64'h1FFFFFFF;
`else
localparam logic [63:0] UNCORE_RAM_RANGE = 64'h07FFFFFF;
`endif
localparam logic UNCORE_RAM_PRELOAD = 1'b0;
localparam logic EXT_MEM_SUPPORTED = 0;
localparam logic [63:0] EXT_MEM_BASE     = 64'h80000000;
`ifdef C2_DDR_512M
localparam logic [63:0] EXT_MEM_RANGE    = 64'h1FFFFFFF;
`else
localparam logic [63:0] EXT_MEM_RANGE    = 64'h07FFFFFF;
`endif
// localparam logic CLINT_SUPPORTED = 1;
localparam logic [63:0] CLINT_BASE       = 64'h02000000;
localparam logic [63:0] CLINT_RANGE      = 64'h0000FFFF;
// localparam logic GPIO_SUPPORTED = 1;
localparam logic [63:0] GPIO_BASE        = 64'h10060000;
localparam logic [63:0] GPIO_RANGE       = 64'h000000FF;
localparam logic UART_SUPPORTED = 1;
localparam logic [63:0] UART_BASE        = 64'h10000000;
localparam logic [63:0] UART_RANGE       = 64'h00000007;
// localparam logic PLIC_SUPPORTED = 1;
localparam logic [63:0] PLIC_BASE        = 64'h0C000000;
localparam logic [63:0] PLIC_RANGE       = 64'h03FFFFFF;
localparam logic SDC_SUPPORTED = 0;
localparam logic [63:0] SDC_BASE         = 64'h00013000;
localparam logic [63:0] SDC_RANGE        = 64'h00000FFF;
localparam logic SPI_SUPPORTED = 1;
localparam logic [63:0] SPI_BASE         = 64'h10040000;
localparam logic [63:0] SPI_RANGE        = 64'h00000FFF;

localparam logic CLINT_SUPPORTED = 1;
localparam logic GPIO_SUPPORTED  = 1;
localparam logic PLIC_SUPPORTED  = 1;
localparam logic UART1_SUPPORTED = 1;
localparam logic UART2_SUPPORTED = 1;
localparam logic SPI1_SUPPORTED  = 1;
localparam logic SPI2_SUPPORTED  = 1;
localparam logic I2C_SUPPORTED   = 1;
localparam logic DMEM_SUPPORTED  = 1;
localparam logic IMEM_SUPPORTED  = 1;
localparam logic PTC_SUPPORTED   = 1;
localparam logic ERRCAP_SUPPORTED = 1;   // apb_err_cap (BL-01)

localparam logic [63 : 0] DMEM_BASE_ADDRESS  = 32'h80000000;
localparam logic [63 : 0] DMEM_END_ADDRESS   = 32'h8003FFFF;
localparam logic [63 : 0] IMEM_BASE_ADDRESS  = 32'h80000000;
localparam logic [63 : 0] IMEM_END_ADDRESS   = 32'h8003FFFF;
localparam logic [63 : 0] UART1_BASE_ADDRESS = 32'h20000000;
localparam logic [63 : 0] UART1_END_ADDRESS  = 32'h2000007F;
localparam logic [63 : 0] UART2_BASE_ADDRESS = 32'h20000080;
localparam logic [63 : 0] UART2_END_ADDRESS  = 32'h200000FF;
localparam logic [63 : 0] GPIO_BASE_ADDRESS  = 32'h20000100;
localparam logic [63 : 0] GPIO_END_ADDRESS   = 32'h200001FF;
localparam logic [63 : 0] SPI1_BASE_ADDRESS  = 32'h20000200;
localparam logic [63 : 0] SPI1_END_ADDRESS   = 32'h2000027F;
localparam logic [63 : 0] SPI2_BASE_ADDRESS  = 32'h20000280;
localparam logic [63 : 0] SPI2_END_ADDRESS   = 32'h200002FF;
localparam logic [63 : 0] I2C_BASE_ADDRESS   = 32'h20000300;
localparam logic [63 : 0] I2C_END_ADDRESS    = 32'h200003FF;
localparam logic [63 : 0] PTC_BASE_ADDRESS   = 32'h20000400;
localparam logic [63 : 0] PTC_END_ADDRESS    = 32'h200004FF;
localparam logic [63 : 0] ERRCAP_BASE_ADDRESS = 32'h20000700;   // APB error capture (BL-01)
localparam logic [63 : 0] ERRCAP_END_ADDRESS  = 32'h200007FF;
localparam logic [63 : 0] CLINT_BASE_ADDRESS = 32'h20010000;
localparam logic [63 : 0] CLINT_END_ADDRESS  = 32'h2001FFFF;
localparam logic [63 : 0] PLIC_BASE_ADDRESS  = 32'h21000000;
localparam logic [63 : 0] PLIC_END_ADDRESS   = 32'h24FFFFFC;

// Bus Interface width
localparam AHBW = (XLEN);

// Test modes

// AHB
localparam RAM_LATENCY = 32'b0;
localparam logic BURST_EN = 1;

// Tie GPIO outputs back to inputs
localparam logic GPIO_LOOPBACK_TEST = 1;
localparam logic SPI_LOOPBACK_TEST  = 1;

// Hardware configuration
localparam UART_PRESCALE = 32'd1;

// Interrupt configuration
localparam PLIC_NUM_SRC = 32'd10;
// comment out the following if >=32 sources
localparam PLIC_NUM_SRC_LT_32 = (PLIC_NUM_SRC < 32);
localparam PLIC_GPIO_ID = 32'd3;
localparam PLIC_UART_ID = 32'd10;
localparam PLIC_SPI_ID = 32'd6;
localparam PLIC_SDC_ID = 32'd9;

// Branch prediction
localparam logic BPRED_SUPPORTED = 1;
localparam BPRED_TYPE = `BP_GSHARE; // BP_GSHARE_BASIC, BP_GLOBAL, BP_GLOBAL_BASIC, BP_TWOBIT
localparam BPRED_SIZE = 32'd10;
localparam BPRED_NUM_LHR = 32'd6;
localparam BTB_SIZE = 32'd10;
localparam RAS_SIZE = 32'd16;
localparam INSTR_CLASS_PRED = 1;

// FPU division architecture
localparam RADIX = 32'd4;
localparam DIVCOPIES = 32'd4;

// Memory synthesis configuration
localparam logic USE_SRAM = 0;

// `include "config-shared.vh"
