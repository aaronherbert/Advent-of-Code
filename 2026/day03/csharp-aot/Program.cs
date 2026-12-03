using System;
using System.Linq;

class P
{
    static void Main()
    {
        var lines = Console.In.ReadToEnd().Split('\n').Select(l => l.TrimEnd('\r')).Where(l => l.Length > 0).ToArray();
        int H = lines.Length;
        int W = lines.Max(l => l.Length);
        var g = new bool[H * W];
        for (int r = 0; r < H; r++)
            for (int c = 0; c < lines[r].Length; c++)
                g[r * W + c] = lines[r][c] == '#';
        long p1 = 0, p2 = 0;
        int m = Math.Min(H, W);
        for (int s = 1; s < m; s++)
        {
            for (int a = 0; a < s; a++)
            {
                // corner offsets relative to r*W+c
                int o1 = a;
                int o2 = a * W + s;
                int o3 = s * W + s - a;
                int o4 = (s - a) * W;
                long cnt = 0;
                for (int r = 0; r + s < H; r++)
                {
                    int bse = r * W;
                    for (int c = 0; c + s < W; c++)
                    {
                        int i = bse + c;
                        if (g[i + o1] && g[i + o2] && g[i + o3] && g[i + o4]) cnt++;
                    }
                }
                p2 += cnt;
                if (a == 0) p1 += cnt;
            }
        }
        Console.WriteLine(p1);
        Console.WriteLine(p2);
    }
}
