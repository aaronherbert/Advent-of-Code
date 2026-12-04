var lines = Console.In.ReadToEnd().Split('\n', StringSplitOptions.RemoveEmptyEntries)
    .Select(l => l.Trim()).Where(l => l.Length > 0).ToArray();

static int Solve(string s)
{
    int n = s.Length;
    if (n == 0) return 0;
    var slot = new char[n + 1];
    for (int p = 1; p <= n; p++)
    {
        Array.Clear(slot, 0, p);
        bool ok = true;
        int r = 0;
        for (int i = 0; i < n && ok; i++)
        {
            char c = s[i];
            if (c != '?')
            {
                if (slot[r] == 0) slot[r] = c;
                else if (slot[r] != c) ok = false;
            }
            if (++r == p) r = 0;
        }
        if (ok) return p;
    }
    return n;
}

long total = 0;
foreach (var l in lines) total += Solve(l);
Console.WriteLine(total);
Console.WriteLine(Solve(string.Concat(lines)));
