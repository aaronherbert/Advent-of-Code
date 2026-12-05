import java.util.*;
import java.util.regex.*;
import java.io.*;

public class Solution {
    static List<String> btn = new ArrayList<>();

    static long apply(long v, String b, long limit) {
        long r;
        String s = Long.toString(v);
        if (b.equals("oct")) {
            r = Long.parseLong(Long.toOctalString(v));
        } else if (b.equals("bksp")) {
            r = v / 10;
        } else if (b.startsWith("*")) {
            r = v * Long.parseLong(b.substring(1));
        } else if (b.startsWith("/")) {
            r = v / Long.parseLong(b.substring(1));
        } else if (b.contains("->")) {
            int i = b.indexOf("->");
            r = Long.parseLong(s.replace(b.substring(0, i), b.substring(i + 2)));
        } else {
            if (v == 0) r = Long.parseLong(b);
            else {
                String t = s + b;
                if (t.length() > 18) return v;
                r = Long.parseLong(t);
            }
        }
        if (r > limit) return v;
        return r;
    }

    public static void main(String[] args) throws IOException {
        String in = new String(System.in.readAllBytes());
        Matcher m = Pattern.compile("\\[([^\\]]*)\\]").matcher(in);
        while (m.find()) btn.add(m.group(1).trim());

        Set<Long> seen = new HashSet<>();
        Set<Long> cur = new HashSet<>();
        cur.add(0L);
        seen.add(0L);
        for (int d = 0; d < 3; d++) {
            Set<Long> nxt = new HashSet<>();
            for (long v : cur)
                for (String b : btn) nxt.add(apply(v, b, Long.MAX_VALUE));
            seen.addAll(nxt);
            cur = nxt;
        }
        long s1 = 0;
        for (long v : seen) s1 += v;

        Set<Long> vis = new HashSet<>();
        ArrayDeque<Long> q = new ArrayDeque<>();
        vis.add(0L);
        q.add(0L);
        while (!q.isEmpty()) {
            long v = q.poll();
            for (String b : btn) {
                long r = apply(v, b, 9999);
                if (vis.add(r)) q.add(r);
            }
        }
        long s2 = 0;
        for (long v : vis) s2 += v;
        System.out.println(s1);
        System.out.println(s2);
    }
}
