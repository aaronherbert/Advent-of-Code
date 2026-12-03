using System;
using System.Linq;

var lines = Console.In.ReadToEnd().Split('\n', StringSplitOptions.RemoveEmptyEntries)
    .Select(l => l.Trim()).Where(l => l.Length > 0).ToArray();
int H = lines.Length, W = lines.Max(l => l.Length);
var g = new bool[H, W];
for (int y = 0; y < H; y++)
    for (int x = 0; x < lines[y].Length; x++)
        g[y, x] = lines[y][x] == '#';

long p1 = 0, p2 = 0;
for (int y = 0; y < H; y++)
{
    for (int x = 0; x < W; x++)
    {
        if (!g[y, x]) continue;
        for (int b = 0; b <= x; b++)
        {
            for (int a = 1; x + a < W && y + a + b < H; a++)
            {
                if (g[y + b, x + a] && g[y + b + a, x + a - b] && g[y + a, x - b])
                {
                    p2++;
                    if (b == 0) p1++;
                }
            }
        }
    }
}
Console.WriteLine(p1);
Console.WriteLine(p2);
