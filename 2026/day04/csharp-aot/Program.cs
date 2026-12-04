using System;
using System.Collections.Generic;

class Program
{
    static int Solve(string s)
    {
        int n = s.Length;
        if (n == 0) return 0;
        var known = new List<int>();
        for (int i = 0; i < n; i++) if (s[i] != '?') known.Add(i);
        int[] idx = known.ToArray();
        int[] st = new int[n + 1];
        char[] c = new char[n + 1];
        int stamp = 0;
        for (int p = 1; p < n; p++)
        {
            stamp++;
            bool ok = true;
            foreach (int i in idx)
            {
                int r = i % p;
                char ch = s[i];
                if (st[r] != stamp) { st[r] = stamp; c[r] = ch; }
                else if (c[r] != ch) { ok = false; break; }
            }
            if (ok) return p;
        }
        return n;
    }

    static void Main()
    {
        var lines = Console.In.ReadToEnd().Split('\n');
        long total = 0;
        var sb = new System.Text.StringBuilder();
        foreach (var raw in lines)
        {
            var l = raw.Trim();
            if (l.Length == 0) continue;
            total += Solve(l);
            sb.Append(l);
        }
        Console.WriteLine(total);
        Console.WriteLine(Solve(sb.ToString()));
    }
}
