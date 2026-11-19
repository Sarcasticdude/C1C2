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
#include <linux/io.h>

extern unsigned long riscv_timebase;

#define STIP (1UL << 5)

/* sbi_set_timer() is not exported to modules in 6.6; sbi_ecall() is. SBI TIME extension, SET_TIMER. */
static void c2_set_timer(u64 t)
{
	sbi_ecall(SBI_EXT_TIME, SBI_EXT_TIME_SET_TIMER, t, 0, 0, 0, 0, 0);
}

static const s32 delay_us[] = { -100000, 0, 1000, 2000000, 3000000 };
static const char * const mode_name[] = { "nothing", "fence iorw", "uncached read" };
static void __iomem *nic;

static int __init c2sbi_init(void)
{
	u64 tb = riscv_timebase;
	unsigned long flags, sie, sstatus;
	int i, m;

	local_irq_save(flags);
	sie = csr_read(CSR_IE);
	sstatus = csr_read(CSR_STATUS);
	local_irq_restore(flags);
	pr_info("c2sbi: timebase %llu, sie 0x%lx, sstatus 0x%lx, sip now 0x%lx\n",
		tb, sie, sstatus, csr_read(CSR_IP));

	nic = ioremap(0x20004000, 0x1000);	/* any uncached MMIO register: NIC ID */
	for (m = 0; m < 1; m++)
	for (i = 0; i < ARRAY_SIZE(delay_us); i++) {
		s64 want = (s64)delay_us[i] * (s64)tb / 1000000;
		u64 t0, t1, tset, limit, tseen = 0;
		unsigned long ip_after;

		local_irq_save(flags);
		t0 = get_cycles();
		c2_set_timer(t0 + want);
		if (m == 1)
			__asm__ volatile ("fence iorw, iorw" ::: "memory");
		else if (m == 2 && nic)
			(void)readl(nic);
		t1 = get_cycles();
		ip_after = csr_read(CSR_IP);
		tset = t1 - t0;
		limit = t1 + 5 * tb;
		while (get_cycles() < limit) {
			if (csr_read(CSR_IP) & STIP) {
				tseen = get_cycles();
				break;
			}
		}
		/* hand the timer back to Linux: fire right away, its handler reprograms */
		c2_set_timer(get_cycles() + tb / 10000);
		local_irq_restore(flags);

		if (tseen)
			pr_info("c2sbi: [%-13s] asked %8d us: ecall %llu ticks, STIP %s after ecall, "
				"STIP seen after %lld us (%lld us late)\n",
				mode_name[m], delay_us[i], tset, (ip_after & STIP) ? "SET" : "clear",
				(s64)(tseen - t0) * 1000000 / (s64)tb,
				((s64)(tseen - t0) - (s64)want) * 1000000 / (s64)tb);
		else
			pr_info("c2sbi: [%-13s] asked %8d us: ecall %llu ticks, STIP %s after ecall, "
				"STIP NOT seen within 5 s\n",
				mode_name[m], delay_us[i], tset, (ip_after & STIP) ? "SET" : "clear");
		msleep(1200);		/* let any late write from the hand-back land before the next run */
	}
	if (nic)
		iounmap(nic);
	return -EAGAIN;
}

module_init(c2sbi_init);
MODULE_LICENSE("GPL");
