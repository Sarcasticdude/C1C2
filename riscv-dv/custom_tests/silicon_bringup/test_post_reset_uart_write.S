// test_post_reset_uart_write.S — Silicon bring-up smoke #2.
// 2026-06-08: had this test existed earlier we would have caught the
// silicon "core in permanent reset" wedge in seconds, not days.
//
// Goal: as the FIRST instructions after reset, write 'OK\n' to UART1
// TX register (0x20000000 per CLAUDE.md memory map). If on silicon UART
// shows "OK\n", the core ran AND the cache+AXI+MIG+MMIO path is fully
// functional. If silent, we know the core never ran (or MMIO is dead).
//
// This is a UC (uncached) write path test — UART is non-cacheable MMIO.
// Pairs with test_reset_release_timing.S (which uses no memory at all)
// to triangulate: if test_reset_release_timing PASSes but uart_write
// silent, the wedge is in the MMIO path, not in core release.

.section .text
.globl _start
_start:
    li t0, 0x20000000   // UART1 TX (ns16550a THR register)
    li t1, 'O'
    sb t1, 0(t0)
    li t1, 'K'
    sb t1, 0(t0)
    li t1, 10           // '\n'
    sb t1, 0(t0)

    // Mark pass and trap so testbench exits
    li gp, 1
    ecall

.align 2
mtvec_handler:
    j mtvec_handler
