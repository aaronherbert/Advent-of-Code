#include <bits/stdc++.h>
using namespace std;
typedef long long ll;

struct Btn { int t; string a, b; ll n; };

static ll applyBtn(ll v, const Btn& bt) {
    string s = to_string(v);
    switch (bt.t) {
    case 0: // append
        if (v == 0) return stoll(bt.a);
        if (s.size() + bt.a.size() > 18) return -1;
        return stoll(s + bt.a);
    case 1: return v * bt.n;
    case 2: return v / bt.n;
    case 3: {
        string r;
        size_t i = 0;
        while (i < s.size()) {
            if (s.compare(i, bt.a.size(), bt.a) == 0) { r += bt.b; i += bt.a.size(); }
            else r += s[i++];
        }
        if (r.size() > 18) return -1;
        return r.empty() ? 0 : stoll(r);
    }
    case 4: {
        if (v == 0) return 0;
        string r;
        ll x = v;
        while (x) { r += char('0' + x % 8); x /= 8; }
        reverse(r.begin(), r.end());
        return stoll(r);
    }
    default:
        return v / 10;
    }
}

int main() {
    string all, line;
    while (getline(cin, line)) all += line + " ";
    vector<Btn> bs;
    size_t p = 0;
    while ((p = all.find('[', p)) != string::npos) {
        size_t q = all.find(']', p);
        string tk = all.substr(p + 1, q - p - 1);
        p = q + 1;
        Btn b{0, "", "", 0};
        if (tk == "oct") b.t = 4;
        else if (tk == "bksp") b.t = 5;
        else if (tk[0] == '*') { b.t = 1; b.n = stoll(tk.substr(1)); }
        else if (tk[0] == '/') { b.t = 2; b.n = stoll(tk.substr(1)); }
        else if (tk.find("->") != string::npos) {
            b.t = 3;
            size_t k = tk.find("->");
            b.a = tk.substr(0, k);
            b.b = tk.substr(k + 2);
        } else { b.t = 0; b.a = tk; }
        bs.push_back(b);
    }
    set<ll> seen = {0};
    vector<ll> fr = {0};
    for (int d = 0; d < 3; d++) {
        vector<ll> nx;
        for (ll v : fr)
            for (auto& b : bs) {
                ll r = applyBtn(v, b);
                if (r < 0) continue;
                if (seen.insert(r).second) nx.push_back(r);
            }
        fr = nx;
    }
    ll s1 = 0;
    for (ll v : seen) s1 += v;
    set<ll> s2 = {0};
    vector<ll> st = {0};
    while (!st.empty()) {
        ll v = st.back();
        st.pop_back();
        for (auto& b : bs) {
            ll r = applyBtn(v, b);
            if (r < 0 || r > 9999) continue;
            if (s2.insert(r).second) st.push_back(r);
        }
    }
    ll t2 = 0;
    for (ll v : s2) t2 += v;
    printf("%lld\n%lld\n", s1, t2);
}
