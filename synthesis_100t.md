# Concordia-2 Synthesis for Nexys A7-100T (XC7A100TCSG324-1)

This document records every change made to fit Concordia-2 inside the Nexys A7-100T
FPGA (63,400 LUTs, 135 BRAM tiles, 240 DSPs). If you move to a larger board (e.g.
Nexys A7-200T, VCU118, ZCU102) you can revert all of these to recover full performance.

---

## Device Limits (XC7A100TCSG324-1)

| Resource        | Available |
|-----------------|-----------|
| Slice LUTs      | 63,400    |
| Slice Registers | 126,800   |
| Block RAM Tiles | 135       |
| DSP48E1         | 240       |

---

## Utilization Before and After

| Resource        | Original (full config) | After reductions | Headroom |
|-----------------|------------------------|------------------|----------|
| Slice LUTs      | ~117% (over limit)     | 53,637 (84.6%)   | +9,763   |
| Slice Registers | 45,574                 | 36,382 (28.7%)   | large    |
| Block RAM Tiles | 134/135                | 134/135          | 1 tile   |
| DSP48E1         | 12                     | 12               | 228      |

The biggest single reduction came from halving ROB depth — this also shrank the wide
pipeline registers (exe_mem_reg, id_exe_reg, mem_wb_reg) as a side effect since they
carry ROB forwarding data.

---

## Changes Made

### 1. Disable AES / PQC Extensions

**Why:** The AES unit (`aes_unit.sv`, `crypto_unit.sv`) and post-quantum accelerator
(`pqc_top.sv` and supporting files) added significant LUT-heavy combinational logic.
`crypto_bitmanip_lib.sv` was kept because `alu.sv` unconditionally instantiates
`clmul`, `xperm4/8`, `brev8`, `rev8`, `zip/unzip` — removing it breaks elaboration.

**File:** `run_synthesis.tcl`

```tcl
# Before (full config)
set DEFINES [list \
    USE_MIG_DDR2=1 \
    crypto=1 \
    pqc=1 \
]

# After (100T config — AES/PQC disabled)
set DEFINES [list \
    USE_MIG_DDR2=1 \
]
```

Also comment out the AES/PQC source reads in `run_synthesis.tcl`:
```tcl
# Crypto extensions (bitmanip lib MUST stay enabled — alu.sv requires it)
read_verilog -sv $SOC_DIR/core/crypto/crypto_bitmanip_lib.sv
# read_verilog -sv $SOC_DIR/core/crypto/aes_unit.sv       <- disabled
# read_verilog -sv $SOC_DIR/core/crypto/crypto_unit.sv    <- disabled

# PQC extensions (all disabled)
# read_verilog     $SOC_DIR/core/pqc/adder_16x16.v
# read_verilog     $SOC_DIR/core/pqc/sub_32x32.v
# read_verilog     $SOC_DIR/core/pqc/multiplier_16x16.v
# read_verilog -sv $SOC_DIR/core/pqc/montgomery.sv
# read_verilog -sv $SOC_DIR/core/pqc/pqc_top.sv
```

**ISA impact:** Removes `Zknd`, `Zkne`, `Zknh` (AES-256, SHA). Core keeps `Zbkb`,
`Zbkc`, `Zbkx`. Full ISA string becomes: `rv64imac_zicsr_zifencei_zbkb_zbkc_zbkx`

**To restore:** Re-enable `crypto=1 pqc=1` in DEFINES and uncomment the source reads.

---

### 2. Reduce Cache Associativity (4 ways → 2 ways)

**Why:** Each cache "way" is its own independent RAM bank (data array + tag array).
Halving ways halves BRAM usage for both instruction and data caches. This was the
critical fix — BRAMs were at ~200% before this change.

**Files:**
- `src/soc/core/l2_cache_core.sv`
- `src/soc/core/l2_cache_core_32.v`

```systemverilog
// Before
localparam L2_CACHE_NUM_WAYS = 4;

// After
localparam L2_CACHE_NUM_WAYS = 2;
```

**Impact:** Each cache instance is 8 KB per way × 2 ways = 16 KB (was 32 KB). Effective
cache capacity halved, but BRAM consumption halved too.

**To restore:** Change back to `L2_CACHE_NUM_WAYS = 4` in both files.

---

### 3. Reduce ROB Depth (64 → 32)

**Why:** The ROB was the single largest LUT consumer at 10,874 LUTs (15.7% of total).
The ROB contains a comparator tree, mux array, and per-entry storage that all scale
linearly with depth. Halving depth also shrank the pipeline registers (exe_mem_reg,
id_exe_reg, mem_wb_reg) because they carry ROB ID forwarding data — total saving was
~15K LUTs across ROB and pipeline registers combined.

**Primary file:** `src/soc/core/data_path.sv`

```systemverilog
// Before
parameter ROB_DEPTH = 64

// After
parameter ROB_DEPTH = 32
```

**ROB ID width knock-on fixes (all required):**

`$clog2(64) = 6 bits` changed to `$clog2(32) = 5 bits`. Every file with a hardcoded
`[5:0]` ROB ID port had to be updated to `[4:0]`.

| File | What changed |
|------|--------------|
| `src/soc/core/data_path.sv:159–161` | `output logic [5:0]` → `[4:0]` for `rs1_rob_id`, `rs2_rob_id`, `rob_id_wb` |
| `src/soc/core/control_unit.sv:58–60` | `input wire [5:0]` → `[4:0]` for same 3 signals |
| `src/soc/core/rv64imac_top.sv:215–217` | `wire [5:0]` → `[4:0]` for same 3 signals |
| `src/soc/core/lib.sv:344, 390, 427` | `logic [5:0] rob_id` → `[4:0]` in pipeline bus structs (ID/EXE/MEM stages) |
| `src/soc/core/lsu/store_unit.sv:263` | `logic [5:0] comp_q_head_rob_id` → `[4:0]` |
| `src/soc/core/forwarding_unit.sv` | Default `ROB_DEPTH = 64` → `32` (ports use `$clog2`, auto-adjust) |
| `src/soc/core/mul_unit.sv` | Default `ROB_DEPTH = 64` → `32` |
| `src/soc/core/div_unit.sv` | Default `ROB_DEPTH = 64` → `32` |
| `src/soc/core/data_path.sv` | `mul_unit #(64)` → `mul_unit #(64, ROB_DEPTH)` — was not forwarding ROB_DEPTH |
| `src/soc/core/lsu/lsu.sv` | Default `ROB_BITS = 6` → `5` |

**Impact on performance:** Smaller OOO window — the core can track up to 32
in-flight instructions instead of 64. Under very ILP-heavy workloads this may
reduce throughput, but for Linux boot and typical workloads it is not noticeable.

**To restore:** Set `ROB_DEPTH = 64` in `data_path.sv`. Change all `[4:0]` back to
`[5:0]` in the files above. Set `ROB_BITS = 6` in `lsu.sv`. Set module defaults back
to `ROB_DEPTH = 64` in `forwarding_unit.sv`, `mul_unit.sv`, `div_unit.sv`.

---

### 4. Reduce LSU Queue Depths (8 → 4)

**Why:** Load Queue + Store Queue together consumed ~7K LUTs. Halving depth halves
per-entry storage and reduces the forwarding mux trees inside the LSU controller.

**File:** `src/soc/core/lsu/lsu.sv`

```systemverilog
// Before
parameter LOAD_QUEUE_DEPTH  = 8,
parameter STORE_QUEUE_DEPTH = 8

// After
parameter LOAD_QUEUE_DEPTH  = 4,
parameter STORE_QUEUE_DEPTH = 4
```

**Impact:** Core supports up to 4 outstanding loads and 4 outstanding stores in-flight
simultaneously (was 8). Under high memory-bandwidth workloads, the LSU may stall
more often waiting for queue slots to free up.

**To restore:** Change both depths back to `8`.

---

### 5. Disable Zihpm Performance Counters

**Why:** `csr_file.sv` was the second-largest LUT consumer at 10,541 LUTs. 32 hardware
performance counters (each a 64-bit register with mux/decode/write logic) were a
significant fraction. Disabling removes the HPM counter array entirely.

**File:** `src/soc/core/rv64gc/config.vh`

```systemverilog
// Before
localparam logic ZIHPM_SUPPORTED = 1;
localparam COUNTERS = 12'd32;

// After
localparam logic ZIHPM_SUPPORTED = 0;
localparam COUNTERS = 12'd4;
```

**ISA impact:** Removes `hpmcounter3`–`hpmcounter31` CSRs. Basic cycle and instret
counters (`Zicntr`: `mcycle`, `minstret`, `mcycleh`, `minstreth`) are unaffected.
Linux boots and runs normally without Zihpm.

**To restore:** Set `ZIHPM_SUPPORTED = 1` and `COUNTERS = 12'd32`.

---

## Post-Synthesis Simulation Bug Fixes

These are correctness bugs exposed by the parameter reductions above. They were not
visible in synthesis (tools flag out-of-bounds as don't-care) but caused **X-propagation
deadlocks in VCS/Verilator simulation** because out-of-bounds array reads return `X`.

---

### Fix 1: Parameterize `load_hazard_o` in `load_unit.sv`

**Bug:** `load_hazard_o` was hardcoded to check 8 load queue entries (`ld_q[0]`–`ld_q[7]`).
After `LOAD_QUEUE_DEPTH` was reduced to 4, accesses to `ld_q[4]`–`ld_q[7]` were
out-of-bounds. The simulator returns `X` for `.rd` and `.valid` on these entries.

**Symptom:** Pipeline deadlocked at the very first instruction. `pc_reg_en`,
`if_id_reg_en`, and `id_exe_reg_en` all went to `X` as soon as a non-x0 register
appeared in `rs1_id` (the first real instruction entering the ID stage). The X
propagation path was:

```
ld_q[4..7].valid = X  →  load_hazard_o = X  →  load_hazard (data_path output) = X
  →  pipeline_controller.load_hazard_ = X  →  pc_reg_en / if_id_reg_en / id_exe_reg_en = X
```

**Why the X was masked until the first real instruction:** Before any real instruction
enters ID, `rs1_id = 0` so `rs1_exe_zero = 1` and `!rs1_exe_zero = 0`. The out-of-bounds
expression `X & 0 & X = 0`, hiding the X. The moment the first instruction with
`rs1_id ≠ 0` enters ID, `!rs1_exe_zero = 1` and the OR chain `0|0|0|0|X|X|X|X = X`.

**File:** `src/soc/core/lsu/load_unit.sv`

```systemverilog
// Before (hardcoded 8 entries — wrong when DEPTH=4)
assign load_hazard_o = ld_q[0].rd == ld_rs1_i && !rs1_exe_zero & ld_q[0].valid || ...
                       ld_q[7].rd == ld_rs1_i && !rs1_exe_zero & ld_q[7].valid || ...

// After (parameterized generate loop)
wire [DEPTH-1:0] ld_hazard_rs1, ld_hazard_rs2;
genvar j;
generate
    for (j = 0; j < DEPTH; j++) begin : GEN_LD_HAZARD
        assign ld_hazard_rs1[j] = (ld_q[j].rd == ld_rs1_i) & !rs1_exe_zero & ld_q[j].valid;
        assign ld_hazard_rs2[j] = (ld_q[j].rd == ld_rs2_i) & !rs2_exe_zero & ld_q[j].valid;
    end
endgenerate
assign load_hazard_o = |ld_hazard_rs1 | |ld_hazard_rs2 |
                       (ld_rd_i == ld_rs1_i && !rs1_exe_zero & do_enq) |
                       (ld_rd_i == ld_rs2_i && !rs2_exe_zero & do_enq);
```

**To restore (if DEPTH goes back to 8):** No action needed — the generate loop is
correct for any DEPTH.

---

### Fix 2: Parameterize `fwd_bsel_comp`/`fwd_bsel_comm` in `store_unit.sv`

**Bug:** The store-to-load byte-select forwarding logic was hardcoded to OR 8 entries
of `comp_q` and `comm_q`. After `STORE_QUEUE_DEPTH` was reduced to 4, accesses to
`comp_addr_match[4..7]` and `comp_q[4..7]`/`comm_q[4..7]` were out-of-bounds → `X`.

**Symptom:** `fwd_bsel_comp`, `fwd_bsel_comm`, `fwd_bsel_o`, and `fwd_hit_o` would all
evaluate to `X` whenever any store was in-flight, corrupting the load result for any
load that followed a store to the same address.

**File:** `src/soc/core/lsu/store_unit.sv`

```systemverilog
// Before (hardcoded 8 entries)
assign fwd_bsel_comp = {8{comp_addr_match[0]}} & comp_q[0].bsel | ...
                       {8{comp_addr_match[7]}} & comp_q[7].bsel ;
assign fwd_bsel_comm = {8{comm_addr_match[0]}} & comm_q[0].bsel | ...
                       {8{comm_addr_match[7]}} & comm_q[7].bsel ;

// After (parameterized generate + always_comb reduction)
logic [7:0] fwd_bsel_comp_bits [DEPTH];
logic [7:0] fwd_bsel_comm_bits [DEPTH];
genvar bk;
generate
    for (bk = 0; bk < DEPTH; bk++) begin : GEN_FWD_BSEL_BITS
        assign fwd_bsel_comp_bits[bk] = {8{comp_addr_match[bk]}} & comp_q[bk].bsel;
        assign fwd_bsel_comm_bits[bk] = {8{comm_addr_match[bk]}} & comm_q[bk].bsel;
    end
endgenerate
always_comb begin
    fwd_bsel_comp = '0;
    fwd_bsel_comm = '0;
    for (int bi = 0; bi < DEPTH; bi++) begin
        fwd_bsel_comp = fwd_bsel_comp | fwd_bsel_comp_bits[bi];
        fwd_bsel_comm = fwd_bsel_comm | fwd_bsel_comm_bits[bi];
    end
end
```

**To restore (if DEPTH goes back to 8):** No action needed — the generate loop is
correct for any DEPTH.

---

## What Was NOT Changed (and why)

### PMP Entries (kept at 64)

`PMP_ENTRIES` in `config.vh` could be reduced from 64 to 16, saving an estimated
1–2K LUTs. However, `csr_file.sv` has 6+ hardcoded loop bounds
(`for (i = 0; i < 64 ...)`) and hardcoded array sizes tied to 64 entries. A safe
reduction requires parameterizing all of those — too risky to do without regression
testing. Since the design fit without it, this was deferred.

---

## ISA String

```
# 100T build (no AES/PQC)
rv64imac_zicsr_zifencei_zbkb_zbkc_zbkx

# Full build (with crypto=1)
rv64imac_zicsr_zifencei_zbkb_zbkc_zbkx_zknd_zkne_zknh
# shorthand: rv64imac_zicsr_zifencei_zkn
```

ABI: `lp64` (no FPU).

---

## Synthesis Workflow

The synthesis script is `run_synthesis.tcl` at the repo root.

```bash
# Synthesis only (~45 min) — gets LUT count without waiting for place/route
vivado -mode batch -source run_synthesis.tcl > vivado_synth.log 2>&1 &

# Full implementation (opt + place + route, ~2–3 hrs)
# First, uncomment Step 6 in run_synthesis.tcl, then:
vivado -mode batch -source run_synthesis.tcl > vivado_impl.log 2>&1 &
```

Reports land in `src/vivado_synth_output_a7100t/`:

| Report | Contents |
|--------|----------|
| `utilization_synth.rpt` | Post-synthesis LUT/FF/BRAM/DSP counts |
| `utilization_hier.rpt` | Per-module breakdown (run `report_hierarchy.tcl`) |
| `timing_summary_synth.rpt` | Setup/hold timing |
| `drc_synth.rpt` | Design rule checks |

To generate the per-module LUT breakdown from the saved checkpoint (no re-synthesis):
```bash
vivado -mode batch -source report_hierarchy.tcl
```

---

## Full Restore Checklist (for a larger board)

| # | File | Change |
|---|------|--------|
| 1 | `run_synthesis.tcl` | Re-enable `crypto=1 pqc=1` in DEFINES; uncomment AES/PQC source reads |
| 2 | `src/soc/core/l2_cache_core.sv` | `L2_CACHE_NUM_WAYS = 2` → `4` |
| 3 | `src/soc/core/l2_cache_core_32.v` | `L2_CACHE_NUM_WAYS = 2` → `4` |
| 4 | `src/soc/core/data_path.sv` | `ROB_DEPTH = 32` → `64` |
| 5 | `src/soc/core/data_path.sv:159–161` | `[4:0]` → `[5:0]` for `rs1_rob_id`, `rs2_rob_id`, `rob_id_wb` |
| 6 | `src/soc/core/control_unit.sv:58–60` | `[4:0]` → `[5:0]` for same 3 signals |
| 7 | `src/soc/core/rv64imac_top.sv:215–217` | `[4:0]` → `[5:0]` for same 3 wires |
| 8 | `src/soc/core/lib.sv:344, 390, 427` | `logic [4:0] rob_id` → `[5:0]` |
| 9 | `src/soc/core/lsu/store_unit.sv:263` | `[4:0]` → `[5:0]` for `comp_q_head_rob_id` |
| 10 | `src/soc/core/forwarding_unit.sv` | Default `ROB_DEPTH = 32` → `64` |
| 11 | `src/soc/core/mul_unit.sv` | Default `ROB_DEPTH = 32` → `64` |
| 12 | `src/soc/core/div_unit.sv` | Default `ROB_DEPTH = 32` → `64` |
| 13 | `src/soc/core/lsu/lsu.sv` | `ROB_BITS = 5` → `6`; `LOAD_QUEUE_DEPTH = 4` → `8`; `STORE_QUEUE_DEPTH = 4` → `8` |
| 14 | `src/soc/core/rv64gc/config.vh` | `ZIHPM_SUPPORTED = 0` → `1`; `COUNTERS = 4` → `32` |
