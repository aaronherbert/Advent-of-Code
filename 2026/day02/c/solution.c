#include <stdio.h>
#include <string.h>

int main(void) {
    static char buf[1 << 24];
    size_t n = fread(buf, 1, sizeof(buf) - 1, stdin);
    buf[n] = 0;
    const char *map = "roygbv";
    long long cnt[6] = {0};
    long long total = 0;
    int p = 0;
    for (size_t i = 0; i < n; i++) {
        char *q = strchr(map, buf[i]);
        if (!buf[i] || !q) continue;
        int c = q - map;
        cnt[c]++;
        int d = ((c - p) % 6 + 6) % 6;
        if (d == 0) d = 6;
        total += d;
        p = c;
    }
    long long total2 = 0;
    long long m = 0;
    for (int i = 0; i < 6; i++) m += cnt[i];
    p = 0;
    for (long long s = 0; s < m; s++) {
        for (int d = 6; d >= 1; d--) {
            int c = (p + d) % 6;
            if (cnt[c] > 0) {
                cnt[c]--;
                total2 += d;
                p = c;
                break;
            }
        }
    }
    printf("%lld\n%lld\n", total, total2);
    return 0;
}
