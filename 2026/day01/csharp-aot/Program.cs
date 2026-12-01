var text = Console.In.ReadToEnd();
var counts = new Dictionary<long, int>();
foreach (var tok in text.Split((char[])null, StringSplitOptions.RemoveEmptyEntries))
{
    long v = long.Parse(tok);
    counts[v] = counts.GetValueOrDefault(v) + 1;
}
var list = counts.ToList();
list.Sort((a, b) => b.Value != a.Value ? b.Value.CompareTo(a.Value) : a.Key.CompareTo(b.Key));
long p1 = 1, p2 = 1;
for (int i = 0; i < 3 && i < list.Count; i++) p1 *= list[i].Key;
for (int i = 0; i < 3 && i < list.Count; i++) p2 *= list[list.Count - 1 - i].Key;
Console.WriteLine(p1);
Console.WriteLine(p2);
