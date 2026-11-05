#!/usr/bin/env python3
"""nv_patch_512mb.py — widen the DRAM window from 128 MB to 512 MB for DDR3_NV builds only.

Run from the Concordia-2 repo root:  python3 scripts/nv_patch_512mb.py
Every change is behind `ifdef DDR3_NV; without that define (A7, AXKU5, simulation) the
preprocessed RTL is byte-identical to before. Each anchor must match exactly the expected
number of times, otherwise NOTHING is written.

  axi_intercon.sv        crossbar DRAM rule end 0x88000000 -> `C2_DRAM_END (0xA0000000 under NV)
  axi_mig_id_adapter.sv  address mask 0x07FFFFFF (x2)      -> `C2_DRAM_MASK (0x1FFFFFFF under NV)
  config.vh              UNCORE_RAM_RANGE / EXT_MEM_RANGE  -> 0x1FFFFFFF under NV
  adrdecs.sv             DMEM_MASK / IMEM_MASK             -> 0x1fffffff under NV
"""
import sys, pathlib

MACROS = """`ifndef C2_DRAM_MASK
`ifdef DDR3_NV
  `define C2_DRAM_MASK 32'h1FFFFFFF   // Nexys Video: 512 MB DDR3 (nv-port)
  `define C2_DRAM_END  32'hA0000000
`else
  `define C2_DRAM_MASK 32'h07FFFFFF   // 128 MB (A7 DDR2 / AXKU5 / sim)
  `define C2_DRAM_END  32'h88000000
`endif
`endif
"""

def ifdef_line(old, new_val, old_val):
    new = old.replace(old_val, new_val)
    return f"`ifdef DDR3_NV\n{new}`else\n{old}`endif\n"

edits = [
    ("src/soc/AxiInterconnect/axi_intercon.sv", [
        ("end_addr: 32'h88000000}}; // 128 MB DRAM → MIG",
         "end_addr: `C2_DRAM_END}}; // DRAM → MIG: 128 MB, 512 MB under DDR3_NV", 1),
    ], True),
    ("src/soc/core/axi_mig_id_adapter.sv", [
        ("32'h07FFFFFF", "`C2_DRAM_MASK", 2),
    ], True),
    ("src/soc/core/rv64gc/config.vh", [
        ("localparam logic [63:0] UNCORE_RAM_RANGE = 64'h07FFFFFF;\n",
         ifdef_line("localparam logic [63:0] UNCORE_RAM_RANGE = 64'h07FFFFFF;\n", "64'h1FFFFFFF", "64'h07FFFFFF"), 1),
        ("localparam logic [63:0] EXT_MEM_RANGE    = 64'h07FFFFFF;\n",
         ifdef_line("localparam logic [63:0] EXT_MEM_RANGE    = 64'h07FFFFFF;\n", "64'h1FFFFFFF", "64'h07FFFFFF"), 1),
    ], False),
    ("src/soc/core/mmu/adrdecs.sv", [
        ("  localparam logic [63 : 0] DMEM_MASK  = 'h07ffffff;\n  localparam logic [63 : 0] IMEM_MASK  = 'h07ffffff;\n",
         "`ifdef DDR3_NV\n  // nv-port: 512 MB DDR3 on the Nexys Video\n"
         "  localparam logic [63 : 0] DMEM_MASK  = 'h1fffffff;\n  localparam logic [63 : 0] IMEM_MASK  = 'h1fffffff;\n"
         "`else\n"
         "  localparam logic [63 : 0] DMEM_MASK  = 'h07ffffff;\n  localparam logic [63 : 0] IMEM_MASK  = 'h07ffffff;\n"
         "`endif\n", 1),
    ], False),
]

out = {}
for path, reps, need_macros in edits:
    p = pathlib.Path(path)
    if not p.exists():
        sys.exit(f"*** {path} not found (run from the repo root)")
    s = p.read_text()
    if "C2_DRAM_MASK" in s or "nv-port: 512 MB" in s or "`ifdef DDR3_NV\nlocalparam logic [63:0] UNCORE" in s:
        sys.exit(f"*** {path} already patched -- nothing written")
    for old, new, n in reps:
        c = s.count(old)
        if c != n:
            sys.exit(f"*** {path}: anchor {old[:50]!r} found {c}x, expected {n} -- nothing written")
        s = s.replace(old, new)
    if need_macros:
        s = MACROS + s
    out[p] = s

for p, s in out.items():
    p.write_text(s)
    print(f"patched {p}")
print("done: 4 files. Build with ::BOARD_NV 1 (defines DDR3_NV).")
