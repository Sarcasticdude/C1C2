
.section .text
.globl _start

# ==============================================================================
# M-MODE SETUP (Physical Address: 0x80000000)
# ==============================================================================
_start:
    # --------------------------------------------------------------------------
    # 1. Write the Page Table Entry (PTE)
    #    Target: Map Virtual 0x40000000 -> Physical 0x80000000[cite: 1, 8].
    #    The Page Table is now located at the start of DMEM: 0x80008000.
    # --------------------------------------------------------------------------
    li      t0, 0x80008000          # Page Table Base (New Physical DMEM Start)
    
    # Calculate PTE:
    # PPN = 0x80000 (Physical 0x80000000 >> 12)
    # Flags (DAGU_XWRV) = 0xCF (Dirty, Accessed, Exec, Write, Read, Valid)[cite: 4].
    # PTE Construction: (0x80000 << 10) | 0xCF = 0x200000CF[cite: 4].
    li      t1, 0x200000CF
    
    # Store PTE at Offset 8:
    # Virtual Address 0x40000000 has VPN[1] = 1. 
    # In Sv39, each PTE is 8 bytes, so VPN[1] index 1 is at offset 8.
    # Resulting Physical Location: 0x80008008.
    sd      t1, 8(t0)

    # --------------------------------------------------------------------------
    # 2. Setup CSRs (Control and Status Registers)
    # --------------------------------------------------------------------------
    # PMP (Physical Memory Protection): Allow S-mode full access to memory.
    li      t0, -1
    csrw    pmpaddr0, t0
    
    li      t0, 0x1F                # NAPOT mode, Permissions: R/W/X[cite: 5].
    csrw    pmpcfg0, t0

    # SATP (Supervisor Address Translation and Protection):
    # Mode = SV39 (Value 8 in top 4 bits for 64-bit)
    # PPN = 0x80008 (Page Table Base 0x80008000 >> 12)
    # Value = 0x8000000000080008
    li      t2, 0x8000000000080008
    csrw    satp, t2
    
    # sfence.vma (Note: Skipped per previous requirement)[cite: 6].

    # --------------------------------------------------------------------------
    # 3. Transition to S-Mode (Virtual Address Space)
    # --------------------------------------------------------------------------
    # mstatus: Set MPP (Machine Previous Privilege) to 01 for Supervisor mode.
    li      t0, 0x800
    csrw    mstatus, t0

    # mepc: Calculate the VIRTUAL address of the 'payload' label.
    # Physical IMEM Start = 0x80000000.
    # Virtual Mapping Start = 0x40000000[cite: 8].
    # Formula: Target_VA = (payload_phys - 0x80000000) + 0x40000000.
    
    la      t0, payload             # Get physical address of payload
    li      t1, 0x80000000
    sub     t0, t0, t1              # t0 = Offset from physical base
 
    li      t1, 0x40000000          # Virtual Base[cite: 8].
    add     t0, t0, t1              # t0 = Correct Virtual Address
    csrw    mepc, t0

    # Switch to S-mode at the calculated virtual address
    mret

# ==============================================================================
# S-MODE PAYLOAD (Running at Virtual ~0x400000xx)
# ==============================================================================
payload:
    # We are now executing in Virtual Space.
    # To perform Data I/O, we target the new DMEM virtual range.
    # Physical DMEM: 0x80008000 -> Virtual DMEM: 0x40008000.
    
    # We use an offset of +0x100 from the start of DMEM to avoid the PTE.
    # Virtual Target: 0x40008100 (Maps to Physical: 0x80008100).
    
    lui     x10, 0x40008            # Load Virtual DMEM base upper bits
    addi    x10, x10, 0x100         # Add offset: x10 = 0x40008100

    # --- Data Logic ---
    # Read from Physical 0x80008108[cite: 11].
    ld      x12, 8(x10)             

    li      t0, 0xAA
    # Write 0xAA to Physical 0x80008108
    sb      t0, 8(x10)              

    li      t1, 0x1234
    # Write 0x1234 to Physical 0x8000810A
    sh      t1, 10(x10)             

    li      t2, 0x55
    # Write 0x55 to Physical 0x8000810E[cite: 12].
    sb      t2, 14(x10)             
    
    # Verify reads
    ld      x11, 8(x10)             
    ld      x9, 0(x10)              

loop:
    j       loop


