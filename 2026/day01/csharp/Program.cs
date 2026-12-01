using System.Linq;

var tokens = Console.In.ReadToEnd().Split((char[])null, StringSplitOptions.RemoveEmptyEntries);
var counts = new Dictionary<long, int>();
foreach (var t in tokens)
{
    long v = long.Parse(t);
    counts[v] = counts.GetValueOrDefault(v) + 1;
}
long p1 = 1, p2 = 1;
foreach (var kv in counts.OrderByDescending(k => k.Value).Take(3)) p1 *= kv.Key;
foreach (var kv in counts.OrderBy(k => k.Value).Take(3)) p2 *= kv.Key;
Console.WriteLine(p1);
Console.WriteLine(p2);
