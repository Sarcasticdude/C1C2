# Verilator + Pyflow Regression Guide

This guide explains how to set up and run the full RISC-V DV regression flow using **Verilator** (open-source simulator) and **pyflow** (Python-based test generator) — no commercial VCS license required.

## Tested Versions

| Tool | Version | Notes |
|------|---------|-------|
| **Verilator** | 5.043 (devel) | `v5.042` stable also works |
| **Python** | 3.12.x | **Must be 3.12 or earlier** — `pyvsc` breaks on 3.13+ |
| **GCC (host)** | 13.3.0 | For Verilator C++ compilation |
| **riscv64-unknown-elf-gcc** | 15.1.0 | RISC-V cross-compiler |
| **riscv64-unknown-elf-objcopy** | (bundled with gcc) | For hex extraction |
| **Spike** | 1.1.1-dev | RISC-V ISA simulator (reference model) |
| **GNU Make** | 4.3+ | Build orchestration |
| **OS** | Ubuntu 24.04 LTS | Tested on WSL2; native Linux should work |

### Python Package Versions (inside venv)

| Package | Version |
|---------|---------|
| pyvsc | 0.9.4 |
| PyYAML | 6.0.3 |
| bitstring | 4.4.0 |
| pandas | 3.0.1 |
| tabulate | 0.10.0 |

---

## Prerequisites

### 1. Verilator

Install from source (recommended for latest version):
```bash
git clone https://github.com/verilator/verilator.git
cd verilator
git checkout stable      # or a specific tag like v5.042
autoconf
./configure
make -j$(nproc)
sudo make install
```

Or via package manager (may be older):
```bash
sudo apt install verilator
```

Verify: `verilator --version`

### 2. RISC-V GNU Toolchain

You need the bare-metal (newlib) toolchain. Build from source:
```bash
git clone https://github.com/riscv-collab/riscv-gnu-toolchain.git
cd riscv-gnu-toolchain
./configure --prefix=/opt/riscv --with-arch=rv64imac --with-abi=lp64
make -j$(nproc)
```

Add to PATH:
```bash
export PATH="/opt/riscv/bin:$PATH"
```

Verify: `riscv64-unknown-elf-gcc --version`

### 3. Spike (RISC-V ISA Simulator)

```bash
git clone https://github.com/riscv-software-src/riscv-isa-sim.git
cd riscv-isa-sim
mkdir build && cd build
../configure --prefix=/opt/riscv
make -j$(nproc)
sudo make install
```

Verify: `spike --help` (should print usage)

### 4. Python 3.12 Virtual Environment

**Important:** Python must be 3.12.x or earlier. The `pyvsc` constraint solver library does not work with Python 3.13+.

If your system Python is 3.13+, install Python 3.12 alongside it:
```bash
sudo apt install python3.12 python3.12-venv
```

Create the virtual environment inside `riscv-dv/`:
```bash
cd riscv-dv
python3.12 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
deactivate
```

The Makefile automatically activates this venv when `VERILATOR=1`.

### 5. System Packages

```bash
sudo apt install build-essential git autoconf flex bison libfl-dev
```

---

## Directory Structure

```
Concordia-2/
├── riscv-dv/
│   ├── Makefile              # Main regression Makefile (supports VERILATOR=1)
│   ├── .venv/                # Python virtual environment (you create this)
│   ├── requirements.txt      # Python dependencies
│   ├── run.py                # riscv-dv entry point
│   ├── pygen/                # Pyflow generator
│   │   └── pygen_src/
│   │       └── target/
│   │           └── rv64imac/
│   │               └── riscv_core_setting.py   # Target config for pyflow
│   ├── scripts/              # Trace conversion & comparison scripts
│   └── out_YYYY-MM-DD/       # Generated test outputs (created by make)
├── src/
│   ├── verilator.mk          # Verilator build rules
│   ├── verilator.f           # Verilator file list
│   ├── obj_dir/              # Verilator build output
│   │   └── Vtb_top           # Verilator simulation binary
│   ├── soc/                  # RTL source files
│   └── tb/                   # Testbench files
│       ├── inst_formatted.hex
│       └── data_formatted.hex
└── verilator_readme.md       # This file
```

---

## Running the Regression

### Full Regression (generate + compile + spike + simulate + compare)

```bash
cd riscv-dv
make all VERILATOR=1
```

This runs the complete flow:
1. **dv_gen** — Generate random assembly tests via pyflow
2. **compile_tests** — Cross-compile `.S` → ELF (`.o`) with riscv64-unknown-elf-gcc
3. **spike_gen** — Run each ELF on Spike to produce reference traces
4. **build_sim** — Build the Verilator simulation binary
5. **sim** — Run each test on the Verilator model
6. **trace** — Convert core and Spike logs to CSV
7. **format_csvs** — Normalize CSV formats for comparison
8. **compare** — Diff core vs. Spike traces
9. **summarize** — Generate pass/fail regression summary

### Configuration

Edit variables at the top of `riscv-dv/Makefile` or pass them on the command line:

```bash
# Run specific tests with more iterations
make all VERILATOR=1 TEST_LIST="riscv_arithmetic_basic_test riscv_jump_stress_test" ITER=10

# Run a single custom assembly test
make all VERILATOR=1 CUSTOM=1 ASM_TEST=/path/to/my_test.S

# Compile ASM to hex only (no simulation)
make asm_to_hex ASM_TEST=/path/to/test.S

# Compile + run on Verilator (no Spike comparison)
make run_hex VERILATOR=1 ASM_TEST=/path/to/test.S

# Re-compare existing traces without re-running
make only_compare VERILATOR=1
```

### Available Test Types

These are standard riscv-dv test names:

- `riscv_arithmetic_basic_test` — Basic ALU operations
- `riscv_rand_jump_test` — Random jump sequences
- `riscv_jump_stress_test` — Jump stress patterns
- `riscv_mmu_stress_test` — Memory access patterns
- `riscv_loop_test` — Loop-heavy sequences
- `riscv_ebreak_test` — Exception (ebreak) handling
- `riscv_illegal_instr_test` — Illegal instruction exceptions

### Output

Results are written to `riscv-dv/out_YYYY-MM-DD/`. The regression summary is at:

```
riscv-dv/out_YYYY-MM-DD/regression_summary.csv
```

Each test directory contains:
```
out_YYYY-MM-DD/
└── riscv_arithmetic_basic_test/
    ├── asm_test/          # Generated .S files and compiled .o ELFs
    ├── spike_sim/         # Spike reference logs
    ├── core_trace_0.log   # Core simulation trace
    ├── core_trace_0.csv   # Core trace (CSV)
    ├── spike_trace_0.csv  # Spike trace (CSV)
    └── diff_0.log         # Comparison result
```

---

## Troubleshooting

### `ModuleNotFoundError: No module named 'vsc'`
The virtual environment is not set up or not being found. Ensure `.venv/` exists inside `riscv-dv/` and was created with Python 3.12:
```bash
cd riscv-dv
python3.12 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

### `ModuleNotFoundError: No module named 'imp'`
You're using Python 3.13+. The `imp` module was removed. Use Python 3.12.x for the venv.

### Spike exits with code 124 or hangs
Do **not** use the `timeout` command with Spike. Spike terminates on its own via the HTIF `tohost` mechanism — the generated tests write to the `tohost` symbol which signals Spike to exit. If Spike hangs, the test likely doesn't have a proper `tohost` exit sequence.

### Verilator build fails with C++ errors
Ensure your host GCC supports C++17 (`g++ --version` should be 10+). The Verilator build uses `-std=c++17`.

### Verilator simulation hangs / doesn't terminate
The testbench (`tb_top.sv`) terminates via `$finish` when it detects `ecall` or a timeout. If it hangs, check that the hex files were correctly generated and copied to `src/tb/`.

### CPU utilization is low during test generation
Pyflow's constraint solver (PyVSC) is single-threaded per Python process. When running a single test type, only one core is used. To utilize more cores, run multiple test types simultaneously:
```bash
make all VERILATOR=1 TEST_LIST="riscv_arithmetic_basic_test riscv_jump_stress_test riscv_loop_test"
```
Each test type runs as a separate parallel process.

### `riscv64-unknown-elf-gcc: unrecognized opcode` for compressed instructions
Ensure `GCC_TARGET` in the Makefile includes the `c` extension: `rv64imac_zicsr_zifencei`.
