// SPDX-License-Identifier: GPL-2.0
/*
 * c2eth.c -- Linux network driver for c2_eth_nic on Concordia-2 (Nexys Video).
 *
 * Out-of-tree module, no device-tree node: the addresses are fixed by the bitstream.
 *   registers  0x2000_4000 (4 KB)
 *   buffers    0x8400_0000 (uncached window, reserved no-map in the DTB)
 *              RX ring 256 x 2 KB at +0x000000, TX ring 256 x 2 KB at +0x100000
 *   interrupt  PLIC source 8, level (only with use_irq=1)
 *
 * Data path: one copy per frame between the skb and the ring slot (the slots are uncached;
 * C2 has no cache maintenance, so the NIC cannot DMA into skbs).
 *   TX: ndo_start_xmit copies the frame into slot TX_TAIL, writes TX_LEN, advances TX_TAIL.
 *   RX: NAPI poll copies slot RX_TAIL..RX_HEAD into new skbs, advances RX_TAIL.
 * NAPI is scheduled by a periodic hrtimer (use_irq=0, default) or by the NIC interrupt.
 *
 * Module parameters:
 *   use_irq=0|1   0: poll every poll_us (default 250 us). 1: PLIC source 8 (first silicon test)
 *   poll_us=N     hrtimer period in polled mode
 *   wide=0|1      0: 32-bit uncached accesses (as nictest). 1: 64-bit (faster; test it)
 *   mac=xx:..     MAC address (default 02:c2:00:00:00:01)
 *   ring_log2=N   slots per ring, 2^N, 1..8 (default 8)
 */
#include <linux/module.h>
#include <linux/kernel.h>
#include <linux/io.h>
#include <linux/netdevice.h>
#include <linux/etherdevice.h>
#include <linux/hrtimer.h>
#include <linux/interrupt.h>
#include <linux/irqdomain.h>
#include <linux/of.h>
#include <linux/workqueue.h>
#include <asm/unaligned.h>

#define DRV_NAME	"c2eth"

#define NIC_PHYS	0x20004000UL
#define NIC_SIZE	0x1000UL
#define BUF_PHYS	0x84000000UL
#define BUF_SIZE	0x00200000UL
#define RX_OFF		0x000000UL
#define TX_OFF		0x100000UL
#define SLOT		2048u
#define NIC_IRQ_HW	8
#define NIC_ID_VAL	0xC2E70001u

enum {
	R_ID = 0x000, R_CTRL = 0x004, R_STATUS = 0x008, R_IRQ_EN = 0x010, R_IRQ_ST = 0x014,
	R_RX_BASE = 0x020, R_RX_LOG2N = 0x024, R_RX_HEAD = 0x028, R_RX_TAIL = 0x02C,
	R_TX_BASE = 0x030, R_TX_LOG2N = 0x034, R_TX_HEAD = 0x038, R_TX_TAIL = 0x03C,
	R_C_RXF = 0x040, R_C_DROPF = 0x044, R_C_DROPO = 0x048, R_C_BAD = 0x04C,
	R_C_TXF = 0x050, R_C_AXIERR = 0x054,
	R_MDIO = 0x060, R_PHY_CTRL = 0x064, R_MAC_CFG = 0x068,
	R_RX_LEN = 0x800, R_TX_LEN = 0xC00,
};
#define CTRL_RX_EN	BIT(0)
#define CTRL_TX_EN	BIT(1)
#define CTRL_RESET	BIT(2)
#define ST_AXI_ERR	BIT(2)
#define ST_BASE_REJ	BIT(3)
#define IRQ_RX_DONE	BIT(0)
#define IRQ_TX_DONE	BIT(1)
#define IRQ_RX_DROP	BIT(2)
#define IRQ_AXI_ERR	BIT(3)
#define RXLEN_BAD	BIT(16)
#define MAC_CFG_VAL	((1u << 9) | (1u << 8) | 12)	/* MAC rx_en | tx_en, IFG 12 */

static int use_irq;
module_param(use_irq, int, 0444);
MODULE_PARM_DESC(use_irq, "1 = NIC interrupt (PLIC source 8), 0 = hrtimer polling");
static int poll_us = 250;
module_param(poll_us, int, 0444);
MODULE_PARM_DESC(poll_us, "polling period in microseconds (use_irq=0)");
static int wide;
module_param(wide, int, 0444);
MODULE_PARM_DESC(wide, "1 = 64-bit accesses to the buffer window, 0 = 32-bit");
static char *mac = "02:c2:00:00:00:01";
module_param(mac, charp, 0444);
MODULE_PARM_DESC(mac, "MAC address");
static int ring_log2 = 8;
module_param(ring_log2, int, 0444);
MODULE_PARM_DESC(ring_log2, "ring size 2^n slots, 1..8");

struct c2eth {
	struct net_device *ndev;
	void __iomem *regs;
	void __iomem *buf;
	struct napi_struct napi;
	struct hrtimer timer;
	ktime_t period;
	int irq;			/* Linux irq number, 0 = polled */
	u32 mask;			/* slots - 1 */
	u32 rx_tail;			/* next RX slot to read */
	u32 tx_tail;			/* next TX slot to fill */
	int phy;			/* MDIO address, -1 = none */
	int link;
	struct delayed_work link_work;
	/* hardware counter values at open, for ndo_get_stats64 */
	u32 c0_dropf, c0_dropo, c0_bad, c0_axierr;
	u64 irqs, polls;
};

static inline u32 nrd(struct c2eth *p, u32 o)		{ return readl(p->regs + o); }
static inline void nwr(struct c2eth *p, u32 o, u32 v)	{ writel(v, p->regs + o); }

/* ------------------------------------------------------------------ buffer window copies
 * Uncached: every access is a bus transaction, so use the widest one and no fences inside.
 * Slots are 2 KB aligned; the skb side may be unaligned (get/put_unaligned).
 */
static void slot_write(struct c2eth *p, void __iomem *dst, const u8 *src, unsigned int len)
{
	unsigned int i;

	if (wide) {
		for (i = 0; i < len; i += 8)
			__raw_writeq(get_unaligned((const u64 *)(src + i)), dst + i);
	} else {
		for (i = 0; i < len; i += 4)
			__raw_writel(get_unaligned((const u32 *)(src + i)), dst + i);
	}
}

static void slot_read(struct c2eth *p, u8 *dst, const void __iomem *src, unsigned int len)
{
	unsigned int i;

	if (wide) {
		for (i = 0; i < len; i += 8)
			put_unaligned(__raw_readq(src + i), (u64 *)(dst + i));
	} else {
		for (i = 0; i < len; i += 4)
			put_unaligned(__raw_readl(src + i), (u32 *)(dst + i));
	}
}

/* ------------------------------------------------------------------ MDIO (bit-banged, as nictest) */
static void mdio_set(struct c2eth *p, int mdc, int o, int oe)
{
	nwr(p, R_MDIO, (oe << 2) | (o << 1) | mdc);
	(void)nrd(p, R_MDIO);
}
static void mdio_out(struct c2eth *p, int b)
{
	mdio_set(p, 0, b, 1); mdio_set(p, 1, b, 1); mdio_set(p, 0, b, 1);
}
static int mdio_in(struct c2eth *p)
{
	mdio_set(p, 1, 1, 0); mdio_set(p, 0, 1, 0);
	return (nrd(p, R_MDIO) >> 3) & 1;
}
static void mdio_cmd(struct c2eth *p, int op, int phy, int reg)
{
	int i;

	for (i = 0; i < 32; i++)
		mdio_out(p, 1);
	mdio_out(p, 0); mdio_out(p, 1);
	mdio_out(p, (op >> 1) & 1); mdio_out(p, op & 1);
	for (i = 4; i >= 0; i--)
		mdio_out(p, (phy >> i) & 1);
	for (i = 4; i >= 0; i--)
		mdio_out(p, (reg >> i) & 1);
}
static int mdio_read(struct c2eth *p, int phy, int reg)
{
	int i, v = 0;

	mdio_cmd(p, 2, phy, reg);
	mdio_set(p, 0, 1, 0);
	if (mdio_in(p) != 0) {
		for (i = 0; i < 32; i++)
			mdio_in(p);
		return -1;
	}
	for (i = 0; i < 16; i++)
		v = (v << 1) | mdio_in(p);
	mdio_in(p);
	return v;
}
static int find_phy(struct c2eth *p)
{
	int a, id1;

	for (a = 0; a < 32; a++) {
		id1 = mdio_read(p, a, 2);
		if (id1 > 0 && id1 != 0xFFFF)
			return a;
	}
	return -1;
}

static void c2eth_link_work(struct work_struct *w)
{
	struct c2eth *p = container_of(to_delayed_work(w), struct c2eth, link_work);
	static const char * const spd[] = { "10", "100", "1000", "?" };
	int bmsr, physr, up;

	if (p->phy < 0) {
		up = 1;
	} else {
		mdio_read(p, p->phy, 1);			/* link bit latches low */
		bmsr = mdio_read(p, p->phy, 1);
		up = bmsr >= 0 && (bmsr & 4);
	}
	if (up != p->link) {
		p->link = up;
		if (up) {
			physr = p->phy >= 0 ? mdio_read(p, p->phy, 17) : -1;	/* RTL8211E PHYSR */
			netif_carrier_on(p->ndev);
			if (physr >= 0)
				netdev_info(p->ndev, "link up, %s Mb/s %s duplex\n",
					    spd[(physr >> 14) & 3],
					    (physr & 0x2000) ? "full" : "half");
			else
				netdev_info(p->ndev, "link up\n");
		} else {
			netif_carrier_off(p->ndev);
			netdev_info(p->ndev, "link down\n");
		}
	}
	schedule_delayed_work(&p->link_work, HZ);
}

/* ------------------------------------------------------------------ TX */
static inline u32 tx_free(struct c2eth *p, u32 head)
{
	return (head - p->tx_tail - 1) & p->mask;
}

static netdev_tx_t c2eth_xmit(struct sk_buff *skb, struct net_device *ndev)
{
	struct c2eth *p = netdev_priv(ndev);
	unsigned int len = skb->len;
	u32 t = p->tx_tail;

	if (unlikely(len > SLOT || skb_linearize(skb))) {
		ndev->stats.tx_dropped++;
		dev_kfree_skb_any(skb);
		return NETDEV_TX_OK;
	}
	if (unlikely(!tx_free(p, nrd(p, R_TX_HEAD)))) {	/* should not happen: queue stops first */
		netif_stop_queue(ndev);
		return NETDEV_TX_BUSY;
	}

	slot_write(p, p->buf + TX_OFF + t * SLOT, skb->data, len);
	__raw_writel(len, p->regs + R_TX_LEN + 4 * t);
	p->tx_tail = (t + 1) & p->mask;
	wmb();					/* slot data and length before the tail */
	nwr(p, R_TX_TAIL, p->tx_tail);

	ndev->stats.tx_packets++;
	ndev->stats.tx_bytes += len;
	dev_consume_skb_any(skb);

	if (!tx_free(p, nrd(p, R_TX_HEAD))) {
		netif_stop_queue(ndev);
		smp_mb();
		if (tx_free(p, nrd(p, R_TX_HEAD)))
			netif_start_queue(ndev);
	}
	return NETDEV_TX_OK;
}

/* ------------------------------------------------------------------ RX + NAPI */
static int c2eth_poll(struct napi_struct *napi, int budget)
{
	struct c2eth *p = container_of(napi, struct c2eth, napi);
	struct net_device *ndev = p->ndev;
	u32 head = nrd(p, R_RX_HEAD);
	u32 t = p->rx_tail;
	int done = 0;

	p->polls++;
	rmb();
	while (t != head && done < budget) {
		u32 l = nrd(p, R_RX_LEN + 4 * t);
		unsigned int len = l & 0xFFFF;
		struct sk_buff *skb;

		if (unlikely((l & RXLEN_BAD) || len < ETH_HLEN || len > SLOT)) {
			ndev->stats.rx_errors++;
			if (l & RXLEN_BAD)
				ndev->stats.rx_crc_errors++;
			else
				ndev->stats.rx_length_errors++;
		} else {
			/* round the allocation up so the last word of the copy stays inside it */
			skb = napi_alloc_skb(napi, ALIGN(len, 8));
			if (unlikely(!skb)) {
				ndev->stats.rx_dropped++;
			} else {
				slot_read(p, skb->data, p->buf + RX_OFF + t * SLOT, len);
				skb_put(skb, len);
				skb->protocol = eth_type_trans(skb, ndev);
				ndev->stats.rx_packets++;
				ndev->stats.rx_bytes += len;
				napi_gro_receive(napi, skb);
			}
		}
		t = (t + 1) & p->mask;
		done++;
		if ((done & 31) == 0) {			/* hand slots back early on long bursts */
			nwr(p, R_RX_TAIL, t);
			head = nrd(p, R_RX_HEAD);
		}
	}
	p->rx_tail = t;
	nwr(p, R_RX_TAIL, t);

	if (netif_queue_stopped(ndev) && tx_free(p, nrd(p, R_TX_HEAD)))
		netif_wake_queue(ndev);

	if (done < budget && napi_complete_done(napi, done) && p->irq) {
		nwr(p, R_IRQ_ST, IRQ_RX_DONE | IRQ_TX_DONE | IRQ_RX_DROP);
		nwr(p, R_IRQ_EN, IRQ_RX_DONE | IRQ_TX_DONE | IRQ_AXI_ERR);
		/* a frame that arrived between the last HEAD read and the W1C */
		if (nrd(p, R_RX_HEAD) != p->rx_tail)
			napi_schedule(napi);
	}
	return done;
}

static enum hrtimer_restart c2eth_timer(struct hrtimer *tm)
{
	struct c2eth *p = container_of(tm, struct c2eth, timer);

	napi_schedule(&p->napi);
	hrtimer_forward_now(tm, p->period);
	return HRTIMER_RESTART;
}

static irqreturn_t c2eth_isr(int irq, void *dev_id)
{
	struct c2eth *p = dev_id;
	u32 st = nrd(p, R_IRQ_ST);

	if (!(st & nrd(p, R_IRQ_EN)))
		return IRQ_NONE;
	p->irqs++;
	nwr(p, R_IRQ_EN, 0);				/* masked until NAPI is done */
	nwr(p, R_IRQ_ST, st);
	if (st & IRQ_AXI_ERR)
		netdev_err(p->ndev, "AXI error, STATUS 0x%08x\n", nrd(p, R_STATUS));
	napi_schedule(&p->napi);
	return IRQ_HANDLED;
}

/* PLIC source 8 -> Linux irq. No DT node for the NIC, so map it through the PLIC's domain. */
static int c2eth_map_irq(void)
{
	static const char * const compat[] = { "riscv,plic0", "sifive,plic-1.0.0", NULL };
	struct irq_fwspec fw = { .param_count = 1, .param = { NIC_IRQ_HW } };
	struct device_node *np = NULL;
	int i, irq;

	for (i = 0; compat[i] && !np; i++)
		np = of_find_compatible_node(NULL, NULL, compat[i]);
	if (!np) {
		pr_err(DRV_NAME ": no PLIC node in the device tree\n");
		return -ENODEV;
	}
	fw.fwnode = of_fwnode_handle(np);
	irq = irq_create_fwspec_mapping(&fw);
	of_node_put(np);
	if (irq <= 0) {
		pr_err(DRV_NAME ": cannot map PLIC source %d (is riscv,ndev >= %d in the DTB?)\n",
		       NIC_IRQ_HW, NIC_IRQ_HW);
		return -ENXIO;
	}
	return irq;
}

/* ------------------------------------------------------------------ open / stop */
static void c2eth_hw_start(struct c2eth *p)
{
	nwr(p, R_CTRL, 0);
	nwr(p, R_IRQ_EN, 0);
	nwr(p, R_RX_LOG2N, ring_log2);
	nwr(p, R_TX_LOG2N, ring_log2);
	nwr(p, R_RX_BASE, BUF_PHYS + RX_OFF);
	nwr(p, R_TX_BASE, BUF_PHYS + TX_OFF);
	nwr(p, R_MAC_CFG, MAC_CFG_VAL);
	nwr(p, R_CTRL, CTRL_RESET);			/* indices to 0 */
	p->rx_tail = 0;
	p->tx_tail = 0;
	p->c0_dropf = nrd(p, R_C_DROPF);
	p->c0_dropo = nrd(p, R_C_DROPO);
	p->c0_bad = nrd(p, R_C_BAD);
	p->c0_axierr = nrd(p, R_C_AXIERR);
	nwr(p, R_IRQ_ST, 0xF);
	nwr(p, R_CTRL, CTRL_RX_EN | CTRL_TX_EN);
}

static int c2eth_open(struct net_device *ndev)
{
	struct c2eth *p = netdev_priv(ndev);
	u32 st;
	int ret;

	c2eth_hw_start(p);
	st = nrd(p, R_STATUS);
	if (st & ST_BASE_REJ) {
		netdev_err(ndev, "NIC rejected the ring bases (STATUS 0x%08x)\n", st);
		nwr(p, R_CTRL, 0);
		return -EIO;
	}

	napi_enable(&p->napi);
	if (p->irq) {
		ret = request_irq(p->irq, c2eth_isr, 0, DRV_NAME, p);
		if (ret) {
			netdev_err(ndev, "request_irq %d: %d\n", p->irq, ret);
			napi_disable(&p->napi);
			nwr(p, R_CTRL, 0);
			return ret;
		}
		nwr(p, R_IRQ_EN, IRQ_RX_DONE | IRQ_TX_DONE | IRQ_AXI_ERR);
	} else {
		hrtimer_start(&p->timer, p->period, HRTIMER_MODE_REL);
	}

	p->link = -1;
	netif_carrier_off(ndev);
	schedule_delayed_work(&p->link_work, 0);
	netif_start_queue(ndev);
	return 0;
}

static int c2eth_stop(struct net_device *ndev)
{
	struct c2eth *p = netdev_priv(ndev);

	netif_stop_queue(ndev);
	cancel_delayed_work_sync(&p->link_work);
	nwr(p, R_IRQ_EN, 0);
	if (p->irq)
		free_irq(p->irq, p);
	else
		hrtimer_cancel(&p->timer);
	napi_disable(&p->napi);
	nwr(p, R_CTRL, 0);
	netif_carrier_off(ndev);
	return 0;
}

static void c2eth_get_stats64(struct net_device *ndev, struct rtnl_link_stats64 *s)
{
	struct c2eth *p = netdev_priv(ndev);

	netdev_stats_to_stats64(s, &ndev->stats);
	if (netif_running(ndev)) {
		s->rx_missed_errors = nrd(p, R_C_DROPF) - p->c0_dropf;	/* ring full */
		s->rx_fifo_errors   = nrd(p, R_C_DROPO) - p->c0_dropo;	/* MAC FIFO overrun */
		s->rx_errors       += s->rx_missed_errors + s->rx_fifo_errors;
		s->tx_errors        = nrd(p, R_C_AXIERR) - p->c0_axierr;
	}
}

static const struct net_device_ops c2eth_ops = {
	.ndo_open		= c2eth_open,
	.ndo_stop		= c2eth_stop,
	.ndo_start_xmit		= c2eth_xmit,
	.ndo_get_stats64	= c2eth_get_stats64,
	.ndo_set_mac_address	= eth_mac_addr,
	.ndo_validate_addr	= eth_validate_addr,
};

/* ------------------------------------------------------------------ module */
static struct net_device *c2eth_ndev;

static int __init c2eth_init(void)
{
	struct net_device *ndev;
	struct c2eth *p;
	u8 addr[ETH_ALEN];
	u32 id;
	int ret;

	if (ring_log2 < 1 || ring_log2 > 8) {
		pr_err(DRV_NAME ": ring_log2 must be 1..8\n");
		return -EINVAL;
	}
	ndev = alloc_etherdev(sizeof(*p));
	if (!ndev)
		return -ENOMEM;
	p = netdev_priv(ndev);
	p->ndev = ndev;
	p->mask = (1u << ring_log2) - 1;

	p->regs = ioremap(NIC_PHYS, NIC_SIZE);
	p->buf = ioremap(BUF_PHYS, BUF_SIZE);
	if (!p->regs || !p->buf) {
		pr_err(DRV_NAME ": ioremap failed (regs %p buf %p)\n", p->regs, p->buf);
		ret = -ENOMEM;
		goto err_map;
	}
	id = nrd(p, R_ID);
	if (id != NIC_ID_VAL) {
		pr_err(DRV_NAME ": ID 0x%08x, expected 0x%08x -- not an ETH bitstream?\n",
		       id, NIC_ID_VAL);
		ret = -ENODEV;
		goto err_map;
	}

	if (use_irq) {
		ret = c2eth_map_irq();
		if (ret < 0)
			goto err_map;
		p->irq = ret;
	}
	if (poll_us < 20)
		poll_us = 20;
	p->period = ns_to_ktime((u64)poll_us * 1000);
	hrtimer_init(&p->timer, CLOCK_MONOTONIC, HRTIMER_MODE_REL);
	p->timer.function = c2eth_timer;
	INIT_DELAYED_WORK(&p->link_work, c2eth_link_work);

	p->phy = find_phy(p);

	if (!mac_pton(mac, addr) || !is_valid_ether_addr(addr)) {
		pr_warn(DRV_NAME ": bad mac=%s, using a random address\n", mac);
		eth_random_addr(addr);
	}
	eth_hw_addr_set(ndev, addr);
	ndev->netdev_ops = &c2eth_ops;
	ndev->min_mtu = ETH_MIN_MTU;
	ndev->max_mtu = ETH_DATA_LEN;		/* 1514-byte frames, 2 KB slots */
	netif_napi_add(ndev, &p->napi, c2eth_poll);

	ret = register_netdev(ndev);
	if (ret)
		goto err_napi;
	c2eth_ndev = ndev;

	netdev_info(ndev, "c2_eth_nic ID 0x%08x, %u-slot rings, %s, %d-bit window, PHY %d, MAC %pM\n",
		    id, p->mask + 1,
		    p->irq ? "interrupt" : "polled",
		    wide ? 64 : 32, p->phy, ndev->dev_addr);
	if (p->irq)
		netdev_info(ndev, "PLIC source %d -> irq %d\n", NIC_IRQ_HW, p->irq);
	else
		netdev_info(ndev, "poll period %d us\n", poll_us);
	return 0;

err_napi:
	netif_napi_del(&p->napi);
	if (p->irq)
		irq_dispose_mapping(p->irq);
err_map:
	if (p->buf)
		iounmap(p->buf);
	if (p->regs)
		iounmap(p->regs);
	free_netdev(ndev);
	return ret;
}

static void __exit c2eth_exit(void)
{
	struct net_device *ndev = c2eth_ndev;
	struct c2eth *p = netdev_priv(ndev);

	unregister_netdev(ndev);		/* calls ndo_stop if up */
	netif_napi_del(&p->napi);
	pr_info(DRV_NAME ": %llu interrupts, %llu polls\n", p->irqs, p->polls);
	if (p->irq)
		irq_dispose_mapping(p->irq);
	iounmap(p->buf);
	iounmap(p->regs);
	free_netdev(ndev);
}

module_init(c2eth_init);
module_exit(c2eth_exit);
MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("Concordia-2 c2_eth_nic network driver");
