import 'dart:io';

void main() {
  final g = <String>[];
  String? line;
  while ((line = stdin.readLineSync()) != null) {
    final t = line!.trim();
    if (t.isNotEmpty) g.add(t);
  }
  final h = g.length;
  final w = g[0].length;
  final grid = List.generate(h, (r) => List<bool>.generate(w, (c) => g[r][c] == '#'));
  int p1 = 0, p2 = 0;
  for (int r = 0; r < h; r++) {
    for (int c = 0; c < w; c++) {
      if (!grid[r][c]) continue;
      for (int a = 1; c + a < w && r + a < h; a++) {
        for (int b = 0; b <= c && r + a + b < h && r + b < h; b++) {
          // corners: p+v, p+w, p+v+w
          final x1 = c + a, y1 = r + b;
          final x2 = c - b, y2 = r + a;
          final x3 = c + a - b, y3 = r + a + b;
          if (x3 >= w) continue;
          if (grid[y1][x1] && grid[y2][x2] && grid[y3][x3]) {
            p2++;
            if (b == 0) p1++;
          }
        }
      }
    }
  }
  print(p1);
  print(p2);
}
