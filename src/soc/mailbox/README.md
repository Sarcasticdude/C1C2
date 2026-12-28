# Mailbox between the two zones

The only path between the application zone (C2, Linux) and the secure zone
(C1). It carries a command, three pointer/length pairs and a result, never
payload: the secure core reads and writes the buffers the pointers name
itself, through its own master port, and the mailbox checks in hardware that
every pointer lies in the shared window before the secure core is told about
the request.

| File | |
|---|---|
| `rtl/mailbox_pkg.sv` | register offsets, bits, result codes, states |
| `rtl/mailbox_addr_check.sv` | pointer + length inside the shared window, no wrap |
| `rtl/mailbox_fsm.sv` | protocol: idle, check, pending, auto-error, response ready |
| `rtl/mailbox_core.sv` | registers, ownership, violation counter; one register port |
| `rtl/mailbox_axil.sv` | two AXI4-Lite ports (one per zone) onto the core |
| `sva/mailbox_sva.sv` | properties of the core |
| `sva/mailbox_axil_sva.sv` | properties of the two-port wrapper |

The first four `rtl` files and `mailbox_sva.sv` are unchanged from
Concordia_1 `src/mailbox` (commit in `MAILBOX_UPSTREAM_COMMIT`); the Wishbone
wrapper of that tree is not used here.

## Registers (offset in the mailbox window, 32-bit, full-word access only)

| Offset | Name | Written by | |
|---|---|---|---|
| 0x00 | CSR_NS | application | bit0 VALID (submit), bit1 READY (read-only), bit2 ABORT, bit3 RESP_ACK |
| 0x04 | CMD | application | |
| 0x08 / 0x0C | PARAM_ADDR / PARAM_LEN | application | |
| 0x10 / 0x14 | TX_ADDR / TX_LEN | application | input buffer |
| 0x18 / 0x1C | RX_ADDR / RX_LEN | application | output buffer |
| 0x20 0x24 0x28 | ARG0..2 | secure | |
| 0x30 | CSR_S | secure | bit0 DONE, bit1 ERROR |
| 0x34 | OUTPUT_LEN | secure | |
| 0x38 | RV | secure | result code |
| 0x3C | VIOL_CNT | nobody | blocked writes, saturates at 255 |

Both sides may read everything. The application side writes its registers
only while READY; the secure side writes its own only while a request is
pending. A blocked write is answered OKAY, has no effect and is counted in
VIOL_CNT. A write that is not a full aligned word, and a read at an unaligned
address, are answered SLVERR.

## Two ports

Which zone an access comes from is the port it arrives on. One access is
done per cycle; when both ports have one waiting the secure port goes first,
so the application zone can never delay the secure core, and the application
port waits only in cycles in which the secure port is served.

## Checks

    verif/mailbox/run_vcs.sh            # directed testbench, assertions bound in
    verif/mailbox/formal/run_fpv.sh     # VC Formal: core, then wrapper

Simulation: 418 checks and 200,300 pointer-check points against a 64-bit
model. Formal: the 13 properties of the core, for the C1C2 memory map, and 17
of the wrapper with 5 covers, all proven.
