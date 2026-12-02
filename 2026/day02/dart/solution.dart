import 'dart:io';

void main() {
  final sb = StringBuffer();
  String? line;
  while ((line = stdin.readLineSync()) != null) {
    sb.write(line!.trim());
  }
  const colors = 'roygbv';
  final prog = <int>[];
  for (final ch in sb.toString().split('')) {
    final i = colors.indexOf(ch);
    if (i >= 0) prog.add(i);
  }
  int dist(int from, int to) {
    final d = (to - from) % 6;
    return d == 0 ? 6 : d;
  }

  int pos = 0;
  int total = 0;
  for (final c in prog) {
    total += dist(pos, c);
    pos = c;
  }
  final cnt = List<int>.filled(6, 0);
  for (final c in prog) {
    cnt[c]++;
  }
  pos = 0;
  int total2 = 0;
  for (int k = 0; k < prog.length; k++) {
    for (int d = 6; d >= 1; d--) {
      final c = (pos + d) % 6;
      if (cnt[c] > 0) {
        cnt[c]--;
        total2 += d;
        pos = c;
        break;
      }
    }
  }
  print(total);
  print(total2);
}
