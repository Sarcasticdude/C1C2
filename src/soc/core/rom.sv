// SUPERSEDED 2026-09-30 -- NOT INSTANTIATED, NOT IN ANY BUILD LIST.
//
// The boot ROM is now a read-only AXI slave: soc/core/boot_rom_axi.sv, decoded by
// the AXI crossbar at 0xFFFFF000 (axi_intercon.sv AddrMap idx 2). This module was
// the old instruction-fetch side door, which never worked -- the core stopped
// reading soc_top's `inst` port when the I-cache moved inside it.
// See docs/BOOTROM_GATE1_RESULT.md.
//
// Kept only as the reference for the $readmemh pattern Vivado accepts:
// `logic [31:0] rom []` works, `byte mem []` does not (Synth 8-2898).
// boot_rom_axi.sv reads the SAME soc/core/rom.mem.
//
// Boot ROM (FPGA / behavioural path).
//
// Decoded range is 4 KB. soc_top.sv asserts sel_boot_rom on &current_pc[31:12],
// i.e. 0xFFFFF000-0xFFFFFFFF, and data_path.sv resets the PC to 0xFFFFF000.
//
// 2026-09-29 - ADDRESS RANGE FIX
//   The array was declared [0:255] (1 KB) while `addr` is 12 bits and the index
//   is addr>>2, which spans 0..1023. Three quarters of the decoded window had no
//   storage behind it: a fetch from 0xFFFFF400 or above read past the end of the
//   array - X in simulation, and whatever Vivado happened to infer on silicon.
//   The array now covers the full decoded window.
//
//   The array is also explicitly zero-filled before $readmemh. rom.mem is far
//   shorter than the array is deep, and without the pre-fill the unwritten
//   entries are X in simulation but 0 after synthesis - a sim/silicon divergence
//   in the one module that runs before anything else can report a fault.
//   32'h00000000 is an illegal RV instruction, so running off the end of the
//   boot program traps loudly instead of executing stale contents.
//
// DEPTH_WORDS is a knob, not decoration. The read is asynchronous, so this
// infers a distributed (LUT) ROM, and the design sits at ~90% LUT utilisation.
// While rom.mem holds only a handful of entries the rest constant-folds away and
// the cost is near zero; a full 1024-word boot program will cost several hundred
// LUTs. Shrink DEPTH_WORDS to the smallest power of two that holds the boot
// program, or convert to a synchronous read to land it in a BRAM (28% used) -
// but note that adding a cycle here would desynchronise the ROM path from
// imem_inst, which soc_top.sv muxes against one register stage downstream.
//
// The PD/ASIC path is unaffected and still 1 KB: soc_top.sv `ifdef PD_BUILD
// instantiates tsmc_rom_1k with ADR = current_pc[9:2] (256 words). A boot
// program longer than 256 instructions is FPGA-only until a deeper hard macro
// is dropped in.

module rom #(
    parameter int DEPTH_WORDS = 1024    // 4 KB - matches the decode in soc_top.sv
) (
    input  logic [11:0] addr,
    output logic [31:0] inst
);
    localparam int IDX_BITS = $clog2(DEPTH_WORDS);

    logic [31:0] rom [0:DEPTH_WORDS-1];

    initial begin
        for (int i = 0; i < DEPTH_WORDS; i++) begin
            rom[i] = 32'h00000000;
        end
        $readmemh("rom.mem", rom);
    end

    // addr[11:2] rather than addr>>2: the slice is exactly IDX_BITS wide, so the
    // index cannot run past the end of the array by construction.
    assign inst = rom[addr[IDX_BITS+1:2]];
endmodule
