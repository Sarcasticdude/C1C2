/* nettest - TCP listener for throughput tests on the board (the image's nc cannot listen).
 *   nettest sink <port>          accept one connection, discard what arrives, report the rate
 *   nettest source <port> <MB>   accept one connection, send <MB> megabytes of zeros
 * Build: make (static, riscv64 Linux). On the server: nc <board> <port> < file, or > /dev/null. */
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
    if (argc < 3) { fprintf(stderr, "usage: nettest sink <port> | source <port> <MB>\n"); return 2; }
    int src = !strcmp(argv[1], "source"), one = 1;
    long long want = src && argc > 3 ? atoll(argv[3]) << 20 : 0, n = 0;
    int l = socket(AF_INET, SOCK_STREAM, 0);
    struct sockaddr_in a = { .sin_family = AF_INET, .sin_port = htons(atoi(argv[2])), .sin_addr.s_addr = INADDR_ANY };
    setsockopt(l, SOL_SOCKET, SO_REUSEADDR, &one, sizeof one);
    if (bind(l, (struct sockaddr *)&a, sizeof a) || listen(l, 1)) { perror("listen"); return 1; }
    int c = accept(l, 0, 0);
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
