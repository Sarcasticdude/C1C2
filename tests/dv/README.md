# riscv-dv programs (compared against Sail)

13 generated programs `c2_*`: `.S` source, `.o` linked ELF (Sail input), `.bin` (DUT input).
`sail.json` is the Sail platform config (from riscv-arch-test `concordia2-rv64ima`).
Pass: the DUT trace matches Sail instruction by instruction (`scripts/cosim.py`).
