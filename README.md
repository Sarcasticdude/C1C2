# Concordia-2 — branch `axku5-lsudq-amoq`

Concordia-2 (RV64IMAC, Sv39, in-order with a ROB) on the Alinx AXKU5 board, with a
**non-blocking load/store unit**:

- **On by default (LSUDQ):** a load queue and a separate store queue.
- **Optional:** store→load and store→AMO forwarding (`LSUDQ_FWD`), and queued AMO/LR/SC (`LSUDQ_AMOQ`).

Linux boots from the SD card to a root login on silicon with both the default and the optional build.

Earlier branch notes (CLINT swizzle, default AXI routing, the `REQ_DONE` fix) still apply; they are in
`git show 88e077f:README.md`.

## Bitstream

| | |
|---|---|
| **File** | `src/out_axku5/soc_top_synth_wrapper_y2.bit` (`scripts/build_axku5.sh`, from `wrap_axku5.tcl`) |
| **Board-tested build** | md5 `4f422eb12de271d77468de21cfa7e28c`, 10,024,726 bytes, built 2026-10-08 from the same define set |
| **Part / clock** | `xcku5p`, core 10.15625 MHz (`ui_clk × 13/256`) |
| **Timing** | `WNS=0.774  TNS=0.000  WHS=-0.245` |
| **Defines** | 121 resolved |

- The `.bit` is not in git (`src/out_*` is ignored). Rebuild with `scripts/build_axku5.sh`, which takes about 70 minutes.
- `WHS` includes 0.30 ns of injected hold uncertainty, so the true hold slack is +0.055 ns.
- The optional AMOQ build (`wrap_axku5_lsudq_amoq.tcl`) was board-tested as `d8f34d81`.

## What changed: the LSU

**Before:** `lsu_ql` blocked the MEM stage on every access until the D$ answered.

**Now:** `src/soc/core/lsu/lsudq.sv`, hooked into `data_path.sv` under `ifdef LSULQ`.

| Part | Behaviour |
|---|---|
| **Load queue** (4 entries) | A cacheable, fault-free load is queued with its physical address in its first MEM cycle, and MEM moves on. Works with satp=Bare and under Sv39, where the address comes from the MEM-stage pre-check. Loads issue in order. |
| **Store queue** (4 entries) | Holds address, byte strobe and data. A store issues only when it is the ROB head. The ROB retires it after the D$ ack. Loads may pass older stores unless the bytes overlap. |
| **Forwarding** (optional, `LSUDQ_FWD`) | Consider the youngest older queued store that overlaps a load. If it covers all the load's bytes, the load takes the store's data and completes in one cycle without the D$. A partial overlap waits for the store. AMO reads forward the same way. |
| **Queued AMOs** (optional, `LSUDQ_AMOQ`) | AMO/LR/SC go into the store queue and execute at the ROB head (read, compute, write). Younger loads forward the new value. |
| **Still blocking** | Uncached and MMIO accesses, and AMO/LR/SC (with `LSUDQ_AMOQ`: only AMOs whose physical address isn't known yet). These wait for both queues to empty. |

**Ordering:**
- **RAW:** a load that overlaps an older queued store waits until that store is written (dependency mask). With `LSUDQ_FWD`, only a partial overlap waits.
- **WAR:** stores issue only at the ROB head.
- **WAW:** stores issue in order.

**Known limit:** AMO `.aq`/`.rl` bits aren't visible to the LSU. That is safe with one hart and blocking MMIO.

**Known limit (default build):** an LR/SC pair with a jump between them livelocks, as on the queueless LSU (test `l11_amoq`, waived in the default regression). `LSUDQ_AMOQ` fixes it. Linux boots without hitting it.

### Defines

| Define | Adds | Needs | Default |
|---|---|---|---|
| `LSULQ` | load queue (`lsulq.sv`) and the `data_path.sv` hooks | — | on |
| `LSULQ_SV39` | queueing under Sv39 | `LSULQ` | on |
| `LSUDQ` | separate store queue (`lsudq.sv`) | `LSULQ` | on |
| `LSUDQ_FWD` | store→load and store→AMO-read forwarding | `LSUDQ` | off |
| `LSUDQ_AMOQ` | queued AMO/LR/SC | `LSUDQ_FWD` | off |

The default flags are set in two places:
- **Board:** `wrap_axku5.tcl`.
- **Sim:** `SHIPPED_DEFINES` in `scripts/regress.py`.

To build another variant, use `WRAP=wrap_axku5_<variant>.tcl scripts/build_axku5.sh`, which writes to `src/out_axku5_<variant>/`. The variants are:
- `queueless`
- `lsulq`
- `lsudq_fwd`
- `lsudq_amoq`

In sim, `--define` replaces the defaults, so list every flag:
- **AMOQ:** `scripts/regress.py --define LSU_QL_TRAPSAFE=1 --define LSULQ=1 --define LSULQ_SV39=1 --define LSUDQ=1 --define LSUDQ_FWD=1 --define LSUDQ_AMOQ=1`
- **Queueless:** `scripts/regress.py --baseline --define LSU_QL_TRAPSAFE=1`

## Results on silicon

Linux login time, 10.16 MHz SD boot with the no-RSA kernel:

| Build | Boot 1 (s) | Boot 2 (s) | vs queueless |
|---|---:|---:|---:|
| Queueless (`d3abb18f`) | 1338.3 | 1338.9 | — |
| LSULQ (`5427437a`) | 1323.5 | 1327.8 | −1.0% |
| **LSUDQ, default** (`4f422eb1`) | 1284.6 | 1293.4 | **−3.7%** |
| AMOQ, optional (`d8f34d81`) | 1285.5 | 1289.0 | −3.8% |

Boot 1 for queueless is an average of several boots. Boot 2 used the lmbench kernel (no ssh tools).

lmbench, LSUDQ vs queueless (AMOQ is the same within noise):

| Test | Change |
|---|---|
| Load streams (`rd`, `frd`), D$ hit | +28% to +32% |
| Load streams, D$ miss | +4% to +19% |
| Store streams (`fwr`), D$ miss | +6% to +11% |
| `memcpy`, 1 MB | +17% |
| Load latency (hit 10 cycles, miss 56) | unchanged |

Full tables are in [docs/LMBENCH_RESULTS.md](docs/LMBENCH_RESULTS.md).

## Verification

Full `scripts/regress.py` runs, 0 FAIL and 0 TIMEOUT in both:

| Suite | LSUDQ, default (2026-10-08) | AMOQ, optional (2026-10-08) |
|---|---|---|
| ACT | 310 PASS, 2 waived | 310 PASS, 2 waived |
| riscv-tests | 109 PASS, 5 N/A | 109 PASS, 5 N/A |
| riscv-dv vs Sail | 13/13 | 13/13 |
| dtest2 | 8 self-check PASS, 61 run to budget | same |
| trapsafe | 10/10 | 10/10 |
| `lsuq` | L1–L9 9/9; L10 PASS and L11 waived (2026-10-09) | L1–L11 11/11 |
| Dhrystone, boot ROM, SD boot | PASS | PASS |
| xv6 | boots to shell | boots to shell |

The `lsuq` suite (`tests/directed/lsulq`) covers:
- load and store queues;
- Sv39 in S and U mode;
- interrupt storms and exceptions;
- forwarding;
- queued AMO/LR/SC.

Details are in [docs/REGRESSION_SUITES.md](docs/REGRESSION_SUITES.md).

## Run

```bash
scripts/build_axku5.sh                  # default (LSUDQ) bitstream -> src/out_axku5/
python3 scripts/regress.py              # full regression (several hours; -j to taste)
python3 scripts/regress.py --suites lsuq,trapsafe   # LSU tests only, ~4 min
WAIT_LOGIN=1 scripts/boot_sd.sh         # SD boot on the AXKU5 (uses src/out_axku5)
```

Board setup, pins and the build: [docs/AXKU5_BUILD_GUIDE.md](docs/AXKU5_BUILD_GUIDE.md).
Writing the SD card and booting: [docs/SD_BOOT_HOWTO.md](docs/SD_BOOT_HOWTO.md).
