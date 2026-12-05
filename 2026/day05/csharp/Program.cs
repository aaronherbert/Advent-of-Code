using System.Numerics;
using System.Text.RegularExpressions;

var text = Console.In.ReadToEnd();
var btns = new List<string>();
foreach (Match m in Regex.Matches(text, @"\[([^\]]*)\]")) btns.Add(m.Groups[1].Value);

BigInteger Apply(BigInteger v, string b)
{
    if (b == "oct")
    {
        if (v.IsZero) return v;
        var sb = new System.Text.StringBuilder();
        var x = v;
        while (x > 0) { sb.Insert(0, (char)('0' + (int)(x % 8))); x /= 8; }
        return BigInteger.Parse(sb.ToString());
    }
    if (b == "bksp") return v / 10;
    if (b[0] == '*') return v * BigInteger.Parse(b.Substring(1));
    if (b[0] == '/') return v / BigInteger.Parse(b.Substring(1));
    int idx = b.IndexOf("->");
    if (idx > 0)
    {
        var s = v.ToString().Replace(b.Substring(0, idx), b.Substring(idx + 2));
        return BigInteger.Parse(s);
    }
    if (v.IsZero) return BigInteger.Parse(b);
    return BigInteger.Parse(v.ToString() + b);
}

// Part 1
var seen1 = new HashSet<BigInteger> { 0 };
var frontier = new HashSet<BigInteger> { 0 };
for (int d = 0; d < 3; d++)
{
    var next = new HashSet<BigInteger>();
    foreach (var v in frontier)
        foreach (var b in btns)
            next.Add(Apply(v, b));
    foreach (var n in next) seen1.Add(n);
    frontier = next;
}
BigInteger s1 = 0;
foreach (var v in seen1) s1 += v;

// Part 2
BigInteger limit = 10000;
var seen2 = new HashSet<BigInteger> { 0 };
var q = new Queue<BigInteger>();
q.Enqueue(0);
while (q.Count > 0)
{
    var v = q.Dequeue();
    foreach (var b in btns)
    {
        var n = Apply(v, b);
        if (n >= limit) continue;
        if (seen2.Add(n)) q.Enqueue(n);
    }
}
BigInteger s2 = 0;
foreach (var v in seen2) s2 += v;

Console.WriteLine(s1);
Console.WriteLine(s2);
