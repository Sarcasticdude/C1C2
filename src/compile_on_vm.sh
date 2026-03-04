#!/bin/bash
source /home/icdesign/syn_test/synrc.sh
cd /home/icdesign/Concordia-2/Concordia-2/src
echo "PWD=$(pwd)" > compile_log.txt
echo "VCS=$(which vcs 2>&1)" >> compile_log.txt
echo "FILELIST_EXISTS=$(test -f filelist.f && echo YES || echo NO)" >> compile_log.txt
rm -rf csrc simv.daidir simv
vcs -full64 -sverilog -f filelist.f tb/SimJTAG.cc tb/remote_bitbang.cc +define+JTAG -cc g++ -CFLAGS "-std=c++11 -Itb" -debug_all -debug_pp -debug_access+all+xrw -kdb +vcs+lic+wait -cm line+cond+fsm -o simv -top tb_top 2>&1 | tee -a compile_log.txt
echo "EXIT_CODE=$?" >> compile_log.txt
