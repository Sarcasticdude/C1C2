#!/usr/bin/env python3
# Standalone Verilog of LiteSDCard's SD card emulator (litesdcard/emulator), for testbenches only.
# Output (next to this script): sd_emulator.v (module sd_emulator) and the
# emulator's own sd_common/sd_link/sd_phy.v + sd_params/sd_const.vh.
# Ports: sys_clk, sys_rst, sd_clk, cmd_i, cmd_o, cmd_t, dat_i[3:0], dat_o[3:0], dat_t[3:0]
# (*_t = 1: card not driving). Block buffer is 512 B initialised to 32-bit words 0..127.
import os, shutil
from migen import *
from migen.fhdl import verilog
from litesdcard.emulator.core import SDEmulator

class _Plat:
    def add_sources(self, *a, **k): pass
    def add_verilog_include_path(self, *a, **k): pass

emu = SDEmulator(_Plat())
p = emu.pads
ios = {p.clk, p.cmd_i, p.cmd_o, p.cmd_t, p.dat_i, p.dat_o, p.dat_t}
out = os.path.dirname(os.path.abspath(__file__))
os.chdir(out)   # migen writes the buffer init file (buffer.init) to the current directory
verilog.convert(emu, ios=ios, name="sd_emulator").write("sd_emulator.v")
# Self-contained: initialise the buffer in Verilog instead of $readmemh("buffer.init"), so the
# model works from any simulation directory (the SoC regression runs in per-test folders).
v = open("sd_emulator.v").read()
v = v.replace('$readmemh("buffer.init", buffer);',
              'begin : buffer_init integer k; for (k = 0; k < 128; k = k + 1) buffer[k] = k; end')
open("sd_emulator.v", "w").write(v)
os.remove("buffer.init")

# ---- Concordia test patches to sd_link.v (verif/sdcard): ----------------------------------
#  1. ACMD41 with an empty voltage window (arg[23:0] == 0) is an inquiry: it never powers the
#     card up (SD spec 4.2.3.1). The emulator powered up on any ACMD41.
#  2. +sd_acmd41_busy=N: the card answers N more ACMD41s as busy before powering up, so a boot
#     loader's busy loop is exercised.
def _patch_link(path):
    v = open(path).read()
    old = """         ACMD41_SEND_OP_COND: begin
            if (card_state == CARD_IDLE || phy_mode_spi) begin
               resp_type <= RESP_R3;
               card_ocr[OCR_POWERED_UP] <= 1;
               card_state_next <= CARD_READY;
               host_hc_support <= cmd_in_arg[30];
            end
         end"""
    new = """         ACMD41_SEND_OP_COND: begin
            if (card_state == CARD_IDLE || phy_mode_spi) begin
               resp_type <= RESP_R3;
               // [Concordia test patch] inquiry never powers up; +sd_acmd41_busy=N busy replies
               if (cmd_in_arg[23:0] != 24'h0) begin
                  if (acmd41_left == 0) begin
                     card_ocr[OCR_POWERED_UP] <= 1;
                     card_state_next <= CARD_READY;
                  end else
                     acmd41_left <= acmd41_left - 1;
               end
               host_hc_support <= cmd_in_arg[30];
            end
         end"""
    assert old in v, "sd_link.v ACMD41 block changed upstream"
    v = v.replace(old, new, 1)
    old = """always @(posedge clk_50) begin

   // free running counter"""
    new = """// [Concordia test patch] ACMD41 busy count, from +sd_acmd41_busy=N (default 0)
integer acmd41_busy_cfg;
reg [15:0] acmd41_left;
initial if (!$value$plusargs("sd_acmd41_busy=%d", acmd41_busy_cfg)) acmd41_busy_cfg = 0;

always @(posedge clk_50) begin

   // free running counter"""
    assert old in v; v = v.replace(old, new, 1)
    old = """   ST_RESET: begin
      dc <= 0;"""
    new = """   ST_RESET: begin
      dc <= 0;
      acmd41_left <= acmd41_busy_cfg[15:0];"""
    assert old in v; v = v.replace(old, new, 1)
    open(path, "w").write(v)

vdir = os.path.join(os.path.dirname(__import__("litesdcard.emulator", fromlist=["x"]).__file__), "verilog")
for f in ("sd_common.v", "sd_link.v", "sd_phy.v", "sd_params.vh", "sd_const.vh"):
    shutil.copy(os.path.join(vdir, f), out)
_patch_link(os.path.join(out, "sd_link.v"))
