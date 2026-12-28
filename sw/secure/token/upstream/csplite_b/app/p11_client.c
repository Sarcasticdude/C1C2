/* p11_client.c - PKCS#11 v3.2 API on the CSP-lite application core.
 *
 * The functions keep the standard prototypes (pkcs11f.h) for the subset the
 * Demo V5 protocol needs; each call becomes one mailbox ABI v2 request to the
 * token on the secure core (mbx_v2.h). Templates (CK_ATTRIBUTE arrays) are
 * reduced to the token's compact form. CKM_HKDF_DATA results are public bytes
 * kept here as session data objects (CKO_DATA), read with
 * C_GetAttributeValue(CKA_VALUE) as the standard describes.
 *
 * Transport: on the SoC a polled mailbox exchange (mbx_call below); host
 * builds (CX_HOST_TEST) call token_dispatch() directly. */
#include <string.h>
#include "p11.h"
#include "mbx_v2.h"
#include "p11_client.h"

#ifdef CX_HOST_TEST
#include "token.h"
#include <stdio.h>
#include <stdlib.h>
#endif

/* ------------------------------------------------------------ transport */
typedef struct { uint32_t rv, out_len, arg[3]; } mbx_resp_t;

#ifdef CX_HOST_TEST
static uint32_t mbx_call(uint32_t cmd, const void *param, uint32_t plen, const void *tx, uint32_t txlen,
                         void *rx, uint32_t rxlen, mbx_resp_t *r)
{
    static int token_up;
    if (!token_up) { token_init(); token_up = 1; }     /* on the SoC the secure core boots it */
    token_req_t q = { cmd, param, plen, tx, txlen, rx, rxlen };
    token_resp_t t;
    token_dispatch(&q, &t);
    if (t.rv && t.rv != CKR_BUFFER_TOO_SMALL && getenv("CX_TRACE"))
        fprintf(stderr, "[p11 board %d] cmd 0x%04x -> CK_RV 0x%lx\n", BOARD_ID, (unsigned)cmd, (unsigned long)t.rv);
    r->rv = t.rv; r->out_len = t.out_len;
    r->arg[0] = t.arg[0]; r->arg[1] = t.arg[1]; r->arg[2] = t.arg[2];
    return r->rv;
}
#elif defined(CX_C1C2)
/* C1C2: the token is on the secure core of another zone and reaches only the
 * shared window of this zone's memory (the mailbox refuses any other address),
 * and this side may be a 64-bit program with the window mapped anywhere. So a
 * request's three buffers are bounced through fixed places in the window.
 * The program that links this file sets the three variables before
 * C_Initialize (bare metal: the physical addresses; Linux: what mmap gave). */
volatile uint32_t *cx_mbx_regs;            /* application-side mailbox registers */
volatile uint8_t  *cx_mbx_shared;          /* start of the shared window, as mapped here */
uint32_t           cx_mbx_shared_phys;     /* the same place as the secure core addresses it */
void             (*cx_mbx_idle)(void);     /* if set: called over and over while a request waits for the
                                              token, so the caller's other work (its sockets) overlaps
                                              the token's computing. It must return quickly. */
uint32_t         (*cx_mbx_xfer)(uint32_t cmd, const void *param, uint32_t plen, const void *tx, uint32_t txlen,
                                void *rx, uint32_t rxlen, void *rx2, uint32_t rx2len, uint32_t resp[5]);
                                           /* if set: the whole request goes through it and the registers and
                                              the window are not touched here (Linux: the c1mbx driver). It
                                              fills resp with RV, OUTPUT_LEN, ARG0..2 and returns CSR_S, or
                                              0xFFFFFFFF if the request could not be made at all */
#define BNC_PARAM 0x0000u                  /* MBX2_PARAM_MAX bytes */
#define BNC_TX    0x1000u
#define BNC_RX    0x3000u
#define BNC_MAX   0x2000u                  /* per buffer; the largest is a 4 KB record + tag + IV */

static inline volatile uint32_t *reg(uint32_t off) { return cx_mbx_regs + off / 4; }

typedef uint64_t __attribute__((may_alias)) u64a;      /* a doubleword of somebody's byte buffer */
static void to_window(uint32_t off, const void *src, uint32_t n)
{
    const uint8_t *s = src;
    volatile uint8_t *d = cx_mbx_shared + off;
#if __riscv_xlen == 64      /* the window is not cached on this side: one access costs about 30 cycles
                               whatever its width (VC707: 4 KB in 595 us with 32-bit words, 297 us with 64).
                               An aligned buffer is read a doubleword at a time; for any other the compiler
                               builds each doubleword from eight byte loads, which made this copy three
                               times slower than the window alone (1098 us measured for 4 KB) */
    for (; n && ((uintptr_t)d & 7u); n--) *d++ = *s++;      /* the window is only ever accessed aligned */
    if (((uintptr_t)s & 7u) == 0)
        for (; n >= 8; n -= 8, s += 8, d += 8) *(volatile uint64_t *)d = *(const u64a *)(const void *)s;
    for (; n >= 8; n -= 8, s += 8, d += 8) { uint64_t w; memcpy(&w, s, 8); *(volatile uint64_t *)d = w; }
#endif
    for (; n >= 4; n -= 4, s += 4, d += 4) { uint32_t w; memcpy(&w, s, 4); *(volatile uint32_t *)d = w; }
    while (n--) *d++ = *s++;
}

static void from_window(void *dst, uint32_t off, uint32_t n)
{
    uint8_t *d = dst;
    const volatile uint8_t *s = cx_mbx_shared + off;
#if __riscv_xlen == 64
    for (; n && ((uintptr_t)s & 7u); n--) *d++ = *s++;      /* the window is only ever accessed aligned */
    if (((uintptr_t)d & 7u) == 0)
        for (; n >= 8; n -= 8, s += 8, d += 8) *(u64a *)(void *)d = *(const volatile uint64_t *)s;
    for (; n >= 8; n -= 8, s += 8, d += 8) { uint64_t w = *(const volatile uint64_t *)s; memcpy(d, &w, 8); }
#endif
    for (; n >= 4; n -= 4, s += 4, d += 4) { uint32_t w = *(const volatile uint32_t *)s; memcpy(d, &w, 4); }
    while (n--) *d++ = *s++;
}

#ifdef CX_P11_PROF      /* where a request's time goes, in microseconds: [0] request into the window,
                           [1] waiting for the token, [2] response out of the window; [3] requests */
#include <time.h>
unsigned long long cx_p11_prof[4];
static unsigned long long prof_us(void)
{ struct timespec t; clock_gettime(CLOCK_MONOTONIC, &t); return (unsigned long long)t.tv_sec * 1000000u + t.tv_nsec / 1000u; }
#define PROF(i) do { unsigned long long n_ = prof_us(); cx_p11_prof[i] += n_ - pt_; pt_ = n_; } while (0)
#define PROF_START unsigned long long pt_ = prof_us(); cx_p11_prof[3]++
#else
#define PROF(i) do { } while (0)
#define PROF_START do { } while (0)
#endif
/* The response may be taken in two parts: its first rxlen bytes to rx and the next rx2len to
 * rx2. An encrypted record comes back as ciphertext followed by tag and IV, and this lets the
 * ciphertext go straight into the caller's buffer. The token is told rxlen + rx2len. */
static uint32_t mbx_call_split(uint32_t cmd, const void *param, uint32_t plen, const void *tx, uint32_t txlen,
                               void *rx, uint32_t rxlen, void *rx2, uint32_t rx2len, mbx_resp_t *r)
{
    r->rv = CKR_ARGUMENTS_BAD; r->out_len = 0; r->arg[0] = r->arg[1] = r->arg[2] = 0;
    if (cx_mbx_xfer) {
        if (plen > MBX2_PARAM_MAX || txlen > BNC_MAX || rxlen > BNC_MAX || rx2len > BNC_MAX - rxlen) return r->rv;
        uint32_t st = cx_mbx_xfer(cmd, param, plen, tx, txlen, rx, rxlen, rx2, rx2len, (uint32_t *)(void *)r);
        if (st == 0xFFFFFFFFu) return r->rv = CKR_DEVICE_ERROR;
        if ((st & MBX_S_ERROR) && (r->rv == CKR_OK || r->rv == 1u)) r->rv = r->rv ? CKR_ARGUMENTS_BAD : CKR_DEVICE_ERROR;
        return r->rv;
    }
    if (!cx_mbx_regs || !cx_mbx_shared) return r->rv = CKR_CRYPTOKI_NOT_INITIALIZED;
    if (plen > MBX2_PARAM_MAX || txlen > BNC_MAX || rxlen > BNC_MAX || rx2len > BNC_MAX - rxlen) return r->rv;
    while (!(*reg(MBX_CSR_NS) & MBX_NS_READY)) { }
    PROF_START;
    to_window(BNC_PARAM, param, plen);
    if (txlen) to_window(BNC_TX, tx, txlen);
    *reg(MBX_CMD) = cmd;
    *reg(MBX_PARAM_ADDR) = cx_mbx_shared_phys + BNC_PARAM;
    *reg(MBX_PARAM_LEN) = plen;
    *reg(MBX_TX_ADDR) = cx_mbx_shared_phys + BNC_TX;
    *reg(MBX_TX_LEN) = txlen;
    *reg(MBX_RX_ADDR) = cx_mbx_shared_phys + BNC_RX;
    *reg(MBX_RX_LEN) = rxlen + rx2len;
    PROF(0);
    *reg(MBX_CSR_NS) = MBX_NS_VALID;
    uint32_t s;
    while (!((s = *reg(MBX_CSR_S)) & (MBX_S_DONE | MBX_S_ERROR))) { if (cx_mbx_idle) cx_mbx_idle(); }
    PROF(1);
    r->rv = *reg(MBX_RV);
    r->out_len = *reg(MBX_OUTPUT_LEN);
    r->arg[0] = *reg(MBX_ARG0);
    r->arg[1] = *reg(MBX_ARG1);
    r->arg[2] = *reg(MBX_ARG2);
    if (r->rv == CKR_OK && !(s & MBX_S_ERROR) && rx && r->out_len) {
        uint32_t n1 = r->out_len < rxlen ? r->out_len : rxlen;
        from_window(rx, BNC_RX, n1);
        if (rx2 && r->out_len > n1)
            from_window(rx2, BNC_RX + rxlen, r->out_len - n1 < rx2len ? r->out_len - n1 : rx2len);
    }
    *reg(MBX_CSR_NS) = MBX_NS_RESP_ACK;
    PROF(2);
    /* the mailbox itself answers RV=1 with ERROR when it rejects a buffer address */
    if ((s & MBX_S_ERROR) && (r->rv == CKR_OK || r->rv == 1u)) r->rv = r->rv ? CKR_ARGUMENTS_BAD : CKR_DEVICE_ERROR;
    return r->rv;
}

static uint32_t mbx_call(uint32_t cmd, const void *param, uint32_t plen, const void *tx, uint32_t txlen,
                         void *rx, uint32_t rxlen, mbx_resp_t *r)
{
    return mbx_call_split(cmd, param, plen, tx, txlen, rx, rxlen, 0, 0, r);
}
#else
static inline volatile uint32_t *reg(uint32_t off) { return (volatile uint32_t *)(uintptr_t)(MBX_BASE + off); }

/* one request: program, VALID, poll for the response, read it, RESP_ACK.
 * No interrupt handler, so nothing races the response registers. */
static uint32_t mbx_call(uint32_t cmd, const void *param, uint32_t plen, const void *tx, uint32_t txlen,
                         void *rx, uint32_t rxlen, mbx_resp_t *r)
{
    while (!(*reg(MBX_CSR_NS) & MBX_NS_READY)) { }
    *reg(MBX_CMD) = cmd;
    *reg(MBX_PARAM_ADDR) = (uint32_t)(uintptr_t)param;
    *reg(MBX_PARAM_LEN) = plen;
    *reg(MBX_TX_ADDR) = (uint32_t)(uintptr_t)tx;
    *reg(MBX_TX_LEN) = txlen;
    *reg(MBX_RX_ADDR) = (uint32_t)(uintptr_t)rx;
    *reg(MBX_RX_LEN) = rxlen;
    __asm__ volatile ("" ::: "memory");
    *reg(MBX_CSR_NS) = MBX_NS_VALID;
    uint32_t s;
    while (!((s = *reg(MBX_CSR_S)) & (MBX_S_DONE | MBX_S_ERROR))) { }
    r->rv = *reg(MBX_RV);
    r->out_len = *reg(MBX_OUTPUT_LEN);
    r->arg[0] = *reg(MBX_ARG0);
    r->arg[1] = *reg(MBX_ARG1);
    r->arg[2] = *reg(MBX_ARG2);
    *reg(MBX_CSR_NS) = MBX_NS_RESP_ACK;
    __asm__ volatile ("" ::: "memory");
    /* the mailbox itself answers RV=1 with ERROR when the sanitizer rejects a
     * buffer address (the token never returns CKR_CANCEL) */
    if ((s & MBX_S_ERROR) && (r->rv == CKR_OK || r->rv == 1u)) r->rv = r->rv ? CKR_ARGUMENTS_BAD : CKR_DEVICE_ERROR;
    return r->rv;
}
#endif

/* ------------------------------------------------------------ state */
static uint32_t g_init, g_status;
static CK_SESSION_HANDLE g_sess;
static CK_OBJECT_HANDLE g_dev_priv, g_dev_pub;

#define N_DATA 4
static struct { CK_OBJECT_HANDLE h; uint8_t len; uint8_t v[16]; } g_data[N_DATA];
#define DATA_HANDLE_BASE 0xD0000000u    /* token handles keep bit 31 clear (token.c) */

static struct { CK_MECHANISM_TYPE mech; CK_OBJECT_HANDLE key; uint32_t hedge, ctx_len; uint8_t ctx[64]; int on; } g_sig, g_ver;
static uint32_t g_find_cls, g_find_kt, g_find_done;

/* parameter blocks live in NS memory and must stay put during the call */
static union { mbx2_hdr_t h; mbx2_random_t rnd; mbx2_keypair_t kp; mbx2_getattr_t ga; mbx2_create_t co;
               mbx2_handle_t hd; mbx2_kem_t kem; mbx2_derive_t dv; mbx2_sign_t sg; mbx2_gcm_t gcm;
               mbx2_boot_t bt; uint8_t raw[MBX2_PARAM_MAX]; } PB __attribute__((aligned(8)));

static void *pb(uint32_t cmd, CK_SESSION_HANDLE s, CK_MECHANISM_TYPE mech)
{
    memset(&PB, 0, sizeof PB);
    PB.h.abi = MBX2_ABI;
    PB.h.cmd = cmd;
    PB.h.session = (uint32_t)s;
    PB.h.mech = (uint32_t)mech;
    return &PB;
}

static CK_RV need_session(CK_SESSION_HANDLE s)
{
    if (!g_init) return CKR_CRYPTOKI_NOT_INITIALIZED;
#ifdef CX_HOST_TEST
    if (!(s && s == g_sess) && getenv("CX_TRACE"))
        fprintf(stderr, "[p11 board %d] client: session 0x%lx is not the open one (0x%lx)\n", BOARD_ID,
                (unsigned long)s, (unsigned long)g_sess);
#endif
    return s && s == g_sess ? CKR_OK : CKR_SESSION_HANDLE_INVALID;
}

static CK_ULONG attr_ulong(const CK_ATTRIBUTE *a)
{
    if (a->ulValueLen == sizeof(CK_ULONG)) return *(const CK_ULONG *)a->pValue;
    if (a->ulValueLen == 1) return *(const CK_BYTE *)a->pValue;
    return 0;
}

/* CK_ATTRIBUTE array -> compact template; CKA_TOKEN=TRUE is refused (no
 * persistent objects can be created from the app core) */
static CK_RV tmpl(const CK_ATTRIBUTE *t, CK_ULONG n, mbx2_tmpl_t *o, const void **value, CK_ULONG *vlen)
{
    memset(o, 0, sizeof *o);
    for (CK_ULONG i = 0; i < n; i++) {
        const CK_ATTRIBUTE *a = &t[i];
        CK_BBOOL b = a->ulValueLen == 1 ? *(const CK_BBOOL *)a->pValue : CK_FALSE;
        switch (a->type) {
        case CKA_CLASS:         o->cls = (uint32_t)attr_ulong(a); break;
        case CKA_KEY_TYPE:      o->key_type = (uint32_t)attr_ulong(a); break;
        case CKA_PARAMETER_SET: o->param_set = (uint32_t)attr_ulong(a); break;
        case CKA_VALUE_LEN:     o->value_len = (uint32_t)attr_ulong(a); break;
        case CKA_ENCRYPT:       if (b) o->usage |= MBX2_U_ENCRYPT; break;
        case CKA_DECRYPT:       if (b) o->usage |= MBX2_U_DECRYPT; break;
        case CKA_SIGN:          if (b) o->usage |= MBX2_U_SIGN; break;
        case CKA_VERIFY:        if (b) o->usage |= MBX2_U_VERIFY; break;
        case CKA_DERIVE:        if (b) o->usage |= MBX2_U_DERIVE; break;
        case CKA_ENCAPSULATE:   if (b) o->usage |= MBX2_U_ENCAPSULATE; break;
        case CKA_DECAPSULATE:   if (b) o->usage |= MBX2_U_DECAPSULATE; break;
        case CKA_TOKEN:         if (b) return CKR_ATTRIBUTE_VALUE_INVALID; break;
        case CKA_VALUE:         if (value) { *value = a->pValue; *vlen = a->ulValueLen; } break;
        case CKA_SENSITIVE: case CKA_EXTRACTABLE: case CKA_PRIVATE: case CKA_LABEL: case CKA_ID:
            break;                                    /* the token forces sensitive/non-extractable */
        default:
            return CKR_ATTRIBUTE_TYPE_INVALID;
        }
    }
    return CKR_OK;
}

/* ------------------------------------------------------------ general */
CK_RV C_Initialize(CK_VOID_PTR pInitArgs)
{
    mbx_resp_t r;
    (void)pInitArgs;
    if (g_init) return CKR_CRYPTOKI_ALREADY_INITIALIZED;
    if (mbx_call(MBX2_HELLO, pb(MBX2_HELLO, 0, 0), sizeof(mbx2_plain_t), 0, 0, 0, 0, &r)) return r.rv;
    if (!(r.arg[0] & MBX2_ST_READY)) return CKR_DEVICE_ERROR;
    g_status = r.arg[0];
    g_init = 1;
    return CKR_OK;
}

uint32_t p11_token_status(void) { return g_status; }

CK_RV C_Finalize(CK_VOID_PTR pReserved)
{
    (void)pReserved;
    if (g_sess) C_CloseSession(g_sess);
    g_init = 0;
    return CKR_OK;
}

CK_RV C_OpenSession(CK_SLOT_ID slotID, CK_FLAGS flags, CK_VOID_PTR pApplication, CK_NOTIFY Notify,
                    CK_SESSION_HANDLE_PTR phSession)
{
    mbx_resp_t r;
    (void)pApplication; (void)Notify;
    if (!g_init) return CKR_CRYPTOKI_NOT_INITIALIZED;
    if (slotID != 0) return CKR_SLOT_ID_INVALID;
    if (!(flags & CKF_SERIAL_SESSION)) return CKR_SESSION_PARALLEL_NOT_SUPPORTED;
    if (g_sess) return CKR_SESSION_COUNT;               /* one session is all the demo needs */
    if (mbx_call(MBX2_OPEN_SESSION, pb(MBX2_OPEN_SESSION, 0, 0), sizeof(mbx2_plain_t), 0, 0, 0, 0, &r)) return r.rv;
    g_sess = r.arg[0];
    g_dev_priv = r.arg[1];
    g_dev_pub = r.arg[2];
    memset(g_data, 0, sizeof g_data);
    *phSession = g_sess;
    return CKR_OK;
}

CK_RV C_CloseSession(CK_SESSION_HANDLE hSession)
{
    mbx_resp_t r;
    CK_RV rv = need_session(hSession);
    if (rv) return rv;
    mbx_call(MBX2_CLOSE_SESSION, pb(MBX2_CLOSE_SESSION, hSession, 0), sizeof(mbx2_plain_t), 0, 0, 0, 0, &r);
    g_sess = 0;
    memset(g_data, 0, sizeof g_data);
    memset(&g_sig, 0, sizeof g_sig);
    memset(&g_ver, 0, sizeof g_ver);
    return r.rv;
}

/* the two token objects: the device identity key pair */
CK_RV C_FindObjectsInit(CK_SESSION_HANDLE hSession, CK_ATTRIBUTE_PTR pTemplate, CK_ULONG ulCount)
{
    mbx2_tmpl_t t;
    CK_RV rv = need_session(hSession);
    if (rv) return rv;
    if ((rv = tmpl(pTemplate, ulCount, &t, 0, 0))) return rv;
    g_find_cls = t.cls;
    g_find_kt = t.key_type;
    g_find_done = 0;
    return CKR_OK;
}

CK_RV C_FindObjects(CK_SESSION_HANDLE hSession, CK_OBJECT_HANDLE_PTR phObject, CK_ULONG ulMaxObjectCount,
                    CK_ULONG_PTR pulObjectCount)
{
    CK_RV rv = need_session(hSession);
    if (rv) return rv;
    *pulObjectCount = 0;
    if (g_find_done || !ulMaxObjectCount || g_find_kt != CKK_ML_DSA) return CKR_OK;
    if (g_find_cls == CKO_PRIVATE_KEY) { phObject[0] = g_dev_priv; *pulObjectCount = 1; }
    if (g_find_cls == CKO_PUBLIC_KEY)  { phObject[0] = g_dev_pub;  *pulObjectCount = 1; }
    g_find_done = 1;
    return CKR_OK;
}

CK_RV C_FindObjectsFinal(CK_SESSION_HANDLE hSession) { return need_session(hSession); }

CK_RV C_GenerateRandom(CK_SESSION_HANDLE hSession, CK_BYTE_PTR RandomData, CK_ULONG ulRandomLen)
{
    mbx_resp_t r;
    CK_RV rv = need_session(hSession);
    if (rv) return rv;
    mbx2_random_t *p = pb(MBX2_GENERATE_RANDOM, hSession, 0);
    p->len = (uint32_t)ulRandomLen;
    return mbx_call(MBX2_GENERATE_RANDOM, p, sizeof *p, 0, 0, RandomData, (uint32_t)ulRandomLen, &r);
}

/* ------------------------------------------------------------ objects */
CK_RV C_GenerateKeyPair(CK_SESSION_HANDLE hSession, CK_MECHANISM_PTR pMechanism,
                        CK_ATTRIBUTE_PTR pPublicKeyTemplate, CK_ULONG ulPublicKeyAttributeCount,
                        CK_ATTRIBUTE_PTR pPrivateKeyTemplate, CK_ULONG ulPrivateKeyAttributeCount,
                        CK_OBJECT_HANDLE_PTR phPublicKey, CK_OBJECT_HANDLE_PTR phPrivateKey)
{
    mbx_resp_t r;
    CK_RV rv = need_session(hSession);
    if (rv) return rv;
    mbx2_keypair_t *p = pb(MBX2_GENERATE_KEY_PAIR, hSession, pMechanism->mechanism);
    if ((rv = tmpl(pPublicKeyTemplate, ulPublicKeyAttributeCount, &p->pub, 0, 0))) return rv;
    if ((rv = tmpl(pPrivateKeyTemplate, ulPrivateKeyAttributeCount, &p->priv, 0, 0))) return rv;
    if (mbx_call(MBX2_GENERATE_KEY_PAIR, p, sizeof *p, 0, 0, 0, 0, &r)) return r.rv;
    *phPublicKey = r.arg[0];
    *phPrivateKey = r.arg[1];
    return CKR_OK;
}

CK_RV C_GetAttributeValue(CK_SESSION_HANDLE hSession, CK_OBJECT_HANDLE hObject, CK_ATTRIBUTE_PTR pTemplate,
                          CK_ULONG ulCount)
{
    mbx_resp_t r;
    CK_RV rv = need_session(hSession);
    if (rv) return rv;
    if (ulCount != 1 || pTemplate[0].type != CKA_VALUE) return CKR_ATTRIBUTE_TYPE_INVALID;
    if ((hObject & 0xF0000000u) == DATA_HANDLE_BASE) {           /* CKO_DATA from CKM_HKDF_DATA */
        for (int i = 0; i < N_DATA; i++) {
            if (g_data[i].h != hObject) continue;
            if (pTemplate[0].pValue) {
                if (pTemplate[0].ulValueLen < g_data[i].len) { pTemplate[0].ulValueLen = g_data[i].len; return CKR_BUFFER_TOO_SMALL; }
                memcpy(pTemplate[0].pValue, g_data[i].v, g_data[i].len);
            }
            pTemplate[0].ulValueLen = g_data[i].len;
            return CKR_OK;
        }
        return CKR_OBJECT_HANDLE_INVALID;
    }
    mbx2_getattr_t *p = pb(MBX2_GET_ATTRIBUTE, hSession, 0);
    p->handle = (uint32_t)hObject;
    p->attr = CKA_VALUE;
    rv = mbx_call(MBX2_GET_ATTRIBUTE, p, sizeof *p, 0, 0, pTemplate[0].pValue,
                  pTemplate[0].pValue ? (uint32_t)pTemplate[0].ulValueLen : 0, &r);
    if (rv == CKR_OK || rv == CKR_BUFFER_TOO_SMALL) pTemplate[0].ulValueLen = r.out_len;
    else pTemplate[0].ulValueLen = CK_UNAVAILABLE_INFORMATION;
    return rv;
}

CK_RV C_CreateObject(CK_SESSION_HANDLE hSession, CK_ATTRIBUTE_PTR pTemplate, CK_ULONG ulCount,
                     CK_OBJECT_HANDLE_PTR phObject)
{
    mbx_resp_t r;
    const void *v = 0;
    CK_ULONG vlen = 0;
    CK_RV rv = need_session(hSession);
    if (rv) return rv;
    mbx2_create_t *p = pb(MBX2_CREATE_OBJECT, hSession, 0);
    if ((rv = tmpl(pTemplate, ulCount, &p->t, &v, &vlen))) return rv;
    if (!v) return CKR_TEMPLATE_INCOMPLETE;
    if (mbx_call(MBX2_CREATE_OBJECT, p, sizeof *p, v, (uint32_t)vlen, 0, 0, &r)) return r.rv;
    *phObject = r.arg[0];
    return CKR_OK;
}

CK_RV C_DestroyObject(CK_SESSION_HANDLE hSession, CK_OBJECT_HANDLE hObject)
{
    mbx_resp_t r;
    CK_RV rv = need_session(hSession);
    if (rv) return rv;
    if ((hObject & 0xF0000000u) == DATA_HANDLE_BASE) {
        for (int i = 0; i < N_DATA; i++)
            if (g_data[i].h == hObject) { memset(&g_data[i], 0, sizeof g_data[i]); return CKR_OK; }
        return CKR_OBJECT_HANDLE_INVALID;
    }
    mbx2_handle_t *p = pb(MBX2_DESTROY_OBJECT, hSession, 0);
    p->handle = (uint32_t)hObject;
    return mbx_call(MBX2_DESTROY_OBJECT, p, sizeof *p, 0, 0, 0, 0, &r);
}

/* ------------------------------------------------------------ KEM */
CK_RV C_EncapsulateKey(CK_SESSION_HANDLE hSession, CK_MECHANISM_PTR pMechanism, CK_OBJECT_HANDLE hPublicKey,
                       CK_ATTRIBUTE_PTR pTemplate, CK_ULONG ulAttributeCount, CK_BYTE_PTR pCiphertext,
                       CK_ULONG_PTR pulCiphertextLen, CK_OBJECT_HANDLE_PTR phKey)
{
    mbx_resp_t r;
    CK_RV rv = need_session(hSession);
    if (rv) return rv;
    mbx2_kem_t *p = pb(MBX2_ENCAPSULATE, hSession, pMechanism->mechanism);
    p->key = (uint32_t)hPublicKey;
    if ((rv = tmpl(pTemplate, ulAttributeCount, &p->t, 0, 0))) return rv;
    rv = mbx_call(MBX2_ENCAPSULATE, p, sizeof *p, 0, 0, pCiphertext, pCiphertext ? (uint32_t)*pulCiphertextLen : 0, &r);
    *pulCiphertextLen = r.out_len;
    if (rv == CKR_OK) *phKey = r.arg[0];
    return rv;
}

CK_RV C_DecapsulateKey(CK_SESSION_HANDLE hSession, CK_MECHANISM_PTR pMechanism, CK_OBJECT_HANDLE hPrivateKey,
                       CK_ATTRIBUTE_PTR pTemplate, CK_ULONG ulAttributeCount, CK_BYTE_PTR pCiphertext,
                       CK_ULONG ulCiphertextLen, CK_OBJECT_HANDLE_PTR phKey)
{
    mbx_resp_t r;
    CK_RV rv = need_session(hSession);
    if (rv) return rv;
    mbx2_kem_t *p = pb(MBX2_DECAPSULATE, hSession, pMechanism->mechanism);
    p->key = (uint32_t)hPrivateKey;
    if ((rv = tmpl(pTemplate, ulAttributeCount, &p->t, 0, 0))) return rv;
    if (mbx_call(MBX2_DECAPSULATE, p, sizeof *p, pCiphertext, (uint32_t)ulCiphertextLen, 0, 0, &r)) return r.rv;
    *phKey = r.arg[0];
    return CKR_OK;
}

/* ------------------------------------------------------------ HKDF */
CK_RV C_DeriveKey(CK_SESSION_HANDLE hSession, CK_MECHANISM_PTR pMechanism, CK_OBJECT_HANDLE hBaseKey,
                  CK_ATTRIBUTE_PTR pTemplate, CK_ULONG ulAttributeCount, CK_OBJECT_HANDLE_PTR phKey)
{
    mbx_resp_t r;
    CK_RV rv = need_session(hSession);
    if (rv) return rv;
    if (pMechanism->mechanism != CKM_HKDF_DERIVE && pMechanism->mechanism != CKM_HKDF_DATA) return CKR_MECHANISM_INVALID;
    if (pMechanism->ulParameterLen != sizeof(CK_HKDF_PARAMS)) return CKR_MECHANISM_PARAM_INVALID;
    const CK_HKDF_PARAMS *h = pMechanism->pParameter;
    mbx2_derive_t *p = pb(MBX2_DERIVE_KEY, hSession, pMechanism->mechanism);
    if (h->prfHashMechanism != CKM_SHA256) return CKR_MECHANISM_PARAM_INVALID;
    if (h->ulInfoLen > sizeof p->info || h->ulSaltLen > sizeof p->salt) return CKR_MECHANISM_PARAM_INVALID;
    p->base = (uint32_t)hBaseKey;
    p->extract = h->bExtract;
    p->expand = h->bExpand;
    p->salt_type = (uint8_t)h->ulSaltType;
    p->salt_key = (uint32_t)h->hSaltKey;
    p->salt_len = (uint32_t)h->ulSaltLen;
    if (h->ulSaltLen) memcpy(p->salt, h->pSalt, h->ulSaltLen);
    p->info_len = (uint8_t)h->ulInfoLen;
    if (h->ulInfoLen) memcpy(p->info, h->pInfo, h->ulInfoLen);
    if ((rv = tmpl(pTemplate, ulAttributeCount, &p->t, 0, 0))) return rv;
    p->out_len = p->t.value_len;
    if (pMechanism->mechanism == CKM_HKDF_DATA) {
        int i;
        for (i = 0; i < N_DATA && g_data[i].h; i++) { }
        if (i == N_DATA || p->out_len > sizeof g_data[i].v) return CKR_DEVICE_MEMORY;
        static uint8_t out[16] __attribute__((aligned(4)));
        if (mbx_call(MBX2_DERIVE_KEY, p, sizeof *p, 0, 0, out, sizeof out, &r)) return r.rv;
        g_data[i].h = DATA_HANDLE_BASE | (uint32_t)(i + 1);
        g_data[i].len = (uint8_t)r.out_len;
        memcpy(g_data[i].v, out, r.out_len);
        *phKey = g_data[i].h;
        return CKR_OK;
    }
    if (mbx_call(MBX2_DERIVE_KEY, p, sizeof *p, 0, 0, 0, 0, &r)) return r.rv;
    *phKey = r.arg[0];
    return CKR_OK;
}

/* ------------------------------------------------------------ sign / verify */
static CK_RV sig_init(int verify, CK_SESSION_HANDLE hSession, CK_MECHANISM_PTR m, CK_OBJECT_HANDLE hKey)
{
    CK_RV rv = need_session(hSession);
    if (rv) return rv;
    typeof(g_sig) *s = verify ? &g_ver : &g_sig;
    memset(s, 0, sizeof *s);
    if (m->mechanism == CKM_ML_DSA) {
        if (m->pParameter) {
            if (m->ulParameterLen != sizeof(CK_SIGN_ADDITIONAL_CONTEXT)) return CKR_MECHANISM_PARAM_INVALID;
            const CK_SIGN_ADDITIONAL_CONTEXT *c = m->pParameter;
            if (c->ulContextLen > sizeof s->ctx) return CKR_MECHANISM_PARAM_INVALID;
            s->hedge = (uint32_t)c->hedgeVariant;
            s->ctx_len = (uint32_t)c->ulContextLen;
            if (c->ulContextLen) memcpy(s->ctx, c->pContext, c->ulContextLen);
        }
    } else if (m->mechanism != CKM_SHA256_HMAC) {
        return CKR_MECHANISM_INVALID;
    }
    s->mech = m->mechanism;
    s->key = hKey;
    s->on = 1;
    return CKR_OK;
}

CK_RV C_SignInit(CK_SESSION_HANDLE hSession, CK_MECHANISM_PTR pMechanism, CK_OBJECT_HANDLE hKey)
{
    return sig_init(0, hSession, pMechanism, hKey);
}

CK_RV C_VerifyInit(CK_SESSION_HANDLE hSession, CK_MECHANISM_PTR pMechanism, CK_OBJECT_HANDLE hKey)
{
    return sig_init(1, hSession, pMechanism, hKey);
}

CK_RV C_Sign(CK_SESSION_HANDLE hSession, CK_BYTE_PTR pData, CK_ULONG ulDataLen, CK_BYTE_PTR pSignature,
             CK_ULONG_PTR pulSignatureLen)
{
    mbx_resp_t r;
    CK_RV rv = need_session(hSession);
    if (rv) return rv;
    if (!g_sig.on) return CKR_OPERATION_NOT_INITIALIZED;
    mbx2_sign_t *p = pb(MBX2_SIGN, hSession, g_sig.mech);
    p->key = (uint32_t)g_sig.key;
    p->hedge = g_sig.hedge;
    p->ctx_len = g_sig.ctx_len;
    memcpy(p->ctx, g_sig.ctx, g_sig.ctx_len);
    rv = mbx_call(MBX2_SIGN, p, sizeof *p, pData, (uint32_t)ulDataLen, pSignature,
                  pSignature ? (uint32_t)*pulSignatureLen : 0, &r);
    *pulSignatureLen = r.out_len;
    if (!(rv == CKR_BUFFER_TOO_SMALL || (rv == CKR_OK && !pSignature))) g_sig.on = 0;  /* 5.2 length query keeps it */
    return rv;
}

/* message || signature must be contiguous for the token: the caller passes
 * both and the client stages them in one buffer */
static uint8_t vbuf[3840] __attribute__((aligned(4)));      /* fits a CX-Cert (1372 + 2420) */

CK_RV C_Verify(CK_SESSION_HANDLE hSession, CK_BYTE_PTR pData, CK_ULONG ulDataLen, CK_BYTE_PTR pSignature,
               CK_ULONG ulSignatureLen)
{
    mbx_resp_t r;
    CK_RV rv = need_session(hSession);
    if (rv) return rv;
    if (!g_ver.on) return CKR_OPERATION_NOT_INITIALIZED;
    g_ver.on = 0;
    if (ulDataLen + ulSignatureLen > sizeof vbuf) return CKR_DATA_LEN_RANGE;
    if (ulDataLen) memcpy(vbuf, pData, ulDataLen);
    if (ulSignatureLen) memcpy(vbuf + ulDataLen, pSignature, ulSignatureLen);
    mbx2_sign_t *p = pb(MBX2_VERIFY, hSession, g_ver.mech);
    p->key = (uint32_t)g_ver.key;
    p->hedge = g_ver.hedge;
    p->ctx_len = g_ver.ctx_len;
    p->sig_len = (uint32_t)ulSignatureLen;
    memcpy(p->ctx, g_ver.ctx, g_ver.ctx_len);
    return mbx_call(MBX2_VERIFY, p, sizeof *p, vbuf, (uint32_t)(ulDataLen + ulSignatureLen), 0, 0, &r);
}

/* ------------------------------------------------------------ AES-GCM messages */
CK_RV C_MessageEncryptInit(CK_SESSION_HANDLE hSession, CK_MECHANISM_PTR pMechanism, CK_OBJECT_HANDLE hKey)
{
    mbx_resp_t r;
    CK_RV rv = need_session(hSession);
    if (rv) return rv;
    mbx2_handle_t *p = pb(MBX2_MSG_ENCRYPT_INIT, hSession, pMechanism->mechanism);
    p->handle = (uint32_t)hKey;
    return mbx_call(MBX2_MSG_ENCRYPT_INIT, p, sizeof *p, 0, 0, 0, 0, &r);
}

CK_RV C_MessageDecryptInit(CK_SESSION_HANDLE hSession, CK_MECHANISM_PTR pMechanism, CK_OBJECT_HANDLE hKey)
{
    mbx_resp_t r;
    CK_RV rv = need_session(hSession);
    if (rv) return rv;
    mbx2_handle_t *p = pb(MBX2_MSG_DECRYPT_INIT, hSession, pMechanism->mechanism);
    p->handle = (uint32_t)hKey;
    return mbx_call(MBX2_MSG_DECRYPT_INIT, p, sizeof *p, 0, 0, 0, 0, &r);
}

static uint8_t gbuf[CX3_P11_MAX_REC + 28] __attribute__((aligned(8)));

/* CK_GCM_MESSAGE_PARAMS with CKG_GENERATE_COUNTER_XOR: pIv in = the fixed IV,
 * out = the IV the token used; pTag out. Ciphertext written to pCiphertext. */
CK_RV C_EncryptMessage(CK_SESSION_HANDLE hSession, CK_VOID_PTR pParameter, CK_ULONG ulParameterLen,
                       CK_BYTE_PTR pAssociatedData, CK_ULONG ulAssociatedDataLen, CK_BYTE_PTR pPlaintext,
                       CK_ULONG ulPlaintextLen, CK_BYTE_PTR pCiphertext, CK_ULONG_PTR pulCiphertextLen)
{
    mbx_resp_t r;
    CK_RV rv = need_session(hSession);
    if (rv) return rv;
    if (ulParameterLen != sizeof(CK_GCM_MESSAGE_PARAMS)) return CKR_MECHANISM_PARAM_INVALID;
    CK_GCM_MESSAGE_PARAMS *g = pParameter;
    if (g->ulIvLen != 12 || g->ulTagBits != 128 || ulAssociatedDataLen > 64 || ulPlaintextLen > CX3_P11_MAX_REC)
        return CKR_MECHANISM_PARAM_INVALID;
    if (*pulCiphertextLen < ulPlaintextLen) { *pulCiphertextLen = ulPlaintextLen; return CKR_BUFFER_TOO_SMALL; }
    mbx2_gcm_t *p = pb(MBX2_ENCRYPT_MESSAGE, hSession, CKM_AES_GCM);
    p->ivgen = (uint32_t)g->ivGenerator;
    p->aad_len = (uint32_t)ulAssociatedDataLen;
    memcpy(p->iv, g->pIv, 12);
    if (ulAssociatedDataLen) memcpy(p->aad, pAssociatedData, ulAssociatedDataLen);
    const uint8_t *in = pPlaintext;                     /* CX_C1C2: an aligned record goes out as it is */
    if (((uintptr_t)in & 7u) && ulPlaintextLen) { memcpy(gbuf, pPlaintext, ulPlaintextLen); in = gbuf; }
#if defined(CX_C1C2) && !defined(CX_HOST_TEST)   /* an aligned caller buffer takes the ciphertext straight from the window: every
                           4 KB buffer less matters to a 16 KB data cache (a cold line costs this
                           application core about 600 cycles) */
    uint8_t tail[28] = { 0 };
    uint8_t *out = ((uintptr_t)pCiphertext & 7u) ? gbuf : pCiphertext;
    if (mbx_call_split(MBX2_ENCRYPT_MESSAGE, p, sizeof *p, in, (uint32_t)ulPlaintextLen, out,
                       (uint32_t)ulPlaintextLen, tail, 28, &r))
        return r.rv;
    if (out == gbuf && ulPlaintextLen) memcpy(pCiphertext, gbuf, ulPlaintextLen);
    memcpy(g->pTag, tail, 16);
    memcpy(g->pIv, tail + 16, 12);
#else
    if (mbx_call(MBX2_ENCRYPT_MESSAGE, p, sizeof *p, in, (uint32_t)ulPlaintextLen, gbuf,
                 (uint32_t)(ulPlaintextLen + 28), &r))
        return r.rv;
    if (ulPlaintextLen) memcpy(pCiphertext, gbuf, ulPlaintextLen);
    memcpy(g->pTag, gbuf + ulPlaintextLen, 16);
    memcpy(g->pIv, gbuf + ulPlaintextLen + 16, 12);
#endif
    *pulCiphertextLen = ulPlaintextLen;
    return CKR_OK;
}

CK_RV C_DecryptMessage(CK_SESSION_HANDLE hSession, CK_VOID_PTR pParameter, CK_ULONG ulParameterLen,
                       CK_BYTE_PTR pAssociatedData, CK_ULONG ulAssociatedDataLen, CK_BYTE_PTR pCiphertext,
                       CK_ULONG ulCiphertextLen, CK_BYTE_PTR pPlaintext, CK_ULONG_PTR pulPlaintextLen)
{
    mbx_resp_t r;
    CK_RV rv = need_session(hSession);
    if (rv) return rv;
    if (ulParameterLen != sizeof(CK_GCM_MESSAGE_PARAMS)) return CKR_MECHANISM_PARAM_INVALID;
    const CK_GCM_MESSAGE_PARAMS *g = pParameter;
    if (g->ulIvLen != 12 || g->ulTagBits != 128 || ulAssociatedDataLen > 64 || ulCiphertextLen > CX3_P11_MAX_REC)
        return CKR_MECHANISM_PARAM_INVALID;
    if (*pulPlaintextLen < ulCiphertextLen) { *pulPlaintextLen = ulCiphertextLen; return CKR_BUFFER_TOO_SMALL; }
    mbx2_gcm_t *p = pb(MBX2_DECRYPT_MESSAGE, hSession, CKM_AES_GCM);
    p->aad_len = (uint32_t)ulAssociatedDataLen;
    memcpy(p->iv, g->pIv, 12);
    memcpy(p->tag, g->pTag, 16);
    if (ulAssociatedDataLen) memcpy(p->aad, pAssociatedData, ulAssociatedDataLen);
    const uint8_t *in = pCiphertext;
    if (((uintptr_t)in & 7u) && ulCiphertextLen) { memcpy(gbuf, pCiphertext, ulCiphertextLen); in = gbuf; }
#if defined(CX_C1C2) && !defined(CX_HOST_TEST)   /* this transport writes nothing to the buffer unless the token answered CKR_OK */
    uint8_t *out = ((uintptr_t)pPlaintext & 7u) ? gbuf : pPlaintext;
#else
    uint8_t *out = gbuf;
#endif
    if (mbx_call(MBX2_DECRYPT_MESSAGE, p, sizeof *p, in, (uint32_t)ulCiphertextLen, out,
                 (uint32_t)ulCiphertextLen, &r))
        return r.rv;
    if (out == gbuf && ulCiphertextLen) memcpy(pPlaintext, gbuf, ulCiphertextLen);
    *pulPlaintextLen = ulCiphertextLen;
    return CKR_OK;
}

CK_RV C_MessageEncryptFinal(CK_SESSION_HANDLE hSession)
{
    mbx_resp_t r;
    CK_RV rv = need_session(hSession);
    if (rv) return rv;
    return mbx_call(MBX2_MSG_FINAL, pb(MBX2_MSG_FINAL, hSession, 0), sizeof(mbx2_plain_t), 0, 0, 0, 0, &r);
}

CK_RV C_MessageDecryptFinal(CK_SESSION_HANDLE hSession) { return C_MessageEncryptFinal(hSession); }

/* ------------------------------------------------------------ boot class */
CK_RV p11_boot_verify_ns(const void *hdr_sig, uint32_t len, uint32_t min_secver, uint32_t *entry)
{
    mbx_resp_t r;
    mbx2_boot_t *p = pb(MBX2_BOOT_VERIFY_NS, 0, 0);
    p->min_security_version = min_secver;
    if (mbx_call(MBX2_BOOT_VERIFY_NS, p, sizeof *p, hdr_sig, len, 0, 0, &r)) return r.rv;
    *entry = r.arg[0];
    return CKR_OK;
}
