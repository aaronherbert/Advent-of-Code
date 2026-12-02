#include <bits/stdc++.h>
using namespace std;

int main() {
    string s, all;
    while (cin >> s) all += s;
    const string cols = "roygbv";
    vector<int> prog;
    for (char ch : all) {
        size_t k = cols.find(ch);
        if (k != string::npos) prog.push_back((int)k);
    }
    long long t1 = 0;
    int p = 0;
    long long cnt[6] = {0};
    for (int c : prog) {
        int d = ((c - p) % 6 + 6) % 6;
        if (d == 0) d = 6;
        t1 += d;
        p = c;
        cnt[c]++;
    }
    long long t2 = 0;
    p = 0;
    long long n = prog.size();
    for (long long i = 0; i < n; i++) {
        for (int d = 6; d >= 1; d--) {
            int c = (p + d) % 6;
            if (cnt[c] > 0) {
                cnt[c]--;
                t2 += d;
                p = c;
                break;
            }
        }
    }
    printf("%lld\n%lld\n", t1, t2);
}
