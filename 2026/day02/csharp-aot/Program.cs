using System;

string s = Console.In.ReadToEnd();
string cols = "roygbv";
var prog = new System.Collections.Generic.List<int>();
foreach (char ch in s)
{
    int i = cols.IndexOf(ch);
    if (i >= 0) prog.Add(i);
}

long total1 = 0;
int p = 0;
foreach (int c in prog)
{
    int d = ((c - p) % 6 + 6) % 6;
    if (d == 0) d = 6;
    total1 += d;
    p = c;
}

int[] cnt = new int[6];
foreach (int c in prog) cnt[c]++;
long total2 = 0;
p = 0;
for (int step = 0; step < prog.Count; step++)
{
    int best = -1, bd = 0;
    for (int c = 0; c < 6; c++)
    {
        if (cnt[c] == 0) continue;
        int d = ((c - p) % 6 + 6) % 6;
        if (d == 0) d = 6;
        if (d > bd) { bd = d; best = c; }
    }
    cnt[best]--;
    total2 += bd;
    p = best;
}

Console.WriteLine(total1);
Console.WriteLine(total2);
