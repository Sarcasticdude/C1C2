Sail RISC-V reference simulator used by the regression's dv suite (scripts/regress.py, suite "dv":
each riscv-dv program runs here and on the RTL, and scripts/cosim.py compares the traces).

  sail_riscv_sim   version 0.13.1 (sail_riscv_sim --version), x86-64 Linux ELF
                   md5 bdd7bb8e6868de1a357df66dc5e20122, copied from /opt/riscv/bin on the build machine
                   needs only glibc (libc, libm, libpthread)
  config           the regression passes tests/dv/sail.json (--config); the stock configs are not needed
  licenses         LICENSE_1_0.txt (sail-riscv) and the bundled libraries' licenses in this directory

scripts/regress.py looks for Sail in this order: $SAIL, this copy, sail_riscv_sim on PATH,
/opt/riscv/bin/sail_riscv_sim.
