#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(void) {
    size_t cap = 1 << 16, n = 0;
    char *buf = malloc(cap);
    size_t r;
    while ((r = fread(buf + n, 1, cap - n, stdin)) > 0) {
        n += r;
        if (n == cap) {
            cap *= 2;
            buf = realloc(buf, cap);
        }
    }
    buf[n] = 0;
    int H = 0, W = 0;
    char *p = buf;
    while (*p) {
        char *e = strchr(p, '\n');
        int len = e ? (int)(e - p) : (int)strlen(p);
        if (len > 0 && p[len - 1] == '\r') len--;
        if (len > 0) {
            H++;
            if (len > W) W = len;
        }
        if (!e) break;
        p = e + 1;
    }
    char *g = calloc((size_t)H * W + 1, 1);
    p = buf;
    int row = 0;
    while (*p && row < H) {
        char *e = strchr(p, '\n');
        int len = e ? (int)(e - p) : (int)strlen(p);
        if (len > 0 && p[len - 1] == '\r') len--;
        if (len > 0) {
            for (int i = 0; i < len; i++) g[row * W + i] = p[i] == '#';
            row++;
        }
        if (!e) break;
        p = e + 1;
    }
    long long p1 = 0, p2 = 0;
    int M = H > W ? H : W;
    for (int y = 0; y < H; y++)
        for (int x = 0; x < W; x++) {
            if (!g[y * W + x]) continue;
            for (int a = 1; a < M; a++) {
                if (x + a >= W && y + a >= H) break;
                for (int b = 0; b < M; b++) {
                    if (y + a + b >= H) break;
                    if (x + a >= W) break;
                    if (x - b < 0) break;
                    if (!g[(y + b) * W + x + a]) continue;
                    if (!g[(y + a) * W + x - b]) continue;
                    if (!g[(y + a + b) * W + x + a - b]) continue;
                    p2++;
                    if (b == 0) p1++;
                }
            }
        }
    printf("%lld\n%lld\n", p1, p2);
    return 0;
}
