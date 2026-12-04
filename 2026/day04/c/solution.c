#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static char *tmp;

static long minp(const char *s, long n) {
    for (long p = 1; p < n; p++) {
        memset(tmp, 0, p);
        int ok = 1;
        long r = 0;
        for (long i = 0; i < n; i++) {
            char c = s[i];
            if (c != '?') {
                if (!tmp[r]) tmp[r] = c;
                else if (tmp[r] != c) { ok = 0; break; }
            }
            if (++r == p) r = 0;
        }
        if (ok) return p;
    }
    return n > 0 ? n : 0;
}

int main(void) {
    size_t cap = 1 << 16, len = 0;
    char *buf = malloc(cap);
    size_t r;
    while ((r = fread(buf + len, 1, cap - len, stdin)) > 0) {
        len += r;
        if (len == cap) { cap *= 2; buf = realloc(buf, cap); }
    }
    tmp = malloc(len + 2);
    char *all = malloc(len + 1);
    long alln = 0;
    long total = 0;
    size_t i = 0;
    while (i < len) {
        size_t j = i;
        while (j < len && buf[j] != '\n' && buf[j] != '\r') j++;
        long n = j - i;
        if (n > 0) {
            total += minp(buf + i, n);
            memcpy(all + alln, buf + i, n);
            alln += n;
        }
        i = j + 1;
    }
    long p2 = minp(all, alln);
    printf("%ld\n%ld\n", total, p2);
    return 0;
}
