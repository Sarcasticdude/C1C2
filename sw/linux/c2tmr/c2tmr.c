// SPDX-License-Identifier: GPL-2.0
/*
 * c2tmr.c -- when does the C2 timer interrupt really fire?
 *
 * Arms an hrtimer for a list of delays, one after another, and records the time CSR
 * (= CLINT mtime) when each was armed and when the callback ran. Prints a table and
 * unloads itself (insmod returns -EAGAIN on purpose, so no rmmod is needed).
 *
 * If the CLINT compare is broken so that it only matches on 2^24-tick boundaries,
 * every "fire & 0xffffff" will be small and "late" will be up to 16.7M ticks (1 s).
 * A healthy timer shows late within a few hundred us.
 */
#include <linux/module.h>
#include <linux/hrtimer.h>
#include <linux/completion.h>
#include <linux/ktime.h>
#include <asm/timex.h>

extern unsigned long riscv_timebase;

static const u32 delay_us[] = { 4000, 4000, 4000, 1000, 10000, 50000, 100000, 300000, 700000, 4000, 4000, 4000 };
#define N ARRAY_SIZE(delay_us)

static struct hrtimer tm;
static DECLARE_COMPLETION(done);
static u64 t_arm[N], t_fire[N];
static int idx;

static enum hrtimer_restart cb(struct hrtimer *t)
{
	u64 now = get_cycles();

	t_fire[idx] = now;
	if (++idx >= N) {
		complete(&done);
		return HRTIMER_NORESTART;
	}
	t_arm[idx] = get_cycles();
	hrtimer_forward_now(t, ns_to_ktime((u64)delay_us[idx] * 1000));
	return HRTIMER_RESTART;
}

static int __init c2tmr_init(void)
{
	u64 tb = riscv_timebase;
	int i;

	pr_info("c2tmr: timebase %llu Hz, hrtimer resolution %u ns\n", tb, hrtimer_resolution);
	hrtimer_init(&tm, CLOCK_MONOTONIC, HRTIMER_MODE_REL);
	tm.function = cb;
	idx = 0;
	t_arm[0] = get_cycles();
	hrtimer_start(&tm, ns_to_ktime((u64)delay_us[0] * 1000), HRTIMER_MODE_REL);

	if (!wait_for_completion_timeout(&done, 60 * HZ)) {
		hrtimer_cancel(&tm);
		pr_info("c2tmr: only %d of %zu fired within 60 s (by jiffies)\n", idx, N);
	}

	pr_info("c2tmr:  #  asked_us    arm_tick          fire_tick         late_us   fire&0xffffff\n");
	for (i = 0; i < idx; i++) {
		u64 want = (u64)delay_us[i] * tb / 1000000;
		s64 late = (s64)(t_fire[i] - t_arm[i]) - (s64)want;
		s64 late_us = late * 1000000 / (s64)tb;

		pr_info("c2tmr: %2d %8u  %016llx  %016llx  %9lld   %8llu\n", i, delay_us[i],
			t_arm[i], t_fire[i], late_us, t_fire[i] & 0xffffff);
	}
	return -EAGAIN;		/* done: do not stay loaded */
}

module_init(c2tmr_init);
MODULE_LICENSE("GPL");
