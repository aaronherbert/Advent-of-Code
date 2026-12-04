import java.io.*;
import java.util.*;

public class Solution {
    static int[] stamp;
    static char[] rep;
    static int stampId = 0;

    static int minPeriod(String s) {
        int n = s.length();
        if (n == 0) return 0;
        if (stamp == null || stamp.length < n + 1) {
            stamp = new int[n + 1];
            rep = new char[n + 1];
            stampId = 0;
        }
        for (int p = 1; p <= n; p++) {
            stampId++;
            boolean ok = true;
            int r = 0;
            for (int i = 0; i < n; i++) {
                char c = s.charAt(i);
                if (c != '?') {
                    if (stamp[r] != stampId) {
                        stamp[r] = stampId;
                        rep[r] = c;
                    } else if (rep[r] != c) {
                        ok = false;
                        break;
                    }
                }
                r++;
                if (r == p) r = 0;
            }
            if (ok) return p;
        }
        return n;
    }

    public static void main(String[] args) throws IOException {
        BufferedReader br = new BufferedReader(new InputStreamReader(System.in));
        String line;
        long total = 0;
        StringBuilder all = new StringBuilder();
        while ((line = br.readLine()) != null) {
            line = line.trim();
            if (line.isEmpty()) continue;
            all.append(line);
            total += minPeriod(line);
        }
        System.out.println(total);
        System.out.println(minPeriod(all.toString()));
    }
}
