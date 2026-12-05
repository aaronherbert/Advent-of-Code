using System.Text.RegularExpressions;

var text = Console.In.ReadToEnd();
var btns = new List<string>();
foreach (Match m in Regex.Matches(text, @"\[([^\]]+)\]")) btns.Add(m.Groups[1].Value);

long Apply(long v, string b)
{
    if (b == "oct") return long.Parse(Convert.ToString(v, 8));
    if (b == "bksp") return v / 10;
    if (b[0] == '*') return v * long.Parse(b.Substring(1));
    if (b[0] == '/') return v / long.Parse(b.Substring(1));
    int i = b.IndexOf("->");
    if (i > 0)
    {
        string a = b.Substring(0, i), c = b.Substring(i + 2);
        string r = v.ToString().Replace(a, c);
        return long.Parse(r);
    }
    if (v == 0) return long.Parse(b);
    return long.Parse(v.ToString() + b);
}

// Part 1
var seen = new HashSet<long> { 0 };
var frontier = new List<long> { 0 };
for (int step = 0; step < 3; step++)
{
    var next = new List<long>();
    foreach (var v in frontier)
        foreach (var b in btns)
        {
            long n = Apply(v, b);
            if (seen.Add(n)) next.Add(n);
        }
    frontier = next;
}
long s1 = 0;
foreach (var v in seen) s1 += v;

// Part 2
var seen2 = new HashSet<long> { 0 };
var q = new Queue<long>();
q.Enqueue(0);
while (q.Count > 0)
{
    long v = q.Dequeue();
    foreach (var b in btns)
    {
        long n = Apply(v, b);
        if (n > 9999) continue;
        if (seen2.Add(n)) q.Enqueue(n);
    }
}
long s2 = 0;
foreach (var v in seen2) s2 += v;

Console.WriteLine(s1);
Console.WriteLine(s2);
