var s = Console.In.ReadToEnd();
const string order = "roygbv";
var prog = new List<int>();
foreach (char ch in s)
{
    int i = order.IndexOf(ch);
    if (i >= 0) prog.Add(i);
}

long p1 = 0;
int pos = 0;
foreach (int c in prog)
{
    p1 += (c - pos + 5) % 6 + 1;
    pos = c;
}

var cnt = new int[6];
foreach (int c in prog) cnt[c]++;
long p2 = 0;
pos = 0;
for (int k = 0; k < prog.Count; k++)
{
    for (int d = 6; d >= 1; d--)
    {
        int c = (pos + d) % 6;
        if (cnt[c] > 0)
        {
            cnt[c]--;
            p2 += d;
            pos = c;
            break;
        }
    }
}

Console.WriteLine(p1);
Console.WriteLine(p2);
