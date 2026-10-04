Concordia-2 riscv-dv test generation with VCS (13 riscv-dv tests x 100 programs; riscv_csr_test is generated
on the main machine, it needs no simulator).

  cd riscv-dv-vcs-gen
  ./gen_vcs_all.sh

Needs only `vcs` on PATH (UVM 1.2 via -ntb_opts uvm-1.2). Output: out_vcs/<test>/asm_test/*.S and the
archive out_vcs_asm.tgz to bring back. Each test prints "generated=<n> of 100".
Source: the repo's riscv-dv (target/concordia2), with riscv-dv/test/ restored from commit 1f9cac1^.
