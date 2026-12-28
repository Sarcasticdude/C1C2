/* cx_proto.h - CX secure-comms link protocol, version 2 (Demo_V4)
 *
 * Topology:   PC1 --uart1-- FPGA1 ==uart2== FPGA2 --uart1-- PC2
 *
 * Every frame on every link has the same shape (all multi-byte fields LE):
 *
 *   +------+------+------+-------+--------+--------+-----------------+--------+
 *   | 0xAA | 0x55 | type | flags | seq(2) | len(2) | payload[len]    | crc(2) |
 *   +------+------+------+-------+--------+--------+-----------------+--------+
 *
 *   crc = CRC-16/CCITT-FALSE (poly 0x1021, init 0xFFFF) over type..payload.
 *   It only catches line noise. Authenticity of user data comes from
 *   AES-256-GCM (16-byte tag appended to the ciphertext).
 *
 * The sync word changed from AA AA (v1) to AA 55 on purpose: a v1 PC script
 * talking to v2 firmware (or vice versa) fails loudly instead of silently.
 */
#ifndef CX_PROTO_H
#define CX_PROTO_H

#include <stdint.h>

#define CX_SYNC0          0xAA
#define CX_SYNC1          0x55
#define CX_PROTO_VERSION  2
#define CX_HDR_LEN        8      /* sync0 sync1 type flags seq(2) len(2) */
#define CX_CRC_LEN        2
#define CX_TAG_LEN        16     /* AES-GCM tag */
#define CX_SID_LEN        8      /* session id (key-confirmation value)  */
#define CX_ENTROPY_LEN    32     /* host entropy carried in START/HOST_ENTROPY */

/* Max plaintext bytes per DATA frame. Must fit the data buffer that is
 * aliased onto the Kyber public-key / ciphertext buffer (1568 B), so the
 * hard upper limit is 1568 - 16 = 1552. PC1 learns the value from START_ACK. */
#ifndef MAX_PAYLOAD_SIZE
#define MAX_PAYLOAD_SIZE  1024
#endif

/* ------------------------------------------------------------------ */
/* Frame types                                                         */
/* ------------------------------------------------------------------ */
typedef enum {
    /* session control */
    CX_START          = 0x01, /* PC1->F1: payload = 32 B host entropy; F1->F2: empty      */
    CX_END            = 0x02, /* PC1->F1->F2                                              */
    CX_HOST_ENTROPY   = 0x03, /* PC2->F2: 32 B fresh randomness (optional, recommended)   */

    /* Kyber-1024 key exchange (single bulk frame each, retried on NACK)  */
    CX_KYBER_PK       = 0x10, /* F2->F1: 1568 B public key                                */
    CX_KYBER_CT       = 0x11, /* F1->F2: 1568 B KEM ciphertext                            */

    /* data stage. seq = chunk number, flags = CX_FLAG_* (authenticated)  */
    CX_DATA_PT        = 0x20, /* PC1->F1: plaintext chunk                                 */
    CX_DATA_CT        = 0x21, /* F1->F2:  ciphertext || tag                               */
    CX_DATA_OUT       = 0x22, /* F2->PC2: verified + decrypted plaintext                  */
    CX_CT_ECHO        = 0x23, /* F1->PC1: ciphertext || tag (also means "send next")      */
    CX_CT_TO_PC2      = 0x24, /* F2->PC2: ciphertext || tag as received (display only)    */

    /* acknowledgements */
    CX_START_ACK      = 0x30, /* F1->PC1: [ver, maxpay_lo, maxpay_hi]; F2->F1: empty       */
    CX_END_ACK        = 0x31,
    CX_ACK            = 0x40, /* generic, seq = what is acknowledged                      */
    CX_NACK           = 0x41, /* frame arrived corrupted, please resend (payload: reason) */
    CX_READY          = 0x50, /* key exchange done. payload = 8 B session id              */

    /* status / diagnostics (FPGA -> PC) */
    CX_STATUS         = 0x60, /* payload = [state] (see cx_status_t)                     */
    CX_ERROR          = 0x7F  /* payload = [error code, detail]                           */
} cx_type_t;

/* flags (carried end-to-end and covered by the GCM tag) */
#define CX_FLAG_META   0x01   /* payload is a file header (name/size/hash), not file data */
#define CX_FLAG_LAST   0x02   /* last chunk of the current file                           */

/* CX_STATUS values (FPGA2 -> PC2 so the receiver GUI can follow along) */
typedef enum {
    CX_ST_SESSION_START = 1,
    CX_ST_SESSION_END   = 2,
    CX_ST_IDLE          = 3,
    CX_ST_ENTROPY_OK    = 4
} cx_status_t;

/* Error codes (payload[0] of CX_ERROR, also kept in `error_state` for gdb) */
typedef enum {
    CX_E_NONE          = 0,
    CX_E_TIMEOUT       = 1,  /* peer did not answer in time                    */
    CX_E_RETRIES       = 2,  /* peer kept NACKing / corrupting                 */
    CX_E_PROTOCOL      = 3,  /* unexpected frame type for this state           */
    CX_E_BAD_SEQ       = 4,  /* chunk out of order (would risk nonce reuse)    */
    CX_E_TOO_BIG       = 5,  /* payload longer than MAX_PAYLOAD_SIZE           */
    CX_E_KEYGEN        = 6,
    CX_E_ENCAPS        = 7,
    CX_E_DECAPS        = 8,
    CX_E_KEY_MISMATCH  = 9,  /* FPGA1 and FPGA2 derived different keys         */
    CX_E_AUTH_FAIL     = 10, /* GCM tag check failed: data tampered/corrupted  */
    CX_E_NO_SESSION    = 11, /* data/end received with no key established      */
    CX_E_SEQ_EXHAUSTED = 12, /* 65535 chunks used - start a new session        */
    CX_E_HANDSHAKE     = 13  /* V5: authenticated handshake failed (bad peer key,
                              * signature, Finished or record); detail = alert */
} cx_err_t;

/* Return codes of the link layer */
#define CX_OK           0
#define CX_RX_TIMEOUT  (-1)
#define CX_RX_CRC      (-2)
#define CX_RX_TOOBIG   (-3)

typedef struct {
    uint8_t  type;
    uint8_t  flags;
    uint16_t seq;
    uint16_t len;
} cx_hdr_t;

#endif /* CX_PROTO_H */
