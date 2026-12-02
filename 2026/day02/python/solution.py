import sys

def main():
    s = sys.stdin.read().strip()
    idx = {ch: i for i, ch in enumerate("roygbv")}
    prog = [idx[ch] for ch in s if ch in idx]

    p = 0
    total = 0
    for c in prog:
        d = (c - p) % 6
        total += d if d else 6
        p = c
    print(total)

    cnt = [0] * 6
    for c in prog:
        cnt[c] += 1
    p = 0
    total = 0
    left = len(prog)
    while left > 0:
        if cnt[p] > 0:
            total += 6 * cnt[p]
            left -= cnt[p]
            cnt[p] = 0
        else:
            best = -1
            for q in range(6):
                if cnt[q] > 0:
                    d = (q - p) % 6
                    if d > best:
                        best = d
                        bq = q
            total += best + 6 * (cnt[bq] - 1)
            left -= cnt[bq]
            cnt[bq] = 0
            p = bq
    print(total)

main()
