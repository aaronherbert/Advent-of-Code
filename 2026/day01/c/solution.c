#include <stdio.h>
#include <stdlib.h>

typedef struct { long long v; long long c; } P;

static int cmpll(const void *a, const void *b) {
    long long x = *(const long long *)a, y = *(const long long *)b;
    return (x > y) - (x < y);
}

static int cmpp(const void *a, const void *b) {
    const P *x = a, *y = b;
    if (x->c != y->c) return (x->c > y->c) - (x->c < y->c);
    return (x->v > y->v) - (x->v < y->v);
}

int main(void) {
    size_t cap = 1024, n = 0;
    long long *a = malloc(cap * sizeof *a);
    long long x;
    while (scanf("%lld", &x) == 1) {
        if (n == cap) {
            cap *= 2;
            a = realloc(a, cap * sizeof *a);
        }
        a[n++] = x;
    }
    qsort(a, n, sizeof *a, cmpll);
    P *p = malloc((n + 1) * sizeof *p);
    size_t m = 0;
    for (size_t i = 0; i < n;) {
        size_t j = i;
        while (j < n && a[j] == a[i]) j++;
        p[m].v = a[i];
        p[m].c = (long long)(j - i);
        m++;
        i = j;
    }
    qsort(p, m, sizeof *p, cmpp);
    long long least = 1, most = 1;
    for (size_t i = 0; i < 3 && i < m; i++) {
        least *= p[i].v;
        most *= p[m - 1 - i].v;
    }
    printf("%lld\n%lld\n", most, least);
    return 0;
}
