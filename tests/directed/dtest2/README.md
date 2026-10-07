# dtest2 directed tests

69 prebuilt binaries (`.bin`, loaded at 0x80000000) and the 61 `.S` sources kept with them.
Some binaries are variants of one source built with different defines (e.g. `m2_HI` / `m2_LO`),
so the `.bin` files are the test inputs. Self-checking (x20 == 0): branch_misalign, mepc_rvc,
int_epc_rvc, cillegal_epc, mret_misalign4, mmio_store_hold, sret_to_user, sret_user_fault.
The rest only run to completion (NOCHECK).
