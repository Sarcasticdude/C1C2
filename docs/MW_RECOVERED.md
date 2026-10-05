# `mw` test: source recovered — 2026-09-25

`scratchpad/dtest2/mw.bin` was an orphan: **no `.S` anywhere in the tree and none in git
history** (`git log --all --name-only` finds nothing). It also looked like a failure —
with `--assert` it aborts on `a_exc_entry_unsafe` (rob.sv), and without `--assert` it never
terminates — so it polluted every directed-suite report while being undebuggable.

## The source is recovered and the reconstruction is exact

`scratchpad/dtest2/mw.S` was reconstructed by disassembling the 360-byte binary. It assembles
**byte-identical** to the original:

```
$ cmp -s mw.bin mw_recov.bin && echo IDENTICAL
IDENTICAL
```

Rebuild with:

```
riscv64-unknown-linux-gnu-gcc -march=rv64imac_zicsr -mabi=lp64 -nostdlib -nostartfiles \
    -T link.ld -o mw_recov.elf mw.S
riscv64-unknown-linux-gnu-objcopy -O binary mw_recov.elf mw_recov.bin
cmp mw.bin mw_recov.bin
```

## What the test does

200 iterations of: **M-mode → `mret` into S-mode → illegal instruction → trap back to M**.

- Sv39 enabled, `satp = 0x8000000000080100` (root table PA `0x80100000`, built by the test).
- Root table holds two 1 GiB megapage leaves, PTE `0x200000ef` (PPN `0x80000`, V R W X G A D):
  - index **2** → VA `0x0000_0000_8000_0000` → PA `0x8000_0000` (identity)
  - index **510** → VA `0xFFFF_FFFF_8000_0000` → PA `0x8000_0000` (high-half alias)
- PMP entry 0 OFF, entry 1 TOR over `[0x8000_0000, 0x8800_0000)` with X+W+R.
- Two `div` instructions are issued immediately before each `mret`, so long-latency ops are
  in flight across the privilege change — that is clearly the point of the test.

Register conventions: `x18` stage (3 = satp on, 4 = loop armed, 7 = done), `x19` S-mode
entries, `x20` first unexpected `mcause`, `x21` its `mtval`, `x22` unexpected-trap count,
`x23` reached S-mode.

## A real flaw in the test itself

The `mret` target is computed as:

```
auipc t0, 0x0
addi  t0, t0, 100        # = s_entry (0x80000108)
addiw t1, zero, 1
slli  t1, t1, 0x1f       # 0x80000000
sub   t0, t0, t1         # subtract it ...
lui   t1, 0x80000
add   a1, t0, t1         # ... and add it straight back
```

The subtract and add **cancel**, so `mepc` ends up at the low alias `0x80000108` and the
index-510 high-half mapping is **never exercised by the `mret`**. Given the test goes to the
trouble of installing that PTE, the original intent was almost certainly to `mret` to
`0xFFFFFFFF80000108` and exercise the high-half kernel alias — the way Linux runs.

This matters for interpreting the wedge: the fault observed without `--assert` is at
**`VA=0xffffffff8000011c`, `PA=0xffffff8000011c`** — a high-half address whose PA is just the
low 56 bits of the VA, i.e. translation passed the VA through instead of substituting the
megapage's PPN. So execution *does* reach the high half somehow, even though the `mret` was
aimed at the low alias. That is worth pursuing, but it is a separate investigation from the
IALIGN work and it reproduces identically on the unfixed and fixed builds (the SVA fires at
the same simulation time, 12844750000, on both).

## Recommended next step

Fix the cancelling `sub`/`add` so the `mret` genuinely targets `0xFFFFFFFF80000108`, then
re-run. That turns `mw` into the high-half-alias test it was evidently meant to be, and it
will say directly whether the megapage PA composition is wrong — which is a Linux-relevant
question, since Linux runs from exactly that high-half alias.

Until then `mw` should be **excluded from directed-suite pass/fail reporting**: it aborts on an
assertion whose soundness is unestablished, and that abort is not evidence about any change
under test.
