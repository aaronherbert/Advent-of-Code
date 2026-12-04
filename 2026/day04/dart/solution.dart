import 'dart:io';
import 'dart:typed_data';

int minPeriod(String s) {
  final n = s.length;
  if (n == 0) return 0;
  final c = s.codeUnits;
  final stamp = Int32List(n + 1);
  final val = Int32List(n + 1);
  const q = 63; // '?'
  for (int p = 1; p < n; p++) {
    bool ok = true;
    int j = 0;
    for (int i = 0; i < n; i++) {
      final ch = c[i];
      if (ch != q) {
        if (stamp[j] != p) {
          stamp[j] = p;
          val[j] = ch;
        } else if (val[j] != ch) {
          ok = false;
          break;
        }
      }
      j++;
      if (j == p) j = 0;
    }
    if (ok) return p;
  }
  return n;
}

void main() {
  final lines = <String>[];
  String? l;
  while ((l = stdin.readLineSync()) != null) {
    final t = l!.trim();
    if (t.isNotEmpty) lines.add(t);
  }
  int total = 0;
  for (final s in lines) {
    total += minPeriod(s);
  }
  print(total);
  print(minPeriod(lines.join()));
}
