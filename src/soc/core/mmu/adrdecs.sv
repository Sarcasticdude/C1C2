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
///////////////////////////////////////////
// adrdecs.sv
//
// Written: David_Harris@hmc.edu 22 June 2021
// Modified:
//
// Purpose: All the address decoders for peripherals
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

  // verilator lint_off UNOPTFLAT

module adrdecs import cvw::*;  #(parameter cvw_t P) (
  input  logic [P.PA_BITS-1:0] PhysicalAddress,
  input  logic                 AccessRW, AccessRX, AccessRWXC,
  input  logic [1:0]           Size,
  output logic [14:0]          SelRegions
);

  localparam logic [3:0]       SUPPORTED_SIZE = (P.LLEN == 32 ? 4'b0111 : 4'b1111);
  // localparam logic [63 : 0] DMEM_MASK = P.DMEM_END_ADDRESS - P.DMEM_BASE_ADDRESS;
  // localparam logic [63 : 0] IMEM_MASK = P.IMEM_END_ADDRESS - P.IMEM_BASE_ADDRESS;
  // bug#5 fix: PMA memory window was 256KB ('h3ffff) — too small for a real boot.
  // OpenSBI's hartid-spinlock AMO @0x80040008 and the kernel @0x80200000 are past
  // it, so AtomicAllowed (=SelRegions[2]=dmem) was 0 there -> Store/AMO access
  // fault. Widen to 128MB (0x07FFFFFF) to match EXT_MEM_RANGE + the AXI RAM rule
  // (0x80000000-0x88000000, Issue #20). riscv-dv addrs stay in range (no regress).
`ifdef C2_DDR_512M
  // nv-port: 512 MB DDR3 on the Nexys Video
  localparam logic [63 : 0] DMEM_MASK  = 'h1fffffff;
  localparam logic [63 : 0] IMEM_MASK  = 'h1fffffff;
`else
  localparam logic [63 : 0] DMEM_MASK  = 'h07ffffff;
  localparam logic [63 : 0] IMEM_MASK  = 'h07ffffff;
`endif
  localparam logic [63 : 0] UART1_MASK = 'h0000007F;
  localparam logic [63 : 0] UART2_MASK = 'h0000007F;
  localparam logic [64 : 0] GPIO_MASK  = 'h000000FF;
  localparam logic [64 : 0] SPI1_MASK  = 'h0000007F;
  localparam logic [64 : 0] SPI2_MASK  = 'h0000007F;
  localparam logic [64 : 0] I2C_MASK   = 'h000000FF;
  localparam logic [64 : 0] PTC_MASK   = 'h000000FF;
  localparam logic [64 : 0] ERRCAP_MASK = 'h000000FF;   // APB error capture (BL-01)
  // bug#6 fix: CLINT window was 16B ('h0F) — only covered MSIP@base+0x0. MTIMECMP
  // @base+0x4000 and MTIME@base+0xBFF8 were past it -> Store/Load access fault on
  // every timer access (would break OpenSBI/Linux timekeeping right after bug#5).
  // Widen to 64KB ('hFFFF) to match the DTB (clint@20010000 reg .. 0x10000) and
  // config CLINT_RANGE. Base 0x20010000 is 64KB-aligned so the netmask is exact.
  localparam logic [64 : 0] CLINT_MASK = 'h0000FFFF;
  // bug#7 fix: PLIC window was 'h03FFFFFC — base 0x21000000 is NOT 64MB-aligned so
  // that netmask skewed the match to 0x20000000-0x23FFFFFF (overlapped the
  // peripheral window + missed coverage). The HARDWARE decodes PLIC at
  // 0x21000000-0x21FFFFFF (16MB, wb_intercon.sv:210); 0x21000000 IS 16MB-aligned
  // so 'h00FFFFFF is the exact netmask. Matches HW (and DTB after shrinking its
  // PLIC reg to 16MB). Covers all 1-hart PLIC registers (max ~0x2120_1004).
  localparam logic [64 : 0] PLIC_MASK  = 'h00FFFFFF;
  // DMA register window (xbar slave 7, docs/DMA_INTEGRATION_PLAN.md): 4 KB at 0x20002000.
  localparam logic [63 : 0] DMA_BASE   = 64'h20002000;
  // + LiteSDCard registers (xbar slave 8, 0x20003000): one 8 KB uncached I/O region
  // 0x20002000-0x20003FFF (8 KB-aligned base, so the netmask is exact).
  localparam logic [64 : 0] DMA_MASK   = 'h00001FFF;
`ifdef ETH_NV
  // ETH_NV: c2_eth_nic registers (xbar slave 9), 4 KB at 0x20004000: uncached I/O like DMA/SD.
  localparam logic [63 : 0] NIC_BASE    = 64'h20004000;
  localparam logic [64 : 0] NIC_MASK    = 'h00000FFF;
  // ETH_NV: NIC packet buffers, 32 MB at 0x84000000. Taken OUT of the cacheable DRAM regions
  // (imem/dmem) and decoded as uncached I/O instead: C2 has no cache-maintenance instructions
  // (no Zicbom/Svpbmt), so CPU and NIC DMA agree on buffer contents only if the CPU never
  // caches them. Not executable (AccessRW), no atomics. The DTB reserves this range (no-map).
  localparam logic [63 : 0] NICBUF_BASE = 64'h84000000;
  localparam logic [64 : 0] NICBUF_MASK = 'h01FFFFFF;
  logic imem_raw, dmem_raw, dmareg_sel, nicreg_sel, nicbuf_sel;
`endif
`ifdef C1C2
  // C1C2: mailbox registers, application side (the crossbar's last slave), 4 KB at
  // 0x20006000: uncached I/O like DMA/SD.
  localparam logic [63 : 0] MBX_BASE    = 64'h20006000;
  localparam logic [64 : 0] MBX_MASK    = 'h00000FFF;
  // C1C2: the shared window, 16 MB at 0x85000000 -- the memory the secure core reads and
  // writes as well. Decoded as uncached I/O for the same reason as the NIC buffers: the two
  // cores agree on its contents only if this one never caches it. Not executable. (With
  // ETH_NV it lies inside the NIC buffer window, which is uncached already.) The DTB must
  // reserve it (no-map).
  localparam logic [63 : 0] SHWIN_BASE  = 64'h85000000;
  localparam logic [64 : 0] SHWIN_MASK  = 'h00FFFFFF;
  logic mbxreg_sel, shwin_sel;
`ifndef ETH_NV
  logic imem_raw, dmem_raw, dmareg_sel;
`endif
`endif

 // Determine which region of physical memory (if any) is being accessed
  // adrdec #(P.PA_BITS) dtimdec(PhysicalAddress, P.DTIM_BASE[P.PA_BITS-1:0], P.DTIM_RANGE[P.PA_BITS-1:0], P.DTIM_SUPPORTED, AccessRW, Size, SUPPORTED_SIZE, SelRegions[1]);
  // adrdec #(P.PA_BITS) iromdec(PhysicalAddress, P.IROM_BASE[P.PA_BITS-1:0], P.IROM_RANGE[P.PA_BITS-1:0], P.IROM_SUPPORTED, AccessRX, Size, SUPPORTED_SIZE, SelRegions[2]);
  // adrdec #(P.PA_BITS) ddr4dec(PhysicalAddress, P.EXT_MEM_BASE[P.PA_BITS-1:0], P.EXT_MEM_RANGE[P.PA_BITS-1:0], P.EXT_MEM_SUPPORTED, AccessRWXC, Size, SUPPORTED_SIZE, SelRegions[3]);
  // adrdec #(P.PA_BITS) bootromdec(PhysicalAddress, P.BOOTROM_BASE[P.PA_BITS-1:0], P.BOOTROM_RANGE[P.PA_BITS-1:0], P.BOOTROM_SUPPORTED, AccessRX, Size, SUPPORTED_SIZE, SelRegions[4]);
  // adrdec #(P.PA_BITS) uncoreramdec(PhysicalAddress, P.UNCORE_RAM_BASE[P.PA_BITS-1:0], P.UNCORE_RAM_RANGE[P.PA_BITS-1:0], P.UNCORE_RAM_SUPPORTED, AccessRWXC, Size, SUPPORTED_SIZE, SelRegions[5]);
  // adrdec #(P.PA_BITS) clintdec(PhysicalAddress, P.CLINT_BASE[P.PA_BITS-1:0], P.CLINT_RANGE[P.PA_BITS-1:0], P.CLINT_SUPPORTED, AccessRW, Size, SUPPORTED_SIZE, SelRegions[6]);
  // adrdec #(P.PA_BITS) gpiodec(PhysicalAddress, P.GPIO_BASE[P.PA_BITS-1:0], P.GPIO_RANGE[P.PA_BITS-1:0], P.GPIO_SUPPORTED, AccessRW, Size, 4'b0100, SelRegions[7]);
  // adrdec #(P.PA_BITS) uartdec(PhysicalAddress, P.UART_BASE[P.PA_BITS-1:0], P.UART_RANGE[P.PA_BITS-1:0], P.UART_SUPPORTED, AccessRW, Size, 4'b0001, SelRegions[8]);
  // adrdec #(P.PA_BITS) plicdec(PhysicalAddress, P.PLIC_BASE[P.PA_BITS-1:0], P.PLIC_RANGE[P.PA_BITS-1:0], P.PLIC_SUPPORTED, AccessRW, Size, 4'b0100, SelRegions[9]);
  // adrdec #(P.PA_BITS) sdcdec(PhysicalAddress, P.SDC_BASE[P.PA_BITS-1:0], P.SDC_RANGE[P.PA_BITS-1:0], P.SDC_SUPPORTED, AccessRW, Size, SUPPORTED_SIZE & 4'b1100, SelRegions[10]);
  // adrdec #(P.PA_BITS) spidec(PhysicalAddress, P.SPI_BASE[P.PA_BITS-1:0], P.SPI_RANGE[P.PA_BITS-1:0], P.SPI_SUPPORTED, AccessRW, Size, 4'b0100, SelRegions[11]);

  // SizeMask for all peripherals = 4'b1111 (accept byte/half/word/DOUBLEWORD).
  // The core's UNCACHED MMIO path presents every peripheral access as an 8-byte
  // AXI beat (Size=2'b11) with byte-enables selecting the real bytes (the axi2wb
  // bridge handles the actual register width). The original CVW masks (4'b0101
  // byte+word, 4'b0100 word-only) reject Size=3 -> SizeValid=0 -> no region match
  // -> SelRegions[0] -> PMAStoreAmoAccessFault on EVERY S-mode (translated) MMIO
  // store. That faulted the kernel's earlycon UART write (serial8250_early_out
  // sw -> phys 0x20000000) -> die "Fatal exception in interrupt" -> panic ->
  // silent boot (the silicon "banner then nothing"). DRAM decoders already use
  // SUPPORTED_SIZE=4'b1111. (2026-06-14)
`ifdef ETH_NV
  adrdec #(P.PA_BITS) imemdec(PhysicalAddress, P.IMEM_BASE_ADDRESS[P.PA_BITS-1:0], IMEM_MASK, P.IMEM_SUPPORTED, AccessRX, Size, SUPPORTED_SIZE, imem_raw);
  adrdec #(P.PA_BITS) dmemdec(PhysicalAddress, P.DMEM_BASE_ADDRESS[P.PA_BITS-1:0], DMEM_MASK, P.DMEM_SUPPORTED, AccessRW, Size, SUPPORTED_SIZE, dmem_raw);
  assign SelRegions[1] = imem_raw & ~nicbuf_sel;
  assign SelRegions[2] = dmem_raw & ~nicbuf_sel;
`elsif C1C2
  adrdec #(P.PA_BITS) imemdec(PhysicalAddress, P.IMEM_BASE_ADDRESS[P.PA_BITS-1:0], IMEM_MASK, P.IMEM_SUPPORTED, AccessRX, Size, SUPPORTED_SIZE, imem_raw);
  adrdec #(P.PA_BITS) dmemdec(PhysicalAddress, P.DMEM_BASE_ADDRESS[P.PA_BITS-1:0], DMEM_MASK, P.DMEM_SUPPORTED, AccessRW, Size, SUPPORTED_SIZE, dmem_raw);
  assign SelRegions[1] = imem_raw & ~shwin_sel;
  assign SelRegions[2] = dmem_raw & ~shwin_sel;
`else
  adrdec #(P.PA_BITS) imemdec(PhysicalAddress, P.IMEM_BASE_ADDRESS[P.PA_BITS-1:0], IMEM_MASK, P.IMEM_SUPPORTED, AccessRX, Size, SUPPORTED_SIZE, SelRegions[1]);
  adrdec #(P.PA_BITS) dmemdec(PhysicalAddress, P.DMEM_BASE_ADDRESS[P.PA_BITS-1:0], DMEM_MASK, P.DMEM_SUPPORTED, AccessRW, Size, SUPPORTED_SIZE, SelRegions[2]);
`endif
  adrdec #(P.PA_BITS) uart1dec(PhysicalAddress, P.UART1_BASE_ADDRESS[P.PA_BITS-1:0], UART1_MASK, P.UART1_SUPPORTED, AccessRW, Size, 4'b1111, SelRegions[3]);
  adrdec #(P.PA_BITS) uart2dec(PhysicalAddress, P.UART2_BASE_ADDRESS[P.PA_BITS-1:0], UART2_MASK, P.UART2_SUPPORTED, AccessRW, Size, 4'b1111, SelRegions[4]);
  adrdec #(P.PA_BITS) spi1dec(PhysicalAddress, P.SPI1_BASE_ADDRESS[P.PA_BITS-1:0], SPI1_MASK, P.SPI1_SUPPORTED, AccessRW, Size, 4'b1111, SelRegions[5]);
  adrdec #(P.PA_BITS) spi2dec(PhysicalAddress, P.SPI2_BASE_ADDRESS[P.PA_BITS-1:0], SPI2_MASK, P.SPI2_SUPPORTED, AccessRW, Size, 4'b1111, SelRegions[6]);
  adrdec #(P.PA_BITS) i2cdec(PhysicalAddress, P.I2C_BASE_ADDRESS[P.PA_BITS-1:0], I2C_MASK, P.I2C_SUPPORTED, AccessRW, Size, 4'b1111, SelRegions[7]);
  adrdec #(P.PA_BITS) plicdec(PhysicalAddress, P.PLIC_BASE_ADDRESS[P.PA_BITS-1:0], PLIC_MASK, P.PLIC_SUPPORTED, AccessRW, Size, 4'b1111, SelRegions[8]);
  adrdec #(P.PA_BITS) clintdec(PhysicalAddress, P.CLINT_BASE_ADDRESS[P.PA_BITS-1:0], CLINT_MASK, P.CLINT_SUPPORTED, AccessRW, Size, 4'b1111, SelRegions[9]);
  adrdec #(P.PA_BITS) gpiodec(PhysicalAddress, P.GPIO_BASE_ADDRESS[P.PA_BITS-1:0], GPIO_MASK, P.GPIO_SUPPORTED, AccessRW, Size, 4'b1111, SelRegions[10]);
  adrdec #(P.PA_BITS) ptcdec(PhysicalAddress, P.PTC_BASE_ADDRESS[P.PA_BITS-1:0], PTC_MASK, P.PTC_SUPPORTED, AccessRW, Size, 4'b1111, SelRegions[11]);

  // BOOT ROM (2026-09-29). The reset PC is 0xFFFFF000 (data_path.sv PC_inst) but no
  // region covered it: the stock CVW bootromdec above is commented out, so every
  // reset fetch fell through to SelRegions[0] -> PMAInstrAccessFaultF. Measured as
  // "MMU_DBG[I]: InstrAccessFault VA=0xfffff000 PMA=1 PMP=0 TLBMiss=0"; the boot ROM
  // had therefore never executed a single instruction. See docs/BOOTROM_GATE1_RESULT.md.
  //
  // AccessRX (fetch or read, never write) and P.BOOTROM_RANGE = 0xFFF -> 4 KB at
  // 0xFFFFF000, matching soc_top's `&current_pc[31:12]` decoder and rom.sv's depth.
  // Deliberately NOT added to CacheableRegion in pmachecker.sv: like CVA6's boot ROM
  // it is executable but uncached, so fetches issue straight to the bus.
  adrdec #(P.PA_BITS) bootromdec(PhysicalAddress, P.BOOTROM_BASE[P.PA_BITS-1:0], P.BOOTROM_RANGE[P.PA_BITS-1:0], P.BOOTROM_SUPPORTED, AccessRX, Size, SUPPORTED_SIZE, SelRegions[12]);


  // DMA (+ LiteSDCard under SDCARD_EN) registers: uncached (not in CacheableRegion), no atomics,
  // 32-bit lw/sw by software rule.
`ifdef ETH_NV
  adrdec #(P.PA_BITS) dmadec(PhysicalAddress, DMA_BASE[P.PA_BITS-1:0], DMA_MASK, 1'b1, AccessRW, Size, 4'b1111, dmareg_sel);
  adrdec #(P.PA_BITS) nicdec(PhysicalAddress, NIC_BASE[P.PA_BITS-1:0], NIC_MASK, 1'b1, AccessRW, Size, 4'b1111, nicreg_sel);
  adrdec #(P.PA_BITS) nicbufdec(PhysicalAddress, NICBUF_BASE[P.PA_BITS-1:0], NICBUF_MASK, 1'b1, AccessRW, Size, SUPPORTED_SIZE, nicbuf_sel);
`ifdef C1C2
  adrdec #(P.PA_BITS) mbxdec(PhysicalAddress, MBX_BASE[P.PA_BITS-1:0], MBX_MASK, 1'b1, AccessRW, Size, 4'b1111, mbxreg_sel);
  adrdec #(P.PA_BITS) shwindec(PhysicalAddress, SHWIN_BASE[P.PA_BITS-1:0], SHWIN_MASK, 1'b1, AccessRW, Size, SUPPORTED_SIZE, shwin_sel);
  assign SelRegions[13] = dmareg_sel | nicreg_sel | nicbuf_sel | mbxreg_sel | shwin_sel;   // all uncached I/O
`else
  assign SelRegions[13] = dmareg_sel | nicreg_sel | nicbuf_sel;   // all uncached I/O
`endif
`elsif C1C2
  adrdec #(P.PA_BITS) dmadec(PhysicalAddress, DMA_BASE[P.PA_BITS-1:0], DMA_MASK, 1'b1, AccessRW, Size, 4'b1111, dmareg_sel);
  adrdec #(P.PA_BITS) mbxdec(PhysicalAddress, MBX_BASE[P.PA_BITS-1:0], MBX_MASK, 1'b1, AccessRW, Size, 4'b1111, mbxreg_sel);
  adrdec #(P.PA_BITS) shwindec(PhysicalAddress, SHWIN_BASE[P.PA_BITS-1:0], SHWIN_MASK, 1'b1, AccessRW, Size, SUPPORTED_SIZE, shwin_sel);
  assign SelRegions[13] = dmareg_sel | mbxreg_sel | shwin_sel;   // all uncached I/O
`else
  adrdec #(P.PA_BITS) dmadec(PhysicalAddress, DMA_BASE[P.PA_BITS-1:0], DMA_MASK, 1'b1, AccessRW, Size, 4'b1111, SelRegions[13]);
`endif

  // APB error-capture registers (BL-01, ChipXPRT 2026-12-04): uncached I/O like the peripherals.
  adrdec #(P.PA_BITS) errcapdec(PhysicalAddress, P.ERRCAP_BASE_ADDRESS[P.PA_BITS-1:0], ERRCAP_MASK, P.ERRCAP_SUPPORTED, AccessRW, Size, 4'b1111, SelRegions[14]);

  assign SelRegions[0] = ~|(SelRegions[14:1]); // none of the regions are selected
endmodule

  // verilator lint_on UNOPTFLAT