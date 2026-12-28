/* nettest - TCP listener for throughput tests on the board (the image's nc cannot listen).
 *   nettest sink <port>          accept one connection, discard what arrives, report the rate
 *   nettest source <port> <MB>   accept one connection, send <MB> megabytes of zeros
 *   nettest udpecho <port>       send every datagram back to its sender (until killed)
 *   nettest tcpecho <port>       accept one connection, send back what arrives, until it closes
 * Build: make (static, riscv64 Linux). On the server: nc <board> <port> < file, or > /dev/null;
 * the echo modes are driven by drive.py. They measure what the relay will need of this core:
 * every byte in and out of the network stack once. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <time.h>
#include <arpa/inet.h>
#include <sys/socket.h>

static double now(void) { struct timespec t; clock_gettime(CLOCK_MONOTONIC, &t); return t.tv_sec + t.tv_nsec * 1e-9; }

int main(int argc, char **argv)
{
    static char buf[65536];
    if (argc < 3) { fprintf(stderr, "usage: nettest sink <port> | source <port> <MB> | udpecho <port> | tcpecho <port>\n"); return 2; }
    int src = !strcmp(argv[1], "source"), one = 1;
    if (!strcmp(argv[1], "udpecho")) {
        int u = socket(AF_INET, SOCK_DGRAM, 0), big = 1 << 20;
        struct sockaddr_in ua = { .sin_family = AF_INET, .sin_port = htons(atoi(argv[2])), .sin_addr.s_addr = INADDR_ANY }, from;
        setsockopt(u, SOL_SOCKET, SO_RCVBUF, &big, sizeof big);
        if (bind(u, (struct sockaddr *)&ua, sizeof ua)) { perror("bind"); return 1; }
        for (;;) {
            socklen_t fl = sizeof from;
            ssize_t k = recvfrom(u, buf, sizeof buf, 0, (struct sockaddr *)&from, &fl);
            if (k > 0) sendto(u, buf, (size_t)k, 0, (struct sockaddr *)&from, fl);
        }
    }
    long long want = src && argc > 3 ? atoll(argv[3]) << 20 : 0, n = 0;
    int l = socket(AF_INET, SOCK_STREAM, 0);
    struct sockaddr_in a = { .sin_family = AF_INET, .sin_port = htons(atoi(argv[2])), .sin_addr.s_addr = INADDR_ANY };
    setsockopt(l, SOL_SOCKET, SO_REUSEADDR, &one, sizeof one);
    if (bind(l, (struct sockaddr *)&a, sizeof a) || listen(l, 1)) { perror("listen"); return 1; }
    int c = accept(l, 0, 0);
    if (!strcmp(argv[1], "tcpecho")) {
        ssize_t k;
        setsockopt(c, IPPROTO_TCP, 1 /* TCP_NODELAY */, &one, sizeof one);
        while ((k = read(c, buf, sizeof buf)) > 0)
            for (ssize_t o = 0, w; o < k; o += w) if ((w = write(c, buf + o, (size_t)(k - o))) <= 0) return 1;
        return 0;
    }
    if (c < 0) { perror("accept"); return 1; }
    double t0 = now();
    for (;;) {
        long r = src ? write(c, buf, want - n < (long long)sizeof buf ? (size_t)(want - n) : sizeof buf)
                     : read(c, buf, sizeof buf);
        if (r <= 0) break;
        n += r;
        if (src && n >= want) break;
    }
    if (src) shutdown(c, SHUT_WR), read(c, buf, 1);
    double dt = now() - t0;
    printf("%s: %lld bytes in %.2f s = %.2f Mbit/s (%.0f kB/s)\n", argv[1], n, dt, n * 8e-6 / dt, n / 1e3 / dt);
    return 0;
}
