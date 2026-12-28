// SPDX-License-Identifier: GPL-2.0
/*
 * c1mbx - the C1C2 mailbox to the secure core, as /dev/c1mbx (see c1mbx_ioctl.h).
 *
 * Hardware (C1C2 on Concordia-2, application side):
 *   registers  0x2000_6000, map as in mbx_v2.h
 *   window     0x8500_0000, the part of this zone's memory the secure core may address;
 *              inside the 32 MB the device tree reserves no-map, not cached by this core
 *   interrupt  PLIC source 9, level: high while a response waits for RESP_ACK
 * There is no device-tree node for the mailbox, so the addresses are fixed here and the
 * interrupt is mapped through the PLIC's domain, as c2eth does for the NIC.
 *
 * The response registers are read and RESP_ACK is written in the interrupt handler; the
 * output bytes stay in the window until the file that owns the request collects them, and
 * no other request is started before that.
 *
 * The token keeps a small number of sessions (two) and a program that dies never closes
 * its own. So the driver notes which sessions each open file has opened (the answers to
 * MBX2_OPEN_SESSION and MBX2_CLOSE_SESSION that pass through it) and closes what is left
 * when the file is closed.
 *
 * Programs that map the mailbox through /dev/mem (the tools of sw/linux before this driver)
 * must not run while a program uses this device: nothing keeps the two apart.
 */
#include <linux/module.h>
#include <linux/miscdevice.h>
#include <linux/fs.h>
#include <linux/io.h>
#include <linux/interrupt.h>
#include <linux/irqdomain.h>
#include <linux/of.h>
#include <linux/poll.h>
#include <linux/wait.h>
#include <linux/delay.h>
#include <linux/uaccess.h>
#include <linux/ktime.h>
#include <linux/slab.h>
#include "c1mbx_ioctl.h"

#define DRV_NAME	"c1mbx"
#define MBX_PHYS	0x20006000ul
#define WIN_PHYS	0x85000000ul
#define WIN_SIZE	0x8000ul
#define MBX_IRQ_HW	9

#define R_CSR_NS	0x00
#define R_CMD		0x04
#define R_PARAM_ADDR	0x08
#define R_PARAM_LEN	0x0c
#define R_TX_ADDR	0x10
#define R_TX_LEN	0x14
#define R_RX_ADDR	0x18
#define R_RX_LEN	0x1c
#define R_ARG0		0x20
#define R_CSR_S		0x30
#define R_OUTPUT_LEN	0x34
#define R_RV		0x38
#define NS_VALID	BIT(0)
#define NS_READY	BIT(1)
#define NS_RESP_ACK	BIT(3)
#define S_DONE		BIT(0)
#define S_ERROR		BIT(1)

#define MBX2_ABI		2u		/* mbx_v2.h: parameter block = abi, cmd, session, mech, ... */
#define MBX2_OPEN_SESSION  0x1001u	/* answer: the session handle in ARG0 */
#define MBX2_CLOSE_SESSION 0x1004u
#define MAX_SESS	8

struct c1mbx_file {
	u32 sess[MAX_SESS];		/* token sessions this file has open, 0 = free place */
};

#define OFF_PARAM	0x0000u
#define OFF_TX		0x1000u
#define OFF_RX		0x3000u

static void __iomem *regs;
static u8 *win;				/* the window is memory: plain accesses */
static int irq;
static DEFINE_SPINLOCK(lock);
static DECLARE_WAIT_QUEUE_HEAD(wq);
static struct file *owner;		/* the file whose request is in the mailbox or not yet collected */
static bool done;			/* ... and its answer is in resp */
static u32 cur_cmd, cur_sess;		/* that request's command and the session in its parameter block */
static struct { u32 rv, out_len, arg[3], status; } resp;
static unsigned long n_req, n_irq, n_stale, n_closed;	/* n_closed: sessions closed for programs that did not */
module_param(n_closed, ulong, 0444);
module_param(n_req, ulong, 0444);
module_param(n_irq, ulong, 0444);
module_param(n_stale, ulong, 0444);

static irqreturn_t c1mbx_isr(int i, void *dev)
{
	u32 s = readl(regs + R_CSR_S);

	if (!(s & (S_DONE | S_ERROR)))
		return IRQ_NONE;
	spin_lock(&lock);
	if (owner && !done) {
		resp.status = s;
		resp.rv = readl(regs + R_RV);
		resp.out_len = readl(regs + R_OUTPUT_LEN);
		resp.arg[0] = readl(regs + R_ARG0);
		resp.arg[1] = readl(regs + R_ARG0 + 4);
		resp.arg[2] = readl(regs + R_ARG0 + 8);
		done = true;
		n_irq++;
	} else {
		n_stale++;		/* a response nobody here asked for (left by a /dev/mem user) */
	}
	writel(NS_RESP_ACK, regs + R_CSR_NS);
	spin_unlock(&lock);
	wake_up_all(&wq);
	return IRQ_HANDLED;
}

/* the mailbox is the caller's and the parameter block and input are in the window: go */
static int c1mbx_start(u32 cmd, u32 plen, u32 txlen, u32 rxlen)
{
	int i;

	for (i = 0; !(readl(regs + R_CSR_NS) & NS_READY); i++) {
		if (i == 1000)		/* a second: the secure core is not serving the mailbox */
			return -EIO;
		usleep_range(900, 1100);
	}
	cur_cmd = cmd;
	cur_sess = plen >= 12 ? *(u32 *)(win + OFF_PARAM + 8) : 0;
	writel(cmd, regs + R_CMD);
	writel(WIN_PHYS + OFF_PARAM, regs + R_PARAM_ADDR);
	writel(plen, regs + R_PARAM_LEN);
	writel(WIN_PHYS + OFF_TX, regs + R_TX_ADDR);
	writel(txlen, regs + R_TX_LEN);
	writel(WIN_PHYS + OFF_RX, regs + R_RX_ADDR);
	writel(rxlen, regs + R_RX_LEN);
	n_req++;
	writel(NS_VALID, regs + R_CSR_NS);
	return 0;
}

static void c1mbx_free(void)
{
	spin_lock_irq(&lock);
	owner = NULL;
	spin_unlock_irq(&lock);
	wake_up_all(&wq);
}

/* the answer to the owner's request is in resp: note a session opened or closed */
static void c1mbx_account(struct c1mbx_file *p)
{
	int i;

	if (resp.rv || (resp.status & S_ERROR))
		return;
	if (cur_cmd == MBX2_OPEN_SESSION && resp.arg[0]) {
		for (i = 0; i < MAX_SESS; i++)
			if (!p->sess[i]) {
				p->sess[i] = resp.arg[0];
				break;
			}
	} else if (cur_cmd == MBX2_CLOSE_SESSION) {
		for (i = 0; i < MAX_SESS; i++)
			if (p->sess[i] == cur_sess)
				p->sess[i] = 0;
	}
}

static int c1mbx_submit(struct file *f, const struct c1mbx_call *c)
{
	int ret;

	if (c->plen > C1MBX_PARAM_MAX || c->txlen > C1MBX_BUF_MAX || c->rxlen > C1MBX_BUF_MAX ||
	    c->rx2len > C1MBX_BUF_MAX - c->rxlen)
		return -EINVAL;
	for (;;) {			/* one request at a time, whoever it belongs to */
		ret = wait_event_interruptible(wq, !owner || owner == f);
		if (ret)
			return ret;
		spin_lock_irq(&lock);
		if (owner == f) {	/* this file has not collected its last one */
			spin_unlock_irq(&lock);
			return -EBUSY;
		}
		if (!owner) {
			owner = f;
			done = false;
			spin_unlock_irq(&lock);
			break;
		}
		spin_unlock_irq(&lock);
	}
	ret = -EFAULT;
	if (c->plen && copy_from_user(win + OFF_PARAM, u64_to_user_ptr(c->param), c->plen))
		goto drop;
	if (c->txlen && copy_from_user(win + OFF_TX, u64_to_user_ptr(c->tx), c->txlen))
		goto drop;
	ret = c1mbx_start(c->cmd, c->plen, c->txlen, c->rxlen + c->rx2len);
	if (!ret)
		return 0;
drop:
	c1mbx_free();
	return ret;
}

static bool mine_done(struct file *f)
{
	return owner == f && done;	/* read without the lock: both only change to true together under it */
}

static int c1mbx_collect(struct file *f, struct c1mbx_call *c)
{
	u32 n, n1;
	int ret = 0;

	if (owner != f)
		return -ENOENT;		/* nothing submitted */
	if (c->timeout_us == C1MBX_FOREVER)
		ret = wait_event_interruptible(wq, mine_done(f));
	else if (c->timeout_us && !mine_done(f))
		ret = wait_event_interruptible_hrtimeout(wq, mine_done(f), ns_to_ktime((u64)c->timeout_us * 1000));
	if (ret == -ERESTARTSYS)
		return ret;
	if (!mine_done(f))
		return -EAGAIN;
	c->rv = resp.rv;
	c->out_len = resp.out_len;
	c->arg[0] = resp.arg[0];
	c->arg[1] = resp.arg[1];
	c->arg[2] = resp.arg[2];
	c->status = resp.status;
	ret = 0;
	n = resp.out_len;
	if (resp.rv == 0 && !(resp.status & S_ERROR) && n) {
		if (n > C1MBX_BUF_MAX)
			n = C1MBX_BUF_MAX;
		n1 = min(n, c->rxlen);
		if (n1 && c->rx && copy_to_user(u64_to_user_ptr(c->rx), win + OFF_RX, n1))
			ret = -EFAULT;
		n = min(n - n1, c->rx2len);
		if (n && c->rx2 && copy_to_user(u64_to_user_ptr(c->rx2), win + OFF_RX + c->rxlen, n))
			ret = -EFAULT;
	}
	c1mbx_account(f->private_data);
	c1mbx_free();			/* the request is over, also when the caller's buffer was bad */
	return ret;
}

static long c1mbx_ioctl(struct file *f, unsigned int cmd, unsigned long arg)
{
	struct c1mbx_call c;
	int ret;

	if (cmd != C1MBX_CALL && cmd != C1MBX_SUBMIT && cmd != C1MBX_COLLECT)
		return -ENOTTY;
	if (copy_from_user(&c, (void __user *)arg, sizeof(c)))
		return -EFAULT;
	if (cmd != C1MBX_COLLECT) {
		ret = c1mbx_submit(f, &c);
		if (ret || cmd == C1MBX_SUBMIT)
			return ret;
		c.timeout_us = C1MBX_FOREVER;
	}
	ret = c1mbx_collect(f, &c);
	if (ret == -ERESTARTSYS && cmd == C1MBX_CALL)
		ret = -EINTR;		/* not restarted by the kernel: that would submit the request again */
	if (ret)
		return ret;		/* interrupted: the request stays this file's, COLLECT takes it later */
	return copy_to_user((void __user *)arg, &c, sizeof(c)) ? -EFAULT : 0;
}

static __poll_t c1mbx_poll(struct file *f, poll_table *pt)
{
	poll_wait(f, &wq, pt);
	return mine_done(f) ? EPOLLIN | EPOLLRDNORM : 0;
}

/* a file closed with its request still with the token: the token finishes it (it cannot be
 * taken back), then the mailbox is free for the next file */
static int c1mbx_release(struct inode *ino, struct file *f)
{
	struct c1mbx_file *p = f->private_data;
	u32 *pb = (u32 *)(win + OFF_PARAM);
	int i;

	if (owner == f) {
		if (!wait_event_timeout(wq, mine_done(f), 60 * HZ))
			pr_warn(DRV_NAME ": a request was still unanswered after 60 s when its file closed\n");
		else
			c1mbx_account(p);
		c1mbx_free();
	}
	/* close the token sessions the program left open */
	for (i = 0; i < MAX_SESS; i++) {
		if (!p->sess[i])
			continue;
		for (;;) {
			wait_event(wq, !owner);
			spin_lock_irq(&lock);
			if (!owner) {
				owner = f;
				done = false;
				spin_unlock_irq(&lock);
				break;
			}
			spin_unlock_irq(&lock);
		}
		pb[0] = MBX2_ABI;
		pb[1] = MBX2_CLOSE_SESSION;
		pb[2] = p->sess[i];
		pb[3] = 0;
		if (c1mbx_start(MBX2_CLOSE_SESSION, 16, 0, 0) || !wait_event_timeout(wq, mine_done(f), 10 * HZ) ||
		    resp.rv || (resp.status & S_ERROR))
			pr_warn(DRV_NAME ": could not close token session %08x of a closed file\n", p->sess[i]);
		else
			n_closed++;
		c1mbx_free();
	}
	kfree(p);
	return 0;
}

static int c1mbx_open(struct inode *ino, struct file *f)
{
	f->private_data = kzalloc(sizeof(struct c1mbx_file), GFP_KERNEL);
	return f->private_data ? 0 : -ENOMEM;
}

static const struct file_operations c1mbx_fops = {
	.owner = THIS_MODULE,
	.open = c1mbx_open,
	.unlocked_ioctl = c1mbx_ioctl,
	.poll = c1mbx_poll,
	.release = c1mbx_release,
	.llseek = noop_llseek,
};

static struct miscdevice c1mbx_dev = {
	.minor = MISC_DYNAMIC_MINOR,
	.name = DRV_NAME,
	.fops = &c1mbx_fops,
	.mode = 0600,
};

/* PLIC source 9 -> Linux irq, through the PLIC's domain (no node of our own) */
static int c1mbx_map_irq(void)
{
	static const char * const compat[] = { "sifive,plic-1.0.0", "riscv,plic0" };
	struct irq_fwspec fw = { .param_count = 1, .param = { MBX_IRQ_HW } };
	struct device_node *np = NULL;
	int i, n;

	for (i = 0; i < ARRAY_SIZE(compat) && !np; i++)
		np = of_find_compatible_node(NULL, NULL, compat[i]);
	if (!np)
		return -ENODEV;
	fw.fwnode = of_fwnode_handle(np);
	n = irq_create_fwspec_mapping(&fw);
	of_node_put(np);
	return n > 0 ? n : -ENXIO;
}

static int __init c1mbx_init(void)
{
	int ret;

	regs = ioremap(MBX_PHYS, 0x1000);
	win = (u8 __force *)ioremap(WIN_PHYS, WIN_SIZE);
	ret = -ENOMEM;
	if (!regs || !win)
		goto unmap;
	ret = c1mbx_map_irq();
	if (ret < 0) {
		pr_err(DRV_NAME ": cannot map PLIC source %d: %d\n", MBX_IRQ_HW, ret);
		goto unmap;
	}
	irq = ret;
	ret = request_irq(irq, c1mbx_isr, 0, DRV_NAME, &c1mbx_dev);
	if (ret)
		goto unmap;
	ret = misc_register(&c1mbx_dev);
	if (ret) {
		free_irq(irq, &c1mbx_dev);
		goto unmap;
	}
	pr_info(DRV_NAME ": mailbox at 0x%lx, window 0x%lx, PLIC source %d -> irq %d, /dev/" DRV_NAME "\n",
		MBX_PHYS, WIN_PHYS, MBX_IRQ_HW, irq);
	return 0;
unmap:
	if (regs)
		iounmap(regs);
	if (win)
		iounmap((void __iomem __force *)win);
	return ret;
}

static void __exit c1mbx_exit(void)
{
	misc_deregister(&c1mbx_dev);
	free_irq(irq, &c1mbx_dev);
	iounmap(regs);
	iounmap((void __iomem __force *)win);
}

module_init(c1mbx_init);
module_exit(c1mbx_exit);
MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("C1C2 mailbox to the secure core (PKCS#11 token)");
