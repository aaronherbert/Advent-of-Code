import java.io.*;

public class Solution {
    static int dist(int p, int c) {
        int d = ((c - p) % 6 + 6) % 6;
        return d == 0 ? 6 : d;
    }

    public static void main(String[] args) throws IOException {
        String s = new String(System.in.readAllBytes());
        String cols = "roygbv";
        long[] cnt = new long[6];
        long total = 0;
        int p = 0;
        long n = 0;
        for (int i = 0; i < s.length(); i++) {
            int c = cols.indexOf(s.charAt(i));
            if (c < 0) continue;
            cnt[c]++;
            n++;
            total += dist(p, c);
            p = c;
        }
        long total2 = 0;
        p = 0;
        for (long k = 0; k < n; k++) {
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
        System.out.println(total);
        System.out.println(total2);
    }
}
