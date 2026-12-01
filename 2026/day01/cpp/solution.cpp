#include <bits/stdc++.h>
using namespace std;

int main() {
    map<long long, long long> cnt;
    long long x;
    while (cin >> x) cnt[x]++;
    vector<pair<long long, long long>> v;
    for (auto& [id, c] : cnt) v.push_back({c, id});
    sort(v.begin(), v.end());
    long long lo = 1, hi = 1;
    int n = v.size();
    for (int i = 0; i < 3 && i < n; i++) {
        lo *= v[i].second;
        hi *= v[n - 1 - i].second;
    }
    cout << hi << "\n" << lo << "\n";
}
