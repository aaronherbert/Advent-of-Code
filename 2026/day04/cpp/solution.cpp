#include <bits/stdc++.h>
using namespace std;

static long long minPeriod(const string& s) {
    int n = s.size();
    if (n == 0) return 0;
    vector<char> r(n);
    for (int p = 1; p < n; p++) {
        fill(r.begin(), r.begin() + p, 0);
        bool ok = true;
        int j = 0;
        for (int i = 0; i < n; i++) {
            char c = s[i];
            if (c != '?') {
                if (r[j] == 0) r[j] = c;
                else if (r[j] != c) { ok = false; break; }
            }
            if (++j == p) j = 0;
        }
        if (ok) return p;
    }
    return n;
}

int main() {
    string line, all;
    long long t1 = 0;
    while (getline(cin, line)) {
        while (!line.empty() && isspace((unsigned char)line.back())) line.pop_back();
        if (line.empty()) continue;
        t1 += minPeriod(line);
        all += line;
    }
    printf("%lld\n%lld\n", t1, minPeriod(all));
}
