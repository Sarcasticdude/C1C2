# Concordia-2 verification environment (source this). Every value can be overridden from the caller.
VERIF=${VERIF:-$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)}
REPO=${REPO:-$(cd "$VERIF/.." && pwd)}
export XPACK=${XPACK:-$HOME/tools/xpack/xpack-riscv-none-elf-gcc-14.2.0-3/bin}
export CROSS=${CROSS:-$XPACK/riscv-none-elf-}
export VERILATOR_DIR=${VERILATOR_DIR:-$HOME/tools/verilator/5.028/bin}   # the team's version (5.038 rejects a TB construct)
export SPIKE=${SPIKE:-$HOME/tools/spike-install/bin/spike}
export SAIL=${SAIL:-$VERIF/third_party/sail/bin/sail_riscv_sim}
export MARCH=${MARCH:-rv64imac_zicsr_zifencei}
export MABI=${MABI:-lp64}
export JOBS=${JOBS:-4}                     # parallel simulations (each ~0.2-2 GB)
export SIM_BUILD=${SIM_BUILD:-$REPO/build/sim}   # Verilator models live in $SIM_BUILD/<dir> (gitignored build/)
export SIM_PERF=${SIM_PERF:-obj_dir_vperf} # $SIM_BUILD/<dir>: filelist_ver.f minus trace defines
export SIM_TRACE=${SIM_TRACE:-obj_dir_vtrace} # $SIM_BUILD/<dir>: + tracer/COSIM_TRACE (lock-step trace)
# Spike configured as Concordia-2: RV64IMAC + Zicsr/Zifencei/Zicntr/Zihpm, 8 PMP regions, G=3 (32 B)
export SPIKE_ISA=${SPIKE_ISA:-rv64imac_zicsr_zifencei_zicntr_zihpm}
export SPIKE_OPTS=${SPIKE_OPTS:---pmpregions=8 --pmpgranularity=32}
