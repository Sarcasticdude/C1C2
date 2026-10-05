# Verilator filelist for BOOT-ROM simulation.
#
# Same sources as filelist_ver.f, but the core resets to 0xfffff000 (boot ROM base)
# instead of 0x80000000, so the reset-vector -> boot ROM -> IF/ID path is
# exercised the way silicon does it. See data_path.sv PC_inst.
#
# Put real boot code in soc/core/rom.mem first -- the checked-in file is a
# 5-instruction atomics probe, not a bootloader.
#
# Run from src/:
#   verilator --binary -sv --timing -f verilator_bootrom.f --top-module tb_mig_top

-f filelist_ver.f

+define+BOOT_FROM_ROM

# SD card model (sim only). Guarded by `ifdef SD_MODEL in tb_mig_top.sv so no
# other filelist needs this file. Lets stage 0 be exercised past CMD0.
+define+SD_MODEL
tb/sd_card_spi_model.sv
