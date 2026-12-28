# TRNG for the CSP-lite secure core

Ring-oscillator entropy source, SP 800-90B-style health tests and a SHA-256
conditioner, presented to the secure C1 core through the RISC-V Zkr `seed` CSR
(0x015). The application core does not get this block.

Origin: imported unmodified from `RO_Health_Tests_and_Conditioner_Only.zip`
(commit "import ... as received"), then changed for CSP-lite. `git diff` against
that commit shows every change. The Markov test is adapted from OpenTitan
(Apache-2.0); see `doc/third_party/`.

**Status: prototype, not an entropy claim.** All cutoffs assume 0.5 bit of
min-entropy per raw sample until an SP 800-90B assessment of this source on the
target board exists.

## Data path

```
16 ROs (7..47 stages, all different)
  -> 2-flop synchronizer per ring -> XOR                  trng_sampler
  -> RCT + APT + Markov, startup + continuous             trng_health_tests
  -> one fully-passed 1024-bit window per job             trng_qualified_window_source
  -> SHA-256(window || "CSP-ZKR1" || counter)             sha256_qualified_window_conditioner
  -> 16 x 16-bit words -> 32-word FIFO -> seed CSR        trng_zkr_seed_source
```

Top for integration: `rtl/trng_zkr_seed_source.sv`.

## What changed relative to the received package

| Change | Why |
|---|---|
| Ring stage counts 7,9,...,25,29,31,37,41,43,47 instead of 16 x 7 | Identical rings sit at nearly the same frequency and lock more easily, to each other or to an injected supply tone. |
| One 2-flop synchronizer per ring, then XOR | Confines metastability to one flop per ring, removes the glitching 16-input LUT tree from the asynchronous path, and lets single rings be captured (independence measurement). Adds no entropy. |
| `capture_ring_sel_i` on the DEV capture path | 0 = XOR stream, k = ring k-1 alone. |
| Default RCT/APT cutoffs 41/793 -> 81/823 (alpha 2^-20 -> 2^-40, H=0.5) | Faults are sticky until reset and the sampler runs every clock. With 41 and the bias measured on the Artix-7 capture (P(0)=0.543), a healthy source trips RCT about every 30 min at 50 MHz. At 81, about 10^10 h. |
| New `trng_zkr_seed_source` | Zkr `seed` back end (below). |
| Testbenches: force/release instead of writing DUT flops; RCT count 50 -> 90 in the integration test; vector paths | VCS rejects testbench writes to `always_ff` variables; the integration test assumed the old cutoff. |

## `seed` behaviour

| OPST | Meaning |
|---|---|
| BIST `00` | Startup health test or conditioner KAT running, DEV capture active, or the latched alarm after a return to BIST (re-enable, zeroize). The alarm clears on the first poll after the condition ends. |
| WAIT `01` | Healthy, no word buffered. |
| ES16 `10` | `seed[15:0]` = 16 fresh bits. |
| DEAD `11` | Health-test, conditioner, KAT or protocol fault, or kill. Sticky until reset; FIFO wiped. |

- Every word comes from one window that passed RCT, APT and Markov in full. No
  bit is ever shared between two words.
- Only a poll that sees ES16 consumes a word, and that FIFO slot is zeroed.
  Polls that see WAIT/BIST/DEAD change nothing, so a tight loop cannot starve.
- Disable, zeroize, kill, any fault, or DEV capture wipes the FIFO.

### Contract for the CSR integration (`poll_i`)

- Drive `poll_i` from the stage that reads `csr_rdata`, for one cycle, on the
  cycle a `seed` write-type access (`csrrw/csrrwi`, or `csrrs/csrrc` with
  rs1!=x0) leaves that stage (pipeline enable high, not being cleared). Sample
  `seed_o` in that same cycle as rd.
- If that instruction is flushed later, the word is simply lost. Losing a word
  is harmless; delivering one twice is not.
- **Do not** pulse `poll_i` from the delayed CSR-write stage (`csr_valid_d` in
  C1's `csr_file`). A second `seed` read right behind the first would then read
  the head before the first one's pop lands, and get the same word. The old
  RivRtos integration polls there and has exactly this back-to-back hazard.
- Read-only accesses (`csrrs/csrrc` with rs1=x0, `csrr`) must raise an illegal
  instruction before reaching the TRNG. This is a Zkr requirement; RivRtos
  does it at `data_path.sv:497` on `gcm-trng-demo`.
- Instantiate only in the secure core (`HAS_ZKR`-style parameter). On the app
  core, any `seed` access should trap.

## Conditioning: hardware SHA-256 by default

`Conditioned=1` (default) puts the dedicated SHA-256 in front of `seed`.

- Zkr allows unconditioned ES16 output only if its min-entropy rate is at least
  0.75 per bit. That rate has not been measured on the KU5P, so raw output
  cannot be claimed compliant.
- SHA-256 is a vetted conditioner (SP 800-90B 3.1.5.1.1). With n_in = 1152 bits
  (1024 raw + 64 tag + 64 counter) and n_out = 256, the 3.1.5.1.2
  Output_Entropy formula gives h_out = 256.00 at 0.5 bit/sample and still
  ~256 down to about 0.3 bit/sample (255 at 0.25). That holds only if the SHA-256
  implementation is correct (it has KATs here, not CAVP) and the raw source
  really meets the assumed rate.
- The conditioner is private to the entropy path, which matches the CSP Key
  Manager requirement (KMS-CND-010). The Zknh instructions stay available to
  software for HMAC/KDF/DRBG use.
- `Conditioned=0` exposes raw qualified bits for characterization only.

Speed does not decide this: software SHA-256 with Zknh would also be fast enough
for seeding.

## Firmware rules for the secure core (not yet written)

- Fail closed: if `seed` returns DEAD, or ES16 never arrives within a bound,
  return an error. No fallback to `mcycle` or any other timing source.
- Seed AES-256 CTR_DRBG (Zkne) with at least 512 bits from `seed` (32 ES16
  words), per the Zkr recommendation for 256-bit security. Reseed through the
  same path; prediction-resistant requests must fail if `seed` is not ES16.
- Wipe DRBG state on DEAD.

## Still open

- **Placement for the AXKU5.** `constraints/trng_secure_ro_floorplan.xdc` has
  xc7a100t coordinates for 7-stage rings. KU5P Pblocks spread across clock
  regions are still to be written.
- **Measurement.**
  - Capture at least 1,000,000 consecutive raw samples per configuration (XOR
    stream and each ring) into BRAM, then drain slowly. The current 32-bit
    capture FIFO drops samples at full rate.
  - Run NIST `ea_non_iid` and the restart test.
  - Measure with the app core running a heavy switching load.
  - Then replace the placeholder cutoffs.
- **Health-test lanes.** All 16 rings feed one XOR stream, so one dead ring is
  invisible to the health tests. Per-lane testing (e.g. 4 x 4 rings) is the
  next structural step.
- **Intermittent-failure policy.** Every failure is currently terminal. An
  OpenTitan-style "N consecutive failed windows" policy is optional.

## Running

```
dv/run_vcs.sh                         # all testbenches (VCS)
dv/run_vcs.sh tb_trng_zkr_seed_source # one
vivado -mode batch -source fpga/ooc_ku5p.tcl -tclargs xcku5p-ffvb676-2-e <outdir>
```

`-debug_access+f` is required in VCS: without it, a testbench force on one
instance's internal signal can apply to every instance of that module.
