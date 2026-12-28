#!/usr/bin/env python3
"""Concordia-2 regression runner (CVA6-style suites; see docs/REGRESSION_SUITES.md).

    scripts/regress.py                          # EVERYTHING: build the simulator, run all suites
    scripts/regress.py --ext M                  # one ISA extension (ACT + riscv-tests); --ext list
    scripts/regress.py --test t2_exc            # one test by name (glob ok: --test 'mret*,t4_*')
    scripts/regress.py --bin my_test.elf        # an ad-hoc directed test (--check picks the rule)
    scripts/regress.py --suites act,rvtests -j 16 --sim src/obj_dir_x/Vtb_mig_top
    scripts/regress.py --max 3                  # quick smoke: 3 tests per suite
    scripts/regress.py --list [--ext ...]       # show the selected tests, run nothing

Suites:  act  rvtests  dv  dtest2  trapsafe  perif  jtag  dhrystone  bootrom  sdboot  opensbi  xv6
         (sdboot/xv6 take hours; bootrom/sdboot use a second, BOOT_FROM_ROM simulator)
Status:  PASS FAIL TIMEOUT ERROR | XFAIL (waived, explained failure) | NOCHECK (ran, test has
         no self-check) | SKIP (inputs missing). Exit code 1 if any FAIL / TIMEOUT / ERROR.

Needs: verilator (5.x), a RISC-V GCC toolchain ($CROSS, default riscv64-unknown-linux-gnu-),
python3; the dv suite also needs Sail (sail_riscv_sim on PATH or $SAIL / --sail).
Test data is all under tests/ (see docs/REGRESSION_SUITES.md).

Output (default regress_runs/<timestamp>/): run.log (everything printed), results.csv,
summary.md, build/*.log, <suite>/<test>.log (+ .trace/.sail/.cmp for dv).

Pass rules are the ones used for the recorded results:
  act       UART "TEST PASSED" (+act_finish); "TEST FAILED" = FAIL; neither = TIMEOUT
  rvtests   final reg dump gp (x3) == 1
  dv        DUT COSIM_TRACE vs Sail through scripts/cosim.py: "MATCH" and 0 dropped
  dtest2    the 8 self-checking tests: x20 == 0; the rest only run (NOCHECK)
  --bin     --check x20 (default: ecall + x20 == 0) | magic (a0 == 0x600D600D, x20 == 0)
            | gp (x3 == 1) | act (TEST PASSED) | none (NOCHECK)
  trapsafe  ecall reached, a0 == 0x600D600D, x20 (mismatches) == 0
  perif     tests/directed/perif (+PERIF_TEST simulator): ecall, gp == 1, no assertion hits
  jtag      JTAG_TEST + APB_DM_SWEEP: no [FAIL] beyond the 5 known pre-existing ones
  dhrystone every value Dhrystone prints matches its "should be" line (20 checks; the two
            "(implementation-dependent)" pointers must equal each other)
  bootrom   gate-1 ROM (src/soc/core/rom_gate1.S) from the 0xFFFFF000 reset PC: first commit in
            the ROM, ecall, markers x18..x22 == 0x111 0x222 0x20000104 0x8000 0x333
  sdboot    UART "stage1: jumping to OpenSBI" and x29 == 0x6c5 (SD model + boot ROM)
  opensbi   UART "OpenSBI v" banner, then "Platform Name" (after PLIC + CLINT init)
  xv6       UART "init: starting sh"; "panic" / "Assertion failed" = FAIL
"""
import argparse
import concurrent.futures as cf
import csv
import fnmatch
import os
import re
import shutil
import signal
import subprocess
import sys
import threading
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "src"
TESTS = ROOT / "tests"                                  # all test data is in the repo
# Toolchain prefix: $CROSS, else this host's install, else riscv64-unknown-linux-gnu-* on PATH.
# Exported so the stage1 / tests Makefiles (CROSS ?= ...) use the same one.
_OPT = "/opt/riscv/bin/riscv64-unknown-linux-gnu-"
CROSS = os.environ.get("CROSS") or (_OPT if os.path.exists(_OPT + "gcc") else "riscv64-unknown-linux-gnu-")
os.environ["CROSS"] = CROSS
DEFAULTS = {
    "act_elfs": str(TESTS / "act/elfs"),
    "rvtests": str(TESTS / "riscv-tests/isa"),
    "dv_dir": str(TESTS / "dv"),
    "dtest2": str(TESTS / "directed/dtest2"),
    "xv6": str(TESTS / "xv6/xv6_uartpoll.bin"),
    "sail": os.environ.get("SAIL")
            or (str(ROOT / "tools/sail/sail_riscv_sim") if os.access(ROOT / "tools/sail/sail_riscv_sim", os.X_OK) else None)
            or shutil.which("sail_riscv_sim") or "/opt/riscv/bin/sail_riscv_sim",
    "sail_cfg": str(TESTS / "dv/sail.json"),
}
ALL_SUITES = ["act", "rvtests", "dv", "dtest2", "trapsafe", "lsuq", "dma", "sdcard", "perif", "sbfault", "jtag",
              "dhrystone", "bootrom", "sdboot", "opensbi", "xv6"]
ROM_SUITES = {"bootrom", "sdboot"}                      # need the BOOT_FROM_ROM simulator
PERIF_SUITES = {"perif", "sbfault"}                                # need the +PERIF_TEST simulator
JTAG_SUITES = {"jtag"}                                  # need the +JTAG_TEST simulator
# --ext: ISA extension -> regex over test names (ACT "<group>_<ExtDir>_<test>",
# riscv-tests "rv64<grp>-p-<test>", riscv-dv "c2_*"). Any other value X matches ACT "_X_".
EXT = {
    "I":        r"^rv64i_I_|^rv64ui-",
    "M":        r"^rv64i_(M|Zmmul)_|^rv64um-",
    "Zmmul":    r"^rv64i_Zmmul_",
    "A":        r"^rv64i_Za(amo|lrsc)_|^priv_\w*Za(amo|lrsc)_|^rv64ua-|^c2_amo",
    "Zaamo":    r"^rv64i_Zaamo_|^priv_\w*Zaamo_",
    "Zalrsc":   r"^rv64i_Zalrsc_|^priv_\w*Zalrsc_",
    "C":        r"^rv64i_Zca_|^priv_(ExceptionsZc|PMPZca)_|^rv64uc-",
    "Zca":      r"^rv64i_Zca_|^priv_(ExceptionsZc|PMPZca)_|^rv64uc-",
    "Zicsr":    r"^rv64i_Zicsr_",
    "Zicntr":   r"^rv64i_Zicntr_|^priv_Zicntr",
    "Zifencei": r"^rv64i_Zifencei_",
    "Sm":       r"^priv_(Sm|ExceptionsSm|InterruptsSm|ZicntrSm)_|^rv64mi-",
    "S":        r"^priv_(S|ExceptionsS|InterruptsS|InterruptsSSm|Sscounterenw|Sstvala|Sstvecd|ZicntrS)_|^rv64si-|^c2_\w*_s_",
    "U":        r"^priv_(U|ExceptionsU|InterruptsU|ZicntrU)_|^c2_\w*_u_",
    "Sv":       r"^priv_(Sv|ExceptionsSv\w*|Svbare|Svnapot|SvPMP)_|^c2_mmu",
    "PMP":      r"^priv_(PMP\w*|SvPMP)_",
    "Exceptions": r"^priv_Exceptions",
    "Interrupts": r"^priv_Interrupts",
}
# Known, explained failures: reported as XFAIL and do not fail the run.
WAIVERS = {
    "act": {
        "priv_InterruptsS_InterruptsS-00": "Sail platform has no msip/PLIC model",
        "priv_InterruptsSSm_InterruptsSSm-00": "Sail platform has no msip/PLIC model",
    },
    "rvtests": {
        "rv64ua-p-amocas_w": "no Zacas", "rv64ua-p-amocas_d": "no Zacas",
        "rv64ua-p-amocas_q": "no Zacas", "rv64ui-p-ma_data": "misaligned access traps by design",
        "rv64mi-p-breakpoint": "no Sdtrig triggers",
    },
    "perif": {
        "sb_gpio_irq_spec": "in-house gpio_top raises interrupts only for OE=1 pins; spec: input pins (F7)",
    },
}
DTEST2_SELFCHECK = {"branch_misalign", "mepc_rvc", "int_epc_rvc", "cillegal_epc",
                    "mret_misalign4", "mmio_store_hold", "sret_to_user", "sret_user_fault",
                    "irq_dest"}
# The shipped 150 MHz core needs no defines: every design flag (LSUDQ+CQ, AXI bursts, branch predictor,
# DMA, native SD, the 150 MHz timing cuts and the fixes) is built into the RTL (branch
# sdcard-150mhz-flagless, docs/FLAG_EMBED_2026-10-19.md). Only simulation switches remain:
# C2_SAIL_COUNTER_COMPAT (perf/fetch-pipeline PMU, merged 2026-10-13): mcycle/minstret count like
# Sail so ACT and riscv-dv traces still match. Sim only; the bitstream has the real PMU. Pass
# --define without it to simulate the silicon counters.
SHIPPED_DEFINES = ["C2_SAIL_COUNTER_COMPAT"]
BAD_STATUS = {"FAIL", "TIMEOUT", "ERROR"}

_print_lock = threading.Lock()
# dv runs write a DUT trace plus a Sail trace of up to ~1 GB each before comparing: cap how
# many run at once so a parallel regression cannot fill /tmp.
_dv_slots = threading.Semaphore(4)
_runlog = None


def log(msg):
    line = time.strftime("%H:%M:%S ") + msg
    with _print_lock:
        print(line, flush=True)
        if _runlog:
            _runlog.write(line + "\n")
            _runlog.flush()


def run_cmd(cmd, cwd, logf, timeout, env=None):
    """Run cmd with its own process group; kill the whole group on wall timeout.
    Returns (returncode or None on timeout, seconds)."""
    t0 = time.time()
    with open(logf, "ab") as out:
        p = subprocess.Popen(cmd, cwd=cwd, stdout=out, stderr=subprocess.STDOUT,
                             start_new_session=True, env=env)
        try:
            rc = p.wait(timeout=timeout)
        except subprocess.TimeoutExpired:
            os.killpg(p.pid, signal.SIGKILL)
            p.wait()
            rc = None
    return rc, time.time() - t0


def run_watch(cmd, cwd, logf, timeout, stop, poll=10):
    """Run cmd (own process group), re-reading logf every `poll` s. stop(log bytes) returns a
    verdict to end the run early, or None. Returns (verdict or None, returncode or None)."""
    t0, v = time.time(), None
    with open(logf, "ab") as out:
        p = subprocess.Popen(cmd, cwd=cwd, stdout=out, stderr=subprocess.STDOUT,
                             start_new_session=True)
    while True:
        exited = p.poll() is not None              # read AFTER exit too: last lines count
        v = stop(Path(logf).read_bytes())
        if v or exited or time.time() - t0 > timeout:
            break
        time.sleep(poll)
    if p.poll() is None:
        os.killpg(p.pid, signal.SIGKILL)
        p.wait()
        return v, None
    return v, p.returncode


def grep_last(path, pattern):
    rx, last = re.compile(pattern), None
    with open(path, "rb") as f:
        for raw in f:
            m = rx.search(raw.decode("latin-1"))
            if m:
                last = m
    return last


def has(path, text):
    with open(path, "rb") as f:
        return text.encode() in f.read()


def reg(path, n):
    m = grep_last(path, r"reg_file\[0?%d\] = (0x[0-9a-fA-F]+)" % n)
    return int(m.group(1), 16) if m else None


def objcopy(elf, binf):
    subprocess.run([CROSS + "objcopy", "-O", "binary", str(elf), str(binf)], check=True)


class Test:
    def __init__(self, suite, name, fn):
        self.suite, self.name, self.fn = suite, name, fn


# ------------------------------------------------------------------------- suites
def suite_act(cfg, out, sims):
    d = Path(cfg["act_elfs"])
    if not d.is_dir():
        return None, "ACT ELFs not found: %s" % d
    tests = []
    for elf in sorted(d.rglob("*.elf")):
        name = str(elf.relative_to(d)).replace("/", "_")[:-4]

        def fn(work, logf, elf=elf):
            binf = work / "t.bin"
            objcopy(elf, binf)
            rc, _ = run_cmd([sims["main"], "+act_bin=%s" % binf, "+act_finish",
                             "+sim_timeout=200000000"], work, logf, 900)
            if has(logf, "TEST PASSED"):
                return "PASS", ""
            if has(logf, "TEST FAILED"):
                return "FAIL", "TEST FAILED"
            return "TIMEOUT", "no RVCP-SUMMARY" + (" (wall)" if rc is None else "")
        tests.append(Test("act", name, fn))
    return tests, ""


def suite_rvtests(cfg, out, sims):
    d = Path(cfg["rvtests"])
    elfs = sorted(p for p in d.glob("rv64*-p-*") if p.suffix != ".dump") if d.is_dir() else []
    if not elfs:
        return None, "riscv-tests ELFs not found: %s" % d
    tests = []
    for elf in elfs:
        def fn(work, logf, elf=elf):
            binf = work / "t.bin"
            objcopy(elf, binf)
            rc, _ = run_cmd([sims["main"], "+act_bin=%s" % binf, "+sim_timeout=2000000"],
                            work, logf, 300)
            gp = reg(logf, 3)
            if gp is None:
                return ("TIMEOUT" if rc is None else "ERROR"), "no register dump"
            return ("PASS", "") if gp == 1 else ("FAIL", "gp=%#x (testnum %d)" % (gp, gp >> 1))
        tests.append(Test("rvtests", elf.name, fn))
    return tests, ""


def suite_dv(cfg, out, sims):
    d = Path(cfg["dv_dir"])
    bins = sorted(d.glob("*.bin")) if d.is_dir() else []
    for need in (cfg["sail"], cfg["sail_cfg"], ROOT / "scripts/cosim.py"):
        if not Path(need).exists():
            return None, "missing %s" % need
    if not bins:
        return None, "riscv-dv programs not found: %s" % d
    tests = []
    for b in bins:
        obj = b.with_suffix(".o")
        if not obj.exists():
            continue

        def fn(work, logf, b=b, obj=obj):
            with _dv_slots:
                return dv_one(work, logf, b, obj)

        def dv_one(work, logf, b, obj):
            base = logf.with_suffix("")
            rc, _ = run_cmd([sims["main"], "+act_bin=%s" % b, "+sim_timeout=400000000"],
                            work, logf, 1800)
            tr = work / "cosim_trace.log"
            if not tr.exists():
                return ("TIMEOUT" if rc is None else "ERROR"), "no DUT trace"
            shutil.copy(tr, str(base) + ".trace")
            sail_out = str(base) + ".sail"
            run_cmd([cfg["sail"], "--config", cfg["sail_cfg"], "--trace-instr", "--trace-gpr",
                     "--inst-limit", "4000000", "--trace-output", sail_out, str(obj)],
                    work, str(base) + ".sail.log", 1800)
            env = dict(os.environ, REF_LIMIT="4000000")
            cmpf = Path(str(base) + ".cmp")
            run_cmd([sys.executable, str(ROOT / "scripts/cosim.py"), str(base) + ".trace",
                     sail_out], work, cmpf, 1800, env=env)
            txt = cmpf.read_text(errors="replace")
            m = re.search(r"dropped (\d+)", txt)
            dropped = int(m.group(1)) if m else 0
            v = re.search(r"^(MATCH|DIVERGE|FAIL|TRUNCATED|VACUOUS)\b.*$", txt, re.M)
            verdict = v.group(0)[:100] if v else "NO_VERDICT"
            if verdict.startswith("MATCH") and dropped == 0:
                # traces run to GBs per program (Sail logs especially): keep them only for
                # failures, or a full run fills /tmp (it did, 2026-10-07)
                for ext in (".trace", ".sail"):
                    Path(str(base) + ext).unlink(missing_ok=True)
                return "PASS", verdict
            if verdict.startswith(("DIVERGE", "FAIL")):
                return "FAIL", verdict
            return "ERROR", "%s; dropped %d" % (verdict, dropped)
        tests.append(Test("dv", b.stem, fn))
    return tests, ""


def suite_dtest2(cfg, out, sims):
    d = Path(cfg["dtest2"])
    bins = sorted(d.glob("*.bin")) if d.is_dir() else []
    if not bins:
        return None, "dtest2 binaries not found: %s" % d
    tests = []
    for b in bins:
        def fn(work, logf, b=b):
            # Wall 1800 s: the non-self-checking tests run the whole 20M-cycle budget, which
            # takes 520-560 s on an idle host -- 600 s timed 31 of them out under parallel load.
            rc, _ = run_cmd([sims["main"], "+act_bin=%s" % b, "+sim_timeout=20000000"],
                            work, logf, 1800)
            ecall = has(logf, "Test ECALL detected")
            if b.stem in DTEST2_SELFCHECK:
                err = reg(logf, 20)
                if err is None:
                    return ("TIMEOUT" if rc is None else "ERROR"), "no register dump"
                return ("PASS", "") if err == 0 else ("FAIL", "x20(err)=%#x" % err)
            if rc is None:  # no pass rule, so a wall stop under load says nothing about the RTL
                return "NOCHECK", "stopped at wall limit (no self-check)"
            return "NOCHECK", "ran to ecall" if ecall else "ran to cycle budget (no self-check)"
        tests.append(Test("dtest2", b.stem, fn))
    return tests, ""


def magic_suite(suite, d, sims, walls=None):
    """make the .S tests in d, run each .bin; PASS = ecall with a0=0x600D600D and s4 (x20)=0."""
    if not d.is_dir():
        return None, "missing %s" % d
    r = subprocess.run(["make", "-s", "-C", str(d)], capture_output=True, text=True)
    if r.returncode:
        return None, "make failed: %s" % (r.stderr.strip()[:200])
    tests = []
    for b in sorted(d.glob("*.bin")):
        def fn(work, logf, b=b):
            rc, _ = run_cmd([sims["main"], "+verilator+error+limit+100000", "+act_bin=%s" % b,
                             "+sim_timeout=200000000"], work, logf, (walls or {}).get(b.stem, 1800))
            asserts = len(re.findall(rb"%Error.*[Aa]ssert", Path(logf).read_bytes()))
            note = " (assertion hits: %d)" % asserts if asserts else ""
            if not has(logf, "Test ECALL detected"):
                return "TIMEOUT", "no ecall (hang?)" + note
            a0, s4 = reg(logf, 10), reg(logf, 20)
            if a0 == 0x600D600D and s4 == 0:
                return "PASS", note.strip()
            return "FAIL", "a0=%s s4=%s%s" % (hex(a0) if a0 is not None else "?",
                                              hex(s4) if s4 is not None else "?", note)
        tests.append(Test(suite, b.stem, fn))
    return tests, ""


def suite_trapsafe(cfg, out, sims):
    return magic_suite("trapsafe", ROOT / "tests/directed/lsu_ql_trapsafe", sims)


def suite_lsuq(cfg, out, sims):
    # L1-L11: load/store queues, forwarding, queued AMOs (LSULQ/LSUDQ*). l11_amoq (LR/SC with a
    # jump between them) livelocks unless LSUDQ_AMOQ is on: then it is waived, with a 300 s wall.
    if "LSUDQ_AMOQ=1" in cfg.get("defines", []):
        return magic_suite("lsuq", ROOT / "tests/directed/lsulq", sims)
    WAIVERS.setdefault("lsuq", {})["l11_amoq"] = ("LR/SC livelock with a jump between them; "
                                                  "LSUDQ_AMOQ fixes it")
    return magic_suite("lsuq", ROOT / "tests/directed/lsulq", sims, walls={"l11_amoq": 300})


def suite_sdcard(cfg, out, sims):
    # LiteSDCard register-slave tests (src/soc/sdcard); the controller is built into the RTL.
    return magic_suite("sdcard", ROOT / "verif/sdcard/soc", sims)


def suite_dma(cfg, out, sims):
    # DMA directed tests (docs/DMA_INTEGRATION_PLAN.md); the DMA is built into the RTL.
    return magic_suite("dma", ROOT / "tests/directed/dma", sims)


# perif tests that need TB stimulus, or report over the UART instead of gp.
PERIF_ARGS = {"plic_irq_inject_test":    ["+plic_inject_source=1", "+plic_inject_at=2000"],
              "vm_int_plic_during_walk": ["+plic_inject_source=1", "+plic_inject_at=2000"],
              "apb_irq":                 ["+i2c_pullup", "+gpio_toggle_bit=20"],
              "apb_gpio_is_parked":      ["+gpio_toggle_bit=20"],
              "apb_i2c_ndmreset":        ["+ndm_pulse_i2c"],
              "apb_gpio_is_parked_plic": ["+gpio_toggle_bit=20"],
              "sb_u1_extloop":           ["+uart_ext_loop=1"],
              "sb_i2c_ocref":            ["+i2c_ocref"],
              "sb_gpio_out":             ["+gpio_check"],
              "sb_gpio_in":              ["+gpio_check", "+gpio_loop"],
              "sb_gpio_iosel":           ["+gpio_check"],
              "sb_gpio_iosel_byte":      ["+gpio_check"],
              "sb_gpio_irq_spec":        ["+gpio_toggle_bit=20"],
              "sb_ptc_pwm_a":            ["+pwm_hi=30", "+pwm_per=40"],
              "sb_ptc_pwm_b":            ["+pwm_hi=99", "+pwm_per=100"],
              "sb_ptc_pwm_c":            ["+pwm_hi=10", "+pwm_per=60"],
              "apb_uart1_txovr":         ["+uart_ext_loop=1"],
              "apb_uart2_txovr":         ["+uart_ext_loop=2"],
              "sb_u2_extloop":           ["+uart_ext_loop=2"]}
PERIF_UART = {"refcnt_collide_uart": "P"}           # pass = this UART line


def suite_perif(cfg, out, sims):
    d = ROOT / "tests/directed/perif"
    if not d.is_dir():
        return None, "missing %s" % d
    r = subprocess.run(["make", "-s", "-j8", "-C", str(d)], capture_output=True, text=True)
    if r.returncode:
        return None, "make failed: %s" % (r.stderr.strip()[:200])
    names = subprocess.run(["make", "-s", "-C", str(d), "list"], capture_output=True,
                           text=True).stdout.split()
    tests = []
    for n in names:
        def fn(work, logf, elf=d / (n + ".elf"), fault=None):
            binf = work / "t.bin"; objcopy(elf, binf)
            sbi = elf.with_suffix(".sbi")
            extra = ["+sb_intent=%s" % sbi] if sbi.exists() else []
            if fault:
                extra.append("+sb_fault=%s" % fault)
            rc, _ = run_cmd([sims["perif"], "+verilator+error+limit+100000", "+act_bin=%s" % binf,
                             "+sim_timeout=40000000"] + PERIF_ARGS.get(elf.stem, []) + extra,
                            work, logf, 1200)
            txt = Path(logf).read_bytes()
            asserts = len(re.findall(rb"%Error.*[Aa]ssert", txt))
            note = " (assertion hits: %d)" % asserts if asserts else ""
            if not has(logf, "Test ECALL detected"):
                return "TIMEOUT", ("wall limit" if rc is None else "no ecall") + note
            if elf.stem in PERIF_UART:
                ok = bool(re.search(rb"\[UART\] [\x00-\x1f]*" + re.escape(PERIF_UART[elf.stem].encode()) + rb"\r?\n",
                                    txt)) and not asserts
                return ("PASS", "") if ok else ("FAIL", "no UART verdict '%s'%s" % (PERIF_UART[elf.stem], note))
            gp = reg(logf, 3)
            sbl = re.findall(rb"^\[SB\] \S+ (?:TX|RX) s\d+ .*?(PASS|FAIL)\s*$", txt, re.M)
            if sbi.exists():
                want = int(open(sbi).readline().split()[1], 16)
                sb_ok = len(sbl) == want and all(v == b"PASS" for v in sbl)
                if fault:                                   # the scoreboard must catch it
                    return (("PASS", "fault %s detected by the scoreboard" % fault)
                            if any(v == b"FAIL" for v in sbl)
                            else ("FAIL", "fault %s NOT detected (%d SB lines)" % (fault, len(sbl))))
                if not sb_ok:
                    return "FAIL", "scoreboard: %d/%d streams PASS; gp=%s%s" % (
                        sum(v == b"PASS" for v in sbl), want, hex(gp) if gp is not None else "?", note)
            if fault:                                       # no INTENT: program or checker must catch it
                caught = gp != 1 or re.search(rb"^\[SB\] (GPIO|PWM) .*FAIL", txt, re.M)
                return (("PASS", "fault %s detected (gp=%s)" % (fault, hex(gp) if gp is not None else "?"))
                        if caught else ("FAIL", "fault %s NOT detected" % fault))
            # any other scoreboard verdict line (GPIO / PWM checkers) must not say FAIL, and one
            # must exist when the test enabled that checker
            other = re.findall(rb"^\[SB\] (GPIO|PWM|NDMRST) .*?(PASS|FAIL)\s*$", txt, re.M)
            need = [k for k, flag in (("GPIO", "+gpio_check"), ("PWM", "+pwm_hi"), ("NDMRST", "+ndm_pulse_i2c"))
                    if any(a.startswith(flag) for a in PERIF_ARGS.get(elf.stem, []))]
            for k in need:
                if not any(o[0].decode() == k for o in other):
                    return "FAIL", "%s checker produced no verdict" % k
            if any(o[1] == b"FAIL" for o in other):
                return "FAIL", "; ".join("%s %s" % (o[0].decode(), o[1].decode()) for o in other)
            if gp == 1 and not asserts:
                return "PASS", ("%d SB streams PASS" % len(sbl) if sbl else "") + \
                    "".join(" %s PASS" % o[0].decode() for o in other)
            return "FAIL", "gp=%s%s" % (hex(gp) if gp is not None else "?", note)
        tests.append(Test("perif", n, fn))
    return tests, ""


# Scoreboard fault-injection runs: each must be REPORTED as a scoreboard failure
# (docs/PERIPHERAL_VERIFICATION.md §4 "Proof the checker can fail").
SB_FAULTS = [(t, f) for u in (1, 2) for t, f in
             (("sb_u%d_tx_8n1" % u, "apbw:5"), ("sb_u%d_tx_8n1" % u, "pintx:7"),
              ("sb_u%d_rx_8n1" % u, "apbr:3"), ("sb_u%d_rx_8n1" % u, "pinrx:4"))] + \
            [("sb_spif_tx_m0", "apbw:4"), ("sb_spif_rx_m1", "apbr:6"), ("sb_spi2_tx_m2", "apbw:9"),
             ("sb_i2c", "apbw:7"), ("sb_i2c", "apbr:3"), ("sb_gpio_in", "apbw:20:16")]


def suite_sbfault(cfg, out, sims):
    tests, why = suite_perif(cfg, out, sims)
    if tests is None:
        return None, why
    byname = {t.name: t for t in tests}
    res = []
    for name, fault in SB_FAULTS:
        if name in byname:
            base = byname[name].fn
            res.append(Test("sbfault", "%s@%s" % (name, fault.replace(":", "_")),
                            lambda w, l, base=base, fault=fault: base(w, l, fault=fault)))
    return res, ""


# JTAG_TEST checks that fail on the unmodified tree too (debug-module DRAM / resume paths,
# not the peripheral bus); measured 2026-10-07 on 336bff0 and on the APB build alike.
JTAG_KNOWN = ["AM round-trip @0x1004", "AM round-trip @0x100C", "A4 half RB @0x80005004",
              "B1 LOADED PROGRAM EXECUTED", "R2 RESUME redirects PC"]


def suite_jtag(cfg, out, sims):
    def fn(work, logf):
        rc, _ = run_cmd([sims["jtag"], "+sim_timeout=50000000"], work, logf, 1800)
        txt = Path(logf).read_text(errors="replace")
        if "SoC JTAG SUMMARY" not in txt:
            return "TIMEOUT" if rc is None else "ERROR", "no JTAG summary"
        fails = [l.strip() for l in txt.splitlines() if l.strip().startswith("[FAIL]")]
        new = [f for f in fails if not any(k in f for k in JTAG_KNOWN)]
        npass = txt.count("[PASS]")
        if new:
            return "FAIL", "%d new failure(s): %s" % (len(new), new[0][:90])
        return "PASS", "%d checks pass; %d known pre-existing failures" % (npass, len(fails))
    return [Test("jtag", "jtag_dm_apb_sweep", fn)], ""


def dhry_check(logf):
    """Pair each value Dhrystone prints with the "should be" line after it."""
    uart = [l[7:].rstrip() for l in Path(logf).read_text(errors="replace").splitlines()
            if l.startswith("[UART] ")]
    m = next((re.search(r"Trying (\d+) runs", l) for l in uart if "Trying" in l), None)
    runs = int(m.group(1)) if m else None
    checks, bad, impl, group, prev = 0, [], [], "", None
    for l in uart:
        s = l.strip()
        if s.endswith("->"):
            group = s[:-2] + "."
        elif s.startswith("should be:"):
            exp = s[len("should be:"):].strip()
            if prev is None:
                continue
            name, val = prev
            prev = None
            if exp.startswith("(implementation-dependent)"):
                impl.append(val); continue
            if exp == "Number_Of_Runs + 10" and runs is not None:
                exp = str(runs + 10)
            checks += 1
            if val != exp:
                bad.append("%s=%s (expected %s)" % (name, val, exp))
        else:
            mm = re.match(r"(\S[^:]*):\s+(.*)$", s)
            if mm:
                indented = l.startswith("  ")          # a field of the last "X->" record
                if not indented:
                    group = ""
                prev = (group + mm.group(1), mm.group(2).strip())
    if len(impl) == 2 and impl[0] != impl[1]:
        bad.append("Next_Ptr_Glob.Ptr_Comp != Ptr_Glob.Ptr_Comp")
    return checks, bad


def suite_dhrystone(cfg, out, sims):
    d = ROOT / "tests/benchmarks/dhrystone"
    if not d.is_dir():
        return None, "missing %s" % d
    r = subprocess.run(["make", "-s", "-C", str(d)], capture_output=True, text=True)
    if r.returncode:
        return None, "make failed: %s" % (r.stderr.strip()[:200])

    def fn(work, logf):
        # The result printout ends with Str_2_Loc's "should be" line; after it Dhrystone only
        # prints through HTIF (absent here) and spins, so stop the sim there.
        done = lambda b: True if b.count(b"2'ND STRING") >= 2 else None
        v, rc = run_watch([sims["main"], "+act_bin=%s" % (d / "dhrystone.bin"), "+act_finish",
                           "+sim_timeout=200000000"], work, logf, 1800, done, poll=5)
        checks, bad = dhry_check(logf)
        if bad:
            return "FAIL", "; ".join(bad)[:200]
        if not v:
            return ("TIMEOUT" if rc is None else "FAIL"), "printout incomplete (%d checks)" % checks
        if checks < 20:
            return "FAIL", "only %d of 20 checks printed" % checks
        return "PASS", "%d/%d self-checks" % (checks, checks)
    return [Test("dhrystone", "dhrystone", fn)], ""


GATE1_MARKERS = {18: 0x111, 19: 0x222, 20: 0x20000104, 21: 0x8000, 22: 0x333}


def suite_bootrom(cfg, out, sims):
    src = SRC / "soc/core/rom_gate1.S"
    if not src.exists():
        return None, "missing %s" % src

    def fn(work, logf):
        # $readmemh("rom.mem") and the SD model's "sim_disk.hex" resolve against the RUN
        # directory under Verilator, so each test brings its own copies.
        o, b = work / "g1.o", work / "g1.bin"
        subprocess.run([CROSS + "as", "-march=rv64imac", "-mabi=lp64", "-o", str(o), str(src)], check=True)
        subprocess.run([CROSS + "objcopy", "-O", "binary", str(o), str(b)], check=True)
        d = b.read_bytes()
        img = "".join("%08x\n" % int.from_bytes(d[i:i + 4], "little") for i in range(0, len(d), 4))
        (work / "rom.mem").write_text(img)
        (work / "rom_native.mem").write_text(img) # the boot ROM image soc_top reads (native SD built in)
        # the SD model $fatal()s without a GPT signature ("EFI PART" at byte 512)
        (work / "sim_disk.hex").write_text("@200\n" + "\n".join("%02x" % c for c in b"EFI PART") + "\n")
        rc, _ = run_cmd([sims["bootrom"], "+sim_timeout=20000"], work, logf, 600)
        first = grep_last(logf, r"COMMIT #0 retired .*pc_mem=([0-9a-f]+)")
        if not first or not 0xFFFFF000 <= int(first.group(1), 16) <= 0xFFFFFFFF:
            return "FAIL", "first commit not in the boot ROM (%s)" % (first.group(1) if first else "none")
        if not has(logf, "Test ECALL detected"):
            return ("TIMEOUT" if rc is None else "FAIL"), "no ecall"
        got = {n: reg(logf, n) for n in GATE1_MARKERS}
        bad = ["x%d=%s" % (n, hex(v) if v is not None else "?") for n, v in got.items() if v != GATE1_MARKERS[n]]
        return ("FAIL", "markers wrong: " + " ".join(bad)) if bad else ("PASS", "ROM fetch, store, ecall")
    return [Test("bootrom", "bootrom_gate1", fn)], ""


def suite_sdboot(cfg, out, sims):
    st = ROOT / "stage1"
    if not st.is_dir():
        return None, "missing %s" % st
    # The SD controller in native 4-bit mode is built into the RTL (formerly SDCARD_NATIVE), so the
    # boot ROM is rom_native.mem; the SPI-mode boot (rom_stage0.S over SPI2) is no longer selectable.
    return native_sdboot_tests(st, sims), ""

def fnv1a(data):
    h = 0x811C9DC5
    for x in data:
        h = ((h ^ x) * 0x01000193) & 0xFFFFFFFF
    return h


def native_sdboot_tests(st, sims):
    """SD card in native 4-bit mode (SDCARD_NATIVE): rom_stage0_native.S + stage1 SD_NATIVE=1,
    disk image served by verif/sdcard/model/sd_card_native_model.sv (+sd_disk). Every test checks
    the hand-off (x29 = 0x6C5) AND the FNV-1a of the three copied artifacts against the image."""
    # artifact layout of the SIM image: must match stage1/mkdisk.py (PART_FIRST, SIM dict)
    PART_FIRST = 200
    PARTS = {"OpenSBI": (0, 2), "kernel": (2, 2), "dtb": (4, 1)}

    def fn(work, logf, mk=(), plus=(), rom="rom_native_sim.mem", wall=10800, cycles=400000000,
           expect=(), expect_twice=()):
        (work / "rom_native.mem").symlink_to(SRC / "soc/core" / rom)
        s1 = work / "stage1"
        shutil.copytree(st, s1)
        for cmd in (["make", "-s", "clean"], ["make", "-s", "SIM=1", "SD_NATIVE=1"] + list(mk) + ["stage1.bin"],
                    [sys.executable, "mkdisk.py"]):
            rc, _ = run_cmd(cmd, s1, logf, 600)
            if rc != 0:
                return "ERROR", "stage1 sim-disk build failed: %s" % " ".join(cmd)
        shutil.copy(s1 / "sim_disk.hex", work / "sim_disk.hex")
        rc, _ = run_cmd([sims["bootrom"], "+sim_timeout=%d" % cycles, "+sd_disk=sim_disk.hex"] + list(plus),
                        work, logf, wall)
        log = Path(logf).read_text(errors="replace")
        if "%Fatal" in log:
            return "FAIL", "fatal error in simulation: %s" % re.search(r"%Fatal[^\n]*", log).group(0)[:160]
        x29 = reg(logf, 29)
        if not ("jumping to OpenSBI" in log and x29 == 0x6C5):
            return ("TIMEOUT" if rc is None else "FAIL"), "no hand-off, x29=%s" % (hex(x29) if x29 is not None else "?")
        disk = bytes(int(l, 16) for l in (work / "sim_disk.hex").read_text().split())
        for name, (off, cnt) in PARTS.items():
            m = re.search(re.escape(name) + r"[^\n]*fnv=([0-9a-fA-F]+)", log)
            lba = PART_FIRST + off
            want = fnv1a(disk[lba * 512:(lba + cnt) * 512])
            if not m or int(m.group(1), 16) != want:
                return "FAIL", "%s bytes differ from the disk image (got %s, want %08x)" % (
                    name, m.group(1) if m else "none", want)
        for e in expect:
            if e not in log:
                return "FAIL", "missing: %s" % e
        for blk in expect_twice:
            if log.count("[SD_NATIVE] read starts at block %d " % blk) < 2:
                return "FAIL", "no retry of the read at block %d" % blk
        return "PASS", "hand-off, artifacts byte-exact"

    HS = "sd: native 4-bit, high speed"
    DS = "sd: native 4-bit, default speed"
    return [
        Test("sdboot", "sd_boot_native_cpu",
             lambda w, l: fn(w, l, expect=(HS,))),
        Test("sdboot", "sd_boot_native_dma",
             lambda w, l: fn(w, l, mk=("DMA_SD=1",), expect=(HS,))),
        Test("sdboot", "sd_boot_native_cpu_25mhz",
             lambda w, l: fn(w, l, mk=("SD_HS=0",), expect=(DS,))),
        Test("sdboot", "sd_boot_native_dma_25mhz",
             lambda w, l: fn(w, l, mk=("DMA_SD=1", "SD_HS=0"), expect=(DS,))),
        # LBA 70 = inside stage 0's 64-block read of stage 1 (LBA 64..127): stage 0 must read LBA 64 again
        Test("sdboot", "sd_boot_native_crc_stage0",
             lambda w, l: fn(w, l, plus=("+sd_crc_flip_lba=70",), expect=("injected a DAT0",),
                             expect_twice=(64,))),
        # LBA 201 = the 2nd OpenSBI block: the DMA copy fails its CRC and stage 1 reads LBA 200
        # again on the CPU path
        Test("sdboot", "sd_boot_native_crc_stage1_dma",
             lambda w, l: fn(w, l, mk=("DMA_SD=1",), plus=("+sd_crc_flip_lba=201",),
                             expect=("injected a DAT0",), expect_twice=(200,))),
        Test("sdboot", "sd_boot_native_acmd41_busy",
             lambda w, l: fn(w, l, plus=("+sd_acmd41_busy=5",))),
        Test("sdboot", "sd_boot_native_late_powerup",
             lambda w, l: fn(w, l, plus=("+sd_powerup_us=2000",), expect=("card powers up",))),
        # the REAL ROM image (identification <= 400 kHz) and stage 1's real identification
        # clock, with the model enforcing the 400 kHz limit. Stage 1's SD dividers are computed
        # for the simulated 100 MHz core (SD_CORE_HZ; CORE_HZ would also slow the UART to real
        # baud and the run to many hours). Long.
        Test("sdboot", "sd_boot_native_real_rom",
             lambda w, l: fn(w, l, mk=("SIM_REAL_ID=1", "DMA_SD=1", "SD_CORE_HZ=100000000"),
                             plus=("+sd_id_clock_check",),
                             rom="rom_native.mem", wall=6 * 3600, cycles=4000000000)),
    ]


def suite_opensbi(cfg, out, sims):
    """OpenSBI (linux/fw_jump.bin, with linux/ kernel + DTB preloaded): UART1 must show the
    OpenSBI version banner and then "Platform Name", the first line OpenSBI prints AFTER its
    irqchip (PLIC) and timer (CLINT) init -- APB plan §8.4 item 3. Console output is polled
    at the programmed baud rate (thousands of cycles per character), so this takes ~1-2 h;
    the kernel's own output would take many more. Stops at that line."""
    lx = ROOT / "linux"
    if not (lx / "fw_jump.bin").exists():
        return None, "missing %s" % (lx / "fw_jump.bin")

    def fn(work, logf):
        for src, dst in (("fw_jump.bin", "fw_jump.bin"), ("Image-console.bin", "Image-initramfs-my-soc.bin"),
                         ("my-soc-custom.dtb", "my-soc-custom.dtb")):
            (work / dst).symlink_to(lx / src)
        for f in ("trace_core_00000001.log", "cosim_trace.log"):    # millions of retires: discard
            (work / f).symlink_to("/dev/null")
        t0 = time.time()
        with open(logf, "ab") as o:
            p = subprocess.Popen([sims["main"], "+boot_image_dir=%s" % work, "+sim_timeout=4000000000"],
                                 cwd=work, stdout=o, stderr=subprocess.STDOUT, start_new_session=True)
            while p.poll() is None and time.time() - t0 < 10800:
                time.sleep(15)
                txt = Path(logf).read_bytes()
                if b"[UART] Platform Name" in txt:
                    break
            if p.poll() is None:
                os.killpg(p.pid, signal.SIGKILL); p.wait()
        txt = Path(logf).read_bytes()
        ban, plat = b"[UART] OpenSBI v" in txt, b"[UART] Platform Name" in txt
        what = "banner %s, Platform Name %s" % ("yes" if ban else "no", "yes" if plat else "no")
        if ban and plat:
            return "PASS", "OpenSBI banner + Platform Name (%.0f min)" % ((time.time() - t0) / 60)
        return ("TIMEOUT" if time.time() - t0 >= 10800 else "FAIL"), what
    return [Test("opensbi", "opensbi_banner", fn)], ""


def suite_xv6(cfg, out, sims):
    img = Path(cfg["xv6"])
    if not img.exists():
        return None, "missing %s" % img

    def fn(work, logf):
        t0 = time.time()
        with open(logf, "ab") as o:
            p = subprocess.Popen([sims["main"], "+act_bin=%s" % img, "+act_finish",
                                  "+sim_timeout=4000000000"], cwd=work, stdout=o,
                                 stderr=subprocess.STDOUT, start_new_session=True)
        verdict = ("TIMEOUT", "wall limit 4 h")
        while p.poll() is None and time.time() - t0 < 14400:
            time.sleep(30)
            data = Path(logf).read_bytes()
            if b"init: starting sh" in data:
                verdict = ("PASS", "reached shell"); break
            if b"panic" in data:
                verdict = ("FAIL", "panic"); break
            if b"Assertion failed" in data:
                verdict = ("FAIL", "assertion"); break
        if p.poll() is None:
            os.killpg(p.pid, signal.SIGKILL); p.wait()
        elif verdict[0] == "TIMEOUT":
            data = Path(logf).read_bytes()
            verdict = ("PASS", "reached shell") if b"init: starting sh" in data else ("FAIL", "sim ended without shell")
        return verdict
    return [Test("xv6", "xv6_boot_to_shell", fn)], ""


def suite_adhoc(cfg, out, sims):
    tests = []
    for f in cfg.get("bins") or []:
        f = Path(f).resolve()
        if not f.exists():
            return None, "missing %s" % f
        if f.suffix in (".S", ".s", ".c"):
            return None, "--bin needs a .bin or an ELF, not source (%s)" % f.name

        def fn(work, logf, f=f):
            binf = f
            if f.suffix != ".bin":
                binf = work / "t.bin"; objcopy(f, binf)
            chk = cfg.get("check", "x20")
            args = [sims["main"], "+verilator+error+limit+100000", "+act_bin=%s" % binf,
                    "+sim_timeout=%d" % cfg.get("cycles", 200000000)]
            if chk == "act":
                args.insert(2, "+act_finish")
            rc, _ = run_cmd(args, work, logf, cfg.get("wall", 1800))
            ecall = has(logf, "Test ECALL detected")
            a0, gp, x20 = reg(logf, 10), reg(logf, 3), reg(logf, 20)
            regs = "a0=%s gp=%s x20=%s" % tuple(hex(v) if v is not None else "?" for v in (a0, gp, x20))
            if rc is None:
                return "TIMEOUT", "wall limit; " + regs
            if chk == "act":
                return ("PASS", "") if has(logf, "TEST PASSED") else ("FAIL", "no TEST PASSED")
            if chk == "gp":
                return ("PASS", regs) if gp == 1 else ("FAIL", regs)
            if chk == "magic":
                ok = ecall and a0 == 0x600D600D and x20 == 0
                return ("PASS", regs) if ok else ("FAIL" if ecall else "TIMEOUT", regs)
            if chk == "none":
                return "NOCHECK", ("ecall; " if ecall else "cycle budget; ") + regs
            ok = ecall and x20 == 0                                   # x20 (default)
            return ("PASS", regs) if ok else ("FAIL" if ecall else "TIMEOUT", regs)
        tests.append(Test("adhoc", f.stem, fn))
    return tests, ""


SUITES = {"act": suite_act, "rvtests": suite_rvtests, "dv": suite_dv, "dtest2": suite_dtest2,
          "trapsafe": suite_trapsafe, "lsuq": suite_lsuq, "dma": suite_dma, "sdcard": suite_sdcard,
          "perif": suite_perif, "sbfault": suite_sbfault, "jtag": suite_jtag, "dhrystone": suite_dhrystone,
          "bootrom": suite_bootrom,
          "sdboot": suite_sdboot, "opensbi": suite_opensbi, "xv6": suite_xv6,
          "adhoc": suite_adhoc}


# ------------------------------------------------------------------------- build
def build(kind, out, defines, jobs):
    mdir = out / "build" / ("obj_" + kind)
    mdir.parent.mkdir(parents=True, exist_ok=True)
    flist = "verilator_bootrom.f" if kind == "bootrom" else "filelist_ver.f"
    cmd = ["verilator", "--binary", "--timing", "-j", str(jobs), "-Wno-fatal",
           "--top-module", "tb_mig_top", "-f", flist, "-o", "Vtb_mig_top", "--Mdir", str(mdir)]
    cmd[2:2] = ["-sv"] if kind == "bootrom" else ["--assert"]
    extra = {"perif": ["PERIF_TEST"], "jtag": ["JTAG_TEST", "APB_DM_SWEEP"]}.get(kind, [])
    cmd += ["+define+%s" % d for d in defines + extra]
    if kind == "bootrom":
        cmd += ["-CFLAGS", "-O1"]
    logf = out / "build" / ("build_%s.log" % kind)
    log("build %-7s: %s" % (kind, " ".join(cmd)))
    rc, dt = run_cmd(cmd, SRC, logf, 7200)
    sim = mdir / "Vtb_mig_top"
    if rc != 0 or not sim.exists():
        log("build %-7s: FAILED (rc=%s) -- see %s" % (kind, rc, logf))
        return None
    log("build %-7s: OK in %.0f s" % (kind, dt))
    return str(sim)


# ------------------------------------------------------------------------- main
def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--suites", default="all",
                    help="comma list from %s, or 'all' (default)" % ",".join(ALL_SUITES))
    ap.add_argument("--ext", help="run one ISA extension (comma list ok), e.g. M, A, C, Sv, PMP; 'list' shows the map")
    ap.add_argument("--test", help="run only these test names (comma list, globs ok), any suite")
    ap.add_argument("--bin", action="append", dest="bins", help="ad-hoc directed test (.bin or ELF); repeatable")
    ap.add_argument("--check", default="x20", choices=["x20", "magic", "gp", "act", "none"],
                    help="pass rule for --bin (default x20: ecall reached and x20 == 0)")
    ap.add_argument("--cycles", type=int, default=200000000, help="+sim_timeout for --bin")
    ap.add_argument("--sim", help="existing Vtb_mig_top built from filelist_ver.f (skip the build)")
    ap.add_argument("--sim-bootrom", help="existing Vtb_mig_top built from verilator_bootrom.f")
    ap.add_argument("--define", action="append", default=None,
                    help="+define for the build, replacing the defaults (default: %s, as shipped)"
                         % " ".join(SHIPPED_DEFINES))
    ap.add_argument("--baseline", action="store_true",
                    help="build without the default defines")
    ap.add_argument("-j", "--jobs", type=int, default=max(1, (os.cpu_count() or 8) // 3))
    ap.add_argument("--build-jobs", type=int, default=12)
    ap.add_argument("--filter", help="regex on test names")
    ap.add_argument("--max", type=int, help="at most N tests per suite")
    ap.add_argument("--out", help="output directory (default regress_runs/<timestamp>)")
    ap.add_argument("--list", action="store_true", help="list the tests and exit")
    for k, v in DEFAULTS.items():
        ap.add_argument("--" + k.replace("_", "-"), dest=k, default=v, help="default: %(default)s")
    a = ap.parse_args()
    if a.ext == "list":
        for k, v in EXT.items():
            print("%-11s %s" % (k, v))
        print("other X      matches ACT '_X_' (e.g. Svnapot, Sstvala, PMPZca)")
        return 0
    cfg = {k: getattr(a, k) for k in DEFAULTS}
    cfg.update(bins=a.bins, check=a.check, cycles=a.cycles)
    suites = ALL_SUITES if a.suites == "all" else [s.strip() for s in a.suites.split(",") if s.strip()]
    if a.bins:                                     # ad-hoc directed test(s) only, unless asked
        suites = ["adhoc"] + ([] if a.suites == "all" else suites)
    sel = []
    if a.ext:
        sel.append(re.compile("|".join("(?:%s)" % EXT.get(e.strip(), r"_%s_" % re.escape(e.strip()))
                                       for e in a.ext.split(","))))
    for s in suites:
        if s not in SUITES:
            ap.error("unknown suite %s" % s)
    defines = [] if a.baseline else (a.define if a.define is not None else SHIPPED_DEFINES)
    if a.baseline and a.define:
        defines = a.define
    cfg["defines"] = defines

    out = Path(a.out).resolve() if a.out else ROOT / "regress_runs" / time.strftime("%Y%m%d_%H%M%S")
    out.mkdir(parents=True, exist_ok=True)
    global _runlog
    _runlog = open(out / "run.log", "a")
    rev = subprocess.run(["git", "-C", str(ROOT), "describe", "--always", "--dirty"],
                         capture_output=True, text=True).stdout.strip()
    log("Concordia-2 regression  rev=%s  suites=%s  jobs=%d  out=%s" % (rev, ",".join(suites), a.jobs, out))
    log("defines: %s" % (" ".join(defines) or "(none: baseline)"))

    # collect tests (inputs only; builds come after so --list is instant)
    sims_stub = {"main": "", "bootrom": "", "perif": "", "jtag": ""}
    plan, skipped = [], []
    for s in suites:
        tests, why = SUITES[s](cfg, out, sims_stub)
        if tests is None:
            skipped.append((s, why)); log("SKIP suite %-8s: %s" % (s, why)); continue
        if a.filter:
            tests = [t for t in tests if re.search(a.filter, t.name)]
        for rx in sel:
            tests = [t for t in tests if rx.search(t.name)]
        if a.test:
            pats = [x.strip() for x in a.test.split(",") if x.strip()]
            tests = [t for t in tests if any(fnmatch.fnmatchcase(t.name, p) for p in pats)]
        if not tests and (a.ext or a.test):
            continue                                # suite has nothing matching the selection
        if a.max:
            tests = tests[:a.max]
        plan += tests
        log("suite %-8s: %d tests" % (s, len(tests)))
    if not plan:
        log("nothing selected (check --suites / --ext / --test)")
        return 2
    if a.list:
        for t in plan:
            print("%-9s %s" % (t.suite, t.name))
        return 0

    sims = {}
    if any(t.suite not in ROM_SUITES | PERIF_SUITES | JTAG_SUITES for t in plan):
        sims["main"] = a.sim or build("main", out, defines, a.build_jobs)
        if not sims["main"]:
            return 2
    rom = sorted({t.suite for t in plan} & ROM_SUITES)
    if rom:
        sims["bootrom"] = a.sim_bootrom or build("bootrom", out, defines, a.build_jobs)
        if not sims["bootrom"]:
            plan = [t for t in plan if t.suite not in ROM_SUITES]
            skipped += [(s, "boot-ROM build failed") for s in rom]
    if any(t.suite in PERIF_SUITES for t in plan):
        sims["perif"] = build("perif", out, defines, a.build_jobs)
        if not sims["perif"]:
            plan = [t for t in plan if t.suite not in PERIF_SUITES]
            skipped += [("perif", "PERIF_TEST build failed")]
    if any(t.suite in JTAG_SUITES for t in plan):
        sims["jtag"] = build("jtag", out, defines, a.build_jobs)
        if not sims["jtag"]:
            plan = [t for t in plan if t.suite not in JTAG_SUITES]
            skipped += [("jtag", "JTAG_TEST build failed")]
    for k, v in sims.items():
        log("simulator %-7s: %s" % (k, v))

    # rebind tests to the real simulators (suite fns closed over the stub dict)
    real = []
    for s in sorted({t.suite for t in plan}, key=(ALL_SUITES + ["adhoc"]).index):
        tests, _ = SUITES[s](cfg, out, sims)
        names = {t.name for t in plan if t.suite == s}
        real += [t for t in tests if t.name in names]
    plan = real

    results, done, total = [], [0], len(plan)
    csvf = open(out / "results.csv", "w", newline="")
    cw = csv.writer(csvf); cw.writerow(["suite", "test", "status", "seconds", "detail", "log"])

    def one(t):
        sdir = out / t.suite; sdir.mkdir(exist_ok=True)
        work = sdir / ".work" / t.name; work.mkdir(parents=True, exist_ok=True)
        logf = sdir / (t.name + ".log")
        t0 = time.time()
        try:
            status, detail = t.fn(work, logf)
        except Exception as e:                        # harness problem, not a core verdict
            status, detail = "ERROR", "harness: %s" % e
        dt = time.time() - t0
        for side in ("periph_sb.log", "sd_spi_check.log"):      # keep the byte-level records
            if (work / side).exists():
                shutil.copy(work / side, sdir / ("%s.%s" % (t.name, side)))
        w = WAIVERS.get(t.suite, {}).get(t.name)
        if w and status in BAD_STATUS:
            status, detail = "XFAIL", "%s [waived: %s]" % (detail, w)
        shutil.rmtree(work, ignore_errors=True)
        with _print_lock:
            done[0] += 1
            cw.writerow([t.suite, t.name, status, "%.1f" % dt, detail, str(logf.relative_to(out))])
            csvf.flush()
            n = done[0]
        log("[%4d/%d] %-8s %-7s %-40s %6.1fs %s" % (n, total, t.suite, status, t.name, dt, detail))
        return t, status, detail, dt

    try:
        with cf.ThreadPoolExecutor(max_workers=a.jobs) as ex:
            for r in ex.map(one, plan):
                results.append(r)
    except KeyboardInterrupt:
        log("interrupted -- partial results kept")
    csvf.close()

    # summary
    cols = ["PASS", "FAIL", "TIMEOUT", "ERROR", "XFAIL", "NOCHECK"]
    lines = ["# Regression summary", "",
             "rev `%s`, defines `%s`, %s" % (rev, " ".join(defines) or "none", time.strftime("%Y-%m-%d %H:%M")), "",
             "| Suite | Total | " + " | ".join(cols) + " |", "|---|---|" + "---|" * len(cols)]
    for s in [s for s in ALL_SUITES + ["adhoc"] if any(r[0].suite == s for r in results)]:
        rs = [r for r in results if r[0].suite == s]
        lines.append("| %s | %d | " % (s, len(rs)) + " | ".join(str(sum(r[1] == c for r in rs)) for c in cols) + " |")
    for s, why in skipped:
        lines.append("| %s | SKIP | %s |" % (s, why))
    bad = [r for r in results if r[1] in BAD_STATUS]
    build_fail = [s for s, why in skipped if "build failed" in why]
    lines += ["", "## Not passing", ""] + (["| Suite | Test | Status | Detail |", "|---|---|---|---|"] +
            ["| %s | %s | %s | %s |" % (r[0].suite, r[0].name, r[1], r[2]) for r in bad + [r for r in results if r[1] == "XFAIL"]]
            if (bad or any(r[1] == "XFAIL" for r in results)) else ["none"])
    (out / "summary.md").write_text("\n".join(lines) + "\n")
    for l in lines[4:4 + 2 + len({r[0].suite for r in results}) + len(skipped)]:
        log(l)
    verdict = ("FAILED (%d not passing%s)" % (len(bad), ", build failed: " + ",".join(build_fail) if build_fail else "")
               if bad or build_fail else "PASSED")
    log("REGRESSION %s -- summary: %s" % (verdict, out / "summary.md"))
    return 1 if bad or build_fail else 0


if __name__ == "__main__":
    sys.exit(main())
