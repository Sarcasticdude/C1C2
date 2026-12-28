# Peripheral / MMIO directed tests (docs/APB_PERIPHERAL_MIGRATION_PLAN.md §8.3).
# Sources: the existing riscv-dv/custom_tests/plan_e tests listed in TESTS, plus every
# apb_*.S in this directory. Pass rule (regress.py suite "perif"): gp == 1 at ecall.
CROSS   ?= /opt/riscv/bin/riscv64-unknown-linux-gnu-
RV_ARCH ?= rv64imac_zicsr_zifencei
PLAN_E  := ../../../riscv-dv/custom_tests/plan_e
LDS     := ../../../riscv-dv/scripts/link.ld
CFLAGS  := -march=$(RV_ARCH) -mabi=lp64 -static -mcmodel=medany -nostdlib -nostartfiles \
           -I$(PLAN_E) -I. -T$(LDS)

TESTS := perif_uart_cfg perif_uart2_cfg perif_uart_tx_test perif_gpio_rw perif_gpio_test \
         perif_spi_tx_test perif_spi2_tx_test perif_i2c_cfg perif_ptc_timer \
         st_uart_min st_uart_rb st_uart_2sw st_v_uart_off0 st_v_uart_same refcnt_collide_uart \
         mmio_bus_test mmio_during_irq_test smode_uncached_mmio_test \
         st_plic_min st_plic_rb st_plic_2sw st_plic_pri plic_en_read_repro_test \
         plic_irq_inject_test plic_smode_decode_test st_v_plic_off4 vm_int_plic_during_walk \
         clint_mtime_simple clint_mtime_test clint_mtimecmp_test clint_msip_ipi_test \
         clint_two_stores clint_sw_then_lwu clint_5li_2sw clint_mtime_bne st_v_clint_same \
         test_clint_sd
LOCAL := $(basename $(wildcard apb_*.S))
SB    := $(basename $(wildcard sb_*.S))
# Q8 regression guards (UC_RD_INT_GUARD, F11): deterministic, fast. The sweep variants stay
# out of the suite (make q8).
Q8REG := q8_uart_csr_replay q8_plic_csr_replay q8_exc_replay q8_exc_plic_replay
ALL   := $(TESTS) $(LOCAL) $(SB) $(Q8REG)

# sb_* tests also get <test>.sbi: their scoreboard INTENT, extracted from the ELF
# (docs/PERIPHERAL_VERIFICATION.md §2.1).
all: $(addsuffix .elf,$(ALL)) $(addsuffix .sbi,$(SB))
%.elf: $(PLAN_E)/%.S
	$(CROSS)gcc $(CFLAGS) -o $@ $<
apb_%.elf: apb_%.S apb_common.h $(wildcard *.inc)
	$(CROSS)gcc $(CFLAGS) -o $@ $<
sb_%.elf: sb_%.S apb_common.h sb_intent.h $(wildcard *.inc)
	$(CROSS)gcc $(CFLAGS) -o $@ $<
sb_%.sbi: sb_%.elf ../../../scripts/sb_extract.py
	CROSS=$(CROSS) python3 ../../../scripts/sb_extract.py $< $@
# Q8 investigation tests (docs/apb4_native/Q8_SPECULATIVE_MMIO.md): not in the perif suite.
Q8 := $(basename $(wildcard q8_*.S))
q8: $(addsuffix .elf,$(Q8))
q8_%.elf: q8_%.S
	$(CROSS)gcc $(CFLAGS) -o $@ $<
# PPROT test: needs a +define+CX_APB_PROT_CHECK simulator; not in the perif suite.
prot: prot_umode_check.elf
prot_%.elf: prot_%.S
	$(CROSS)gcc $(CFLAGS) -o $@ $<
list:
	@echo $(ALL)
clean:
	rm -f *.elf *.sbi
.PHONY: all clean list q8 prot
