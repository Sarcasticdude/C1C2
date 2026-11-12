#!/usr/bin/env python3
"""nv_patch_stage1_baud.py — make stage 1's console baud a build parameter (UART_BAUD).

Run from the Concordia-2 repo root:  python3 scripts/nv_patch_stage1_baud.py
Then:  make -C stage1 ... CORE_HZ=50000000 UART_BAUD=115200

Default stays 57600, so every existing build (no UART_BAUD given) produces the same divisor.
Formula unchanged in shape: divisor = (CORE_HZ + 8*baud) / (16*baud), the same rounding as
OpenSBI's uart8250 driver uses with the FDT clock-frequency and current-speed.
Refuses to write anything if an anchor is missing or the file is already patched.
"""
import pathlib, sys

C = pathlib.Path("stage1/stage1.c")
M = pathlib.Path("stage1/Makefile")
for p in (C, M):
    if not p.exists():
        sys.exit(f"*** {p} not found (run from the repo root)")
c, m = C.read_text(), M.read_text()
if "UART_BAUD" in c or "UART_BAUD" in m:
    sys.exit("*** already patched -- nothing written")

old_c = "#define UART_DIV    ((CORE_HZ + 460800u) / 921600u)"
new_c = ("#ifndef UART_BAUD\n"
         "#define UART_BAUD   57600u              // console baud; must match the DTB current-speed\n"
         "#endif\n"
         "#define UART_DIV    ((CORE_HZ + 8u * UART_BAUD) / (16u * UART_BAUD))")
old_m = "CFLAGS += -DCORE_HZ=$(CORE_HZ)u\n"
new_m = old_m + ("endif\n"
                 "# UART_BAUD=<baud>: console baud (default 57600). Must match the DTB/OpenSBI current-speed.\n"
                 "ifneq ($(UART_BAUD),)\n"
                 "CFLAGS += -DUART_BAUD=$(UART_BAUD)u\n")

if c.count(old_c) != 1:
    sys.exit(f"*** stage1.c: anchor found {c.count(old_c)}x, expected 1 -- nothing written")
if m.count(old_m) != 1:
    sys.exit(f"*** Makefile: anchor found {m.count(old_m)}x, expected 1 -- nothing written")

C.write_text(c.replace(old_c, new_c))
M.write_text(m.replace(old_m, new_m))
print("patched stage1/stage1.c and stage1/Makefile (UART_BAUD, default 57600)")
