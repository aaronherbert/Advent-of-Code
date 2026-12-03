import java.util.*;
import java.io.*;

public class Solution {
    public static void main(String[] args) throws IOException {
        BufferedReader br = new BufferedReader(new InputStreamReader(System.in));
        List<String> lines = new ArrayList<>();
        String s;
        while ((s = br.readLine()) != null) {
            s = s.trim();
            if (!s.isEmpty()) lines.add(s);
        }
        int h = lines.size();
        int w = 0;
        for (String l : lines) w = Math.max(w, l.length());
        boolean[][] g = new boolean[h][w];
        int t = 0;
        for (int i = 0; i < h; i++)
            for (int j = 0; j < lines.get(i).length(); j++)
                if (lines.get(i).charAt(j) == '#') {
                    g[i][j] = true;
                    t++;
                }
        int[] xs = new int[t], ys = new int[t];
        int k = 0;
        for (int i = 0; i < h; i++)
            for (int j = 0; j < w; j++)
                if (g[i][j]) {
                    xs[k] = i;
                    ys[k] = j;
                    k++;
                }
        long p1 = 0;
        for (int a = 0; a < t; a++) {
            int r = xs[a], c = ys[a];
            for (int d = 1; r + d < h && c + d < w; d++) {
                if (g[r][c + d] && g[r + d][c] && g[r + d][c + d]) p1++;
            }
        }
        long p2 = 0;
        for (int a = 0; a < t; a++) {
            int x1 = xs[a], y1 = ys[a];
            for (int b = 0; b < t; b++) {
                if (a == b) continue;
                int x2 = xs[b], y2 = ys[b];
                int dx = x2 - x1, dy = y2 - y1;
                int x3 = x2 - dy, y3 = y2 + dx;
                if (x3 < 0 || x3 >= h || y3 < 0 || y3 >= w || !g[x3][y3]) continue;
                int x4 = x1 - dy, y4 = y1 + dx;
                if (x4 < 0 || x4 >= h || y4 < 0 || y4 >= w || !g[x4][y4]) continue;
                p2++;
            }
        }
        System.out.println(p1);
        System.out.println(p2 / 4);
    }
}
