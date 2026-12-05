#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef long long ll;
static char btn[64][32];
static int nb = 0;

static ll apply(ll v, const char *b, int limit) {
    char s[64], o[256];
    ll r;
    sprintf(s, "%lld", v);
    if (!strcmp(b, "oct")) {
        sprintf(o, "%llo", v);
        r = strtoll(o, NULL, 10);
    } else if (!strcmp(b, "bksp")) {
        int l = strlen(s);
        if (l <= 1) r = 0;
        else { s[l - 1] = 0; r = atoll(s); }
    } else if (b[0] == '*') {
        r = v * atoll(b + 1);
    } else if (b[0] == '/') {
        ll d = atoll(b + 1);
        if (d == 0) return v;
        r = v / d;
    } else if (strstr(b, "->")) {
        char A[32], B[32];
        const char *p = strstr(b, "->");
        int la = p - b;
        memcpy(A, b, la); A[la] = 0;
        strcpy(B, p + 2);
        int lb = strlen(B);
        int o_i = 0;
        const char *q = s;
        while (*q) {
            if (la > 0 && strncmp(q, A, la) == 0) {
                memcpy(o + o_i, B, lb); o_i += lb; q += la;
            } else o[o_i++] = *q++;
            if (o_i > 100) return v;
        }
        o[o_i] = 0;
        if (o_i > 18) return v;
        r = strtoll(o, NULL, 10);
    } else {
        if (v == 0) strcpy(o, b);
        else { if (strlen(s) + strlen(b) > 18) return v; sprintf(o, "%s%s", s, b); }
        r = strtoll(o, NULL, 10);
    }
    if (limit && r > 9999) return v;
    return r;
}

static int cmp(const void *a, const void *b) {
    ll x = *(const ll *)a, y = *(const ll *)b;
    return x < y ? -1 : x > y;
}

int main(void) {
    int c;
    while ((c = getchar()) != EOF) {
        if (c == '[') {
            int l = 0;
            while ((c = getchar()) != EOF && c != ']') if (l < 31) btn[nb][l++] = c;
            btn[nb][l] = 0;
            nb++;
        }
    }
    size_t cap = 1 << 20, n = 1;
    ll *all = malloc(cap * sizeof(ll));
    all[0] = 0;
    for (int it = 0; it < 3; it++) {
        size_t m = n;
        for (size_t i = 0; i < m; i++)
            for (int j = 0; j < nb; j++) {
                if (n >= cap) { cap *= 2; all = realloc(all, cap * sizeof(ll)); }
                all[n++] = apply(all[i], btn[j], 0);
            }
        qsort(all, n, sizeof(ll), cmp);
        size_t k = 0;
        for (size_t i = 0; i < n; i++)
            if (i == 0 || all[i] != all[i - 1]) all[k++] = all[i];
        n = k;
    }
    ll s1 = 0;
    for (size_t i = 0; i < n; i++) s1 += all[i];

    static char vis[10000];
    static int q[10000];
    int h = 0, t = 0;
    q[t++] = 0; vis[0] = 1;
    ll s2 = 0;
    while (h < t) {
        int v = q[h++];
        s2 += v;
        for (int j = 0; j < nb; j++) {
            ll r = apply(v, btn[j], 1);
            if (r >= 0 && r < 10000 && !vis[r]) { vis[r] = 1; q[t++] = (int)r; }
        }
    }
    printf("%lld\n%lld\n", s1, s2);
    return 0;
}
