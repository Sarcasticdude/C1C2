# Changes — comp_q orphan fix + related bugs (branch imac_virt_exc)

Regression improvement: **62/70 → 66/70** (AMO 9→10/10, ebreak 3→6/10)

---

## src/soc/core/lsu/store_unit.sv

- Added `rob_head_i` input port (ROB head pointer for circular age comparison)
- Added `flush_no_trap` wire (`flush_i & ~trap_i`) to distinguish branch flush from trap flush
- Gated `do_enq` with `~flush_no_trap` to prevent orphan stores during flush cycle
- Added combinational `comp_flush_mask` and `comp_flush_count`: marks comp_q entries whose `rob_id` is younger than `flush_rob_id_i` using circular distance from `rob_head_i`
- Added selective flush block: on `flush_no_trap`, invalidates masked comp_q entries and adjusts `comp_tail_ptr`/`comp_count`
- Modified `flush_i` branch to only handle `last_enq_valid` (comp_q cleanup moved to post-case selective flush block)

## src/soc/core/rob/rob.sv

- Added `rob_head_o` output port exposing ROB head pointer
- Added explicit-width wires `mul_rob_dist` and `div_rob_dist` (`PTR_WIDTH` bits) for distance-from-head calculation — prevents Verilog width promotion bug where 7-bit `num_entries` widens the 6-bit subtraction, breaking modular wrap-around
- Gated `mul_complete` write with: `(mul_rob_dist < num_entries) && rob_entries[].valid && !rob_entries[].complete`
- Gated `div_complete` write with same pattern using `div_rob_dist`
- Extended `flush_rst` to include `sfencevmaM | fenceiM` (was only `pc_sel_mem | trap_mret_mem | trap_sret_mem`)
- Added `sfencevmaM | fenceiM` to `num_entries` count logic skip condition (line ~315) — fixes counter corruption when FENCE.I/SFENCE.VMA fires

## src/soc/core/rob/rst.sv

- Added `flush_rob_id` input port (ROB ID of flushing instruction)
- Added `rob_head` input port (ROB head for circular age comparison)
- Added `flush_dist` wire (pre-computed distance from head to flush point, explicit `PTR_W` width)
- Added flush logic in `always_ff`: on `flush_rst`, clears RST entries whose `rob_id` is younger than `flush_rob_id` (circular distance > flush_dist) — previously `flush_rst`/`flush_reg_id` were declared as inputs but **never used**

## src/soc/core/lsu/lsu.sv

- Added `rob_head_i` input port
- Wired `rob_head_i` through to `store_unit` instantiation

## src/soc/core/data_path.sv

- Added `rob_head` wire and connected to ROB's `rob_head_o`
- Wired `rob_head` to LSU's `rob_head_i`
- Wired `rob_id_mem` to LSU's `rob_flush_rob_id_i` (was unconnected)
- Wired `rob_id_mem` and `rob_head` to RST's new `flush_rob_id` and `rob_head` ports
- Added `flush_stale_mem` flag: set when `flush_rst && !mem_wb_reg_en`, cleared on `mem_wb_reg_en` or `trap/trap_ret`
- Gated LSU `mem_read_i` and `mem_write_i` with `~flush_stale_mem`

## src/tb_top.sv

- Increased cycle limit from 300,000 → 3,000,000
- Added SIM_DEBUG prints: COMP_FLUSH, ROB_CMT, ROB_EMPTY_COMPQ, ROB_GOING_EMPTY, FLUSH_STALE_BLOCKED, ST_ENQ (with ROB entry state)
- Added STALE_MUL_BLOCKED / STALE_DIV_BLOCKED detection prints
- Added ROB_STUCK diagnostic prints (shows head entries when rob_stall_id && !rob_full)
- Added per-cycle debug window (configurable cycle range) for detailed pipeline state
- Added stall diagnosis prints with LSU detail breakdown

## riscv-dv/Makefile

- Fixed `compare` and `only_compare` targets: changed `core_trace_$$i.csv` → `core_trace_n$$i.csv` (use ecall-truncated trace instead of raw trace)
- Added `SIM_DEBUG` flag support for build_sim target

## Other files (non-RTL)

- `src/core_log.hex` — updated (large, auto-generated)
- `src/tb/inst_formatted.hex` — updated test hex
- `src/tb/data_formatted.hex` — updated test hex
- `src/.fsm.sch.verilog.xml` — schematic metadata update
