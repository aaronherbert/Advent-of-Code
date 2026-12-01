import 'dart:io';

void main() {
  final counts = <int, int>{};
  String? line;
  while ((line = stdin.readLineSync()) != null) {
    final t = line!.trim();
    if (t.isEmpty) continue;
    final v = int.parse(t);
    counts[v] = (counts[v] ?? 0) + 1;
  }
  final entries = counts.entries.toList()
    ..sort((a, b) {
      final c = b.value.compareTo(a.value);
      return c != 0 ? c : a.key.compareTo(b.key);
    });
  var p1 = 1;
  for (var i = 0; i < 3 && i < entries.length; i++) {
    p1 *= entries[i].key;
  }
  var p2 = 1;
  for (var i = 0; i < 3 && i < entries.length; i++) {
    p2 *= entries[entries.length - 1 - i].key;
  }
  print(p1);
  print(p2);
}
