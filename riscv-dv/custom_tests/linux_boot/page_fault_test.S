# Test A5: Page faults (causes 12, 13, 15)
# Verifies: Sv39 page table walk, load page fault (13), store page fault (15).
# Also tests exception delegation of page faults to S-mode.
#
# Memory layout:
#   IMEM: 0x80000000 - 0x8001FFFF (256KB)
#   DMEM: 0x80020000 - 0x8005FFFF (256KB)
#   Page tables go in .data (DMEM range, 4KB aligned)
#
# Sv39 virtual address: [38:30]=VPN[2], [29:21]=VPN[1], [20:12]=VPN[0], [11:0]=offset
# We use a gigapage (1GB) mapping: VPN[2] index directly maps to physical gigapage
#   VPN[2]=2 for VA 0x80000000 -> maps to PA 0x80000000 (identity map)
#   VPN[2]=3 for VA 0xC0000000 -> UNMAPPED (causes page fault)
#
# PTE format: [53:10]=PPN, [7]=D, [6]=A, [5]=G, [4]=U, [3]=X, [2]=W, [1]=R, [0]=V
#
.globl _start
.section .text
.option norvc

_start:
    csrr t0, mhartid
    bnez t0, fail

    # Set up M-mode trap vector
    la   t0, mtvec_handler
    csrw mtvec, t0

    # Disable all interrupts
    csrw mie, zero

    # Configure PMP to allow full access for S/U modes
    li   t0, -1
    srli t0, t0, 1
    csrw pmpaddr0, t0
    li   t0, 0x1F            # A=NAPOT, XWR=111
    csrw pmpcfg0, t0

    # Delegate page faults (causes 12, 13, 15) and U-mode ecall (8) to S-mode
    li   t0, (1 << 12) | (1 << 13) | (1 << 15) | (1 << 8)
    csrw medeleg, t0

    # ========================================
    # Build Sv39 L2 page table (gigapages)
    # ========================================
    # Root page table at page_table_root (in .data, 4KB aligned)
    # Index for VA 0x80000000: VPN[2] = (0x80000000 >> 30) & 0x1FF = 2
    la   t0, page_table_root

    # Build PTE for gigapage identity map: PA 0x80000000
    # PPN = PA >> 12 = 0x80000
    # PTE = (PPN << 10) | D(7) | A(6) | G(5) | U(4) | X(3) | W(2) | R(1) | V(0)
    # flags = 0xFF (all permissions, including U bit for U-mode access)
    li   t1, 2               # VPN[2] index
    slli t1, t1, 3           # byte offset = index * 8
    add  t2, t0, t1          # address of PTE entry

    # PPN for 0x80000000: 0x80000
    # PTE = (0x80000 << 10) | 0xFF = 0x200000FF
    li   t3, 0x200000FF
    sd   t3, 0(t2)

    # VPN[2]=3 (VA 0xC0000000) is left as 0 -> unmapped -> page fault

    # ========================================
    # Set SATP register
    # ========================================
    # SATP: [63:60]=Mode(8=Sv39), [59:44]=ASID(0), [43:0]=PPN of root table
    la   t0, page_table_root
    srli t0, t0, 12          # PPN of root page table
    li   t1, 8               # Sv39 mode
    slli t1, t1, 60
    or   t0, t0, t1
    csrw satp, t0

    # Flush TLB
    sfence.vma

    # ========================================
    # Enter S-mode
    # ========================================
    # Set up S-mode trap vector (from M-mode, we can write stvec)
    la   t0, stvec_handler
    csrw stvec, t0

    # Set MPP=S(01), MPIE=1
    li   t0, 0x0880
    csrw mstatus, t0

    la   t0, s_mode_entry
    csrw mepc, t0

    mret

s_mode_entry:
    # Now in S-mode with Sv39 active
    # Identity mapping covers VA 0x80000000 - 0xBFFFFFFF

    # Test 1: Valid load (should succeed via identity map)
    la   t0, test_data
    ld   a0, 0(t0)           # Should succeed: 0xDEADBEEFCAFEBABE

    # Verify we got the right data
    li   t1, 0xCAFEBABE
    # Check lower 32 bits
    slli t2, a0, 32
    srli t2, t2, 32
    bne  t2, t1, s_fail

    # Test 2: Load from unmapped VA -> should cause load page fault (cause 13)
    li   t0, 0xC0000000      # VPN[2]=3, not in page table
    ld   a1, 0(t0)           # TRAP: cause 13

    # After handler returns (skips the faulting load):

    # Test 3: Store to unmapped VA -> should cause store page fault (cause 15)
    li   t0, 0xC0001000
    sd   a0, 0(t0)           # TRAP: cause 15

    # After handler returns:

    # All tests passed - terminate
    # From S-mode, ecall goes to M-mode (cause 9, not delegated)
    ecall

    j    s_fail

.align 4
stvec_handler:
    # S-mode trap handler for delegated page faults
    csrr s0, scause

    # Check for load page fault (cause 13)
    li   s1, 13
    beq  s0, s1, handle_load_pf

    # Check for store page fault (cause 15)
    li   s1, 15
    beq  s0, s1, handle_store_pf

    # Check for instruction page fault (cause 12)
    li   s1, 12
    beq  s0, s1, handle_instr_pf

    # Check for U-mode ecall (cause 8, delegated)
    li   s1, 8
    beq  s0, s1, handle_uecall

    # Unexpected exception
    j    s_fail

handle_load_pf:
    # Verify stval == 0xC0000000 (faulting VA)
    csrr s1, stval
    li   s2, 0xC0000000
    bne  s1, s2, s_fail

    # Increment page fault counter
    la   s3, pf_count
    lw   s4, 0(s3)
    addi s4, s4, 1
    sw   s4, 0(s3)

    # Skip the faulting load (advance sepc by 4)
    csrr s1, sepc
    addi s1, s1, 4
    csrw sepc, s1
    sret

handle_store_pf:
    # Verify stval == 0xC0001000 (faulting VA)
    csrr s1, stval
    li   s2, 0xC0001000
    bne  s1, s2, s_fail

    # Increment counter
    la   s3, pf_count
    lw   s4, 0(s3)
    addi s4, s4, 1
    sw   s4, 0(s3)

    # Skip the faulting store
    csrr s1, sepc
    addi s1, s1, 4
    csrw sepc, s1
    sret

handle_instr_pf:
    # Skip the faulting fetch
    csrr s1, sepc
    addi s1, s1, 4
    csrw sepc, s1
    sret

handle_uecall:
    # U-mode ecall delegated to S-mode
    csrr s1, sepc
    addi s1, s1, 4
    csrw sepc, s1
    sret

s_fail:
    j    s_fail

.align 4
mtvec_handler:
    # M-mode handler for non-delegated traps
    csrr s0, mcause

    # Cause 9 (S-mode ecall) -> terminate
    li   s1, 9
    beq  s0, s1, m_terminate

    # Cause 11 (M-mode ecall) -> terminate
    li   s1, 11
    beq  s0, s1, do_terminate

    # Page faults should NOT reach M-mode (they're delegated)
    li   s1, 13
    beq  s0, s1, fail
    li   s1, 15
    beq  s0, s1, fail

    j    fail

m_terminate:
    # Return to M-mode and ecall to terminate
    li   s0, 0x1800          # MPP=M(11)
    csrs mstatus, s0
    la   s0, final_ecall
    csrw mepc, s0
    mret

final_ecall:
    ecall                    # cause 11 -> terminates sim

do_terminate:
    j    halt

fail:
    j    fail

halt:
    j    halt

.section .data
.align 12                    # 4KB aligned for page table
page_table_root:
    .space 4096              # L2 page table (512 entries x 8 bytes)

.align 3
test_data:
    .dword 0xDEADBEEFCAFEBABE

.align 2
pf_count:
    .word 0

.align 6
tohost:      .dword 0
fromhost:    .dword 0
