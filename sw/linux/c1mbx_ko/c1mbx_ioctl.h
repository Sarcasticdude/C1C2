/* c1mbx_ioctl.h - /dev/c1mbx, the Linux driver of the C1C2 mailbox to the secure core.
 *
 * One request to the PKCS#11 token on the secure core: a command word, a parameter block
 * (up to 256 bytes), optional input bytes and an optional output buffer (mbx_v2.h). The
 * driver copies the three through its own places in the shared window, starts the request,
 * and sleeps until the mailbox's interrupt says the token has answered. Requests of
 * different open files are taken one after the other; no program touches the mailbox
 * registers or the window itself.
 *
 *   C1MBX_CALL     the whole request; returns when the token has answered
 *   C1MBX_SUBMIT   starts it and returns; the file descriptor then polls readable
 *                  (POLLIN) when the answer is there
 *   C1MBX_COLLECT  takes the answer of the request this file submitted, waiting at most
 *                  timeout_us for it (0: not at all, C1MBX_FOREVER: until it is there);
 *                  EAGAIN when it is not there in that time
 * rx and rx2: the answer's first rxlen bytes go to rx, the next rx2len to rx2 (a sealed
 * record comes back as ciphertext followed by tag and IV). SUBMIT needs cmd, param, plen,
 * tx, txlen, rxlen and rx2len; COLLECT needs rx, rxlen, rx2, rx2len and timeout_us.
 * Output: rv (the token's CK_RV), out_len, arg[], and status (the mailbox's CSR_S: bit 0
 * done, bit 1 error = the mailbox itself refused the request). */
#ifndef C1MBX_IOCTL_H
#define C1MBX_IOCTL_H
#include <linux/ioctl.h>
#include <linux/types.h>

struct c1mbx_call {
	__u32 cmd;
	__u32 plen, txlen, rxlen, rx2len;
	__u32 timeout_us;
	__u64 param, tx, rx, rx2;		/* user addresses */
	__u32 rv, out_len, arg[3], status;	/* answer */
};

#define C1MBX_FOREVER  0xffffffffu
#define C1MBX_PARAM_MAX 256u
#define C1MBX_BUF_MAX  0x2000u			/* input; and output, both parts together */

#define C1MBX_CALL     _IOWR('c', 1, struct c1mbx_call)
#define C1MBX_SUBMIT   _IOW('c', 2, struct c1mbx_call)
#define C1MBX_COLLECT  _IOWR('c', 3, struct c1mbx_call)
#endif
