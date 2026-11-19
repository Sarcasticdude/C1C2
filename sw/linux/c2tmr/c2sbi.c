// SPDX-License-Identifier: GPL-2.0
/*
 * c2sbi.c -- does sbi_set_timer(now + d) raise sip.STIP after d, or after ~1 s?
 *
 * With interrupts off, for each delay d: read time, sbi_set_timer(t0 + d), then poll
 * sip until STIP (bit 5) appears (2 s limit) and record when. Also records whether
 * STIP was already set right after the ecall (a compare already in the past).
 * Afterwards re-arms the timer just ahead so Linux's own clockevent recovers.
 * Unloads itself (insmod returns -EAGAIN on purpose).
 */
#include <linux/module.h>
#include <linux/irqflags.h>
#include <linux/delay.h>
#include <asm/sbi.h>
#include <asm/csr.h>
#include <asm/timex.h>

extern unsigned long riscv_timebase;

#define STIP (1UL << 5)

static const u32 delay_us[] = { 1000, 1000, 10000, 100000, 500000, 1000 };

static int __init c2sbi_init(void)
{
	u64 tb = riscv_timebase;
	unsigned long flags, sie, sstatus;
	int i;

	local_irq_save(flags);
	sie = csr_read(CSR_IE);
	sstatus = csr_read(CSR_STATUS);
	local_irq_restore(flags);
	pr_info("c2sbi: timebase %llu, sie 0x%lx, sstatus 0x%lx, sip now 0x%lx\n",
		tb, sie, sstatus, csr_read(CSR_IP));

	for (i = 0; i < ARRAY_SIZE(delay_us); i++) {
		u64 want = (u64)delay_us[i] * tb / 1000000;
		u64 t0, t1, tset, limit, tseen = 0;
		unsigned long ip_after;

		local_irq_save(flags);
		t0 = get_cycles();
		sbi_set_timer(t0 + want);
		t1 = get_cycles();
		ip_after = csr_read(CSR_IP);
		tset = t1 - t0;
		limit = t1 + 2 * tb;
		while (get_cycles() < limit) {
			if (csr_read(CSR_IP) & STIP) {
				tseen = get_cycles();
				break;
			}
		}
		/* hand the timer back to Linux: fire right away, its handler reprograms */
		sbi_set_timer(get_cycles() + tb / 10000);
		local_irq_restore(flags);

		if (tseen)
			pr_info("c2sbi: asked %7u us: ecall %llu ticks, STIP %s after ecall, "
				"STIP seen after %lld us (%lld us late)\n",
				delay_us[i], tset, (ip_after & STIP) ? "SET" : "clear",
				(s64)(tseen - t0) * 1000000 / (s64)tb,
				((s64)(tseen - t0) - (s64)want) * 1000000 / (s64)tb);
		else
			pr_info("c2sbi: asked %7u us: ecall %llu ticks, STIP %s after ecall, "
				"STIP NOT seen within 2 s\n",
				delay_us[i], tset, (ip_after & STIP) ? "SET" : "clear");
		mdelay(20);
	}
	return -EAGAIN;
}

module_init(c2sbi_init);
MODULE_LICENSE("GPL");
