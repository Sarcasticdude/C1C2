#!/bin/bash
cd /mnt/storage/hammad/Concordia-2/src
vcs -full64 -f filelist.f -o simv -top tb_top -l compile.log > /tmp/vcs_build_output.log 2>&1
echo "EXIT_CODE=$?" >> /tmp/vcs_build_output.log
