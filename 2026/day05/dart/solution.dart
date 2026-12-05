import 'dart:io';

int? apply(int v, String b) {
  if (b == 'oct') return int.parse(v.toRadixString(8));
  if (b == 'bksp') return v ~/ 10;
  if (b.startsWith('*')) return v * int.parse(b.substring(1));
  if (b.startsWith('/')) return v ~/ int.parse(b.substring(1));
  if (b.contains('->')) {
    var p = b.split('->');
    return int.parse(v.toString().replaceAll(p[0], p[1]));
  }
  if (v == 0) return int.parse(b);
  return int.parse('$v$b');
}

void main() {
  var sb = StringBuffer();
  String? line;
  while ((line = stdin.readLineSync()) != null) {
    sb.write(line);
    sb.write(' ');
  }
  var btns = RegExp(r'\[([^\]]*)\]')
      .allMatches(sb.toString())
      .map((m) => m.group(1)!)
      .toList();

  var all = <int>{0};
  for (int i = 0; i < 3; i++) {
    var next = <int>{...all};
    for (var v in all) {
      for (var b in btns) {
        var r = apply(v, b);
        if (r != null) next.add(r);
      }
    }
    all = next;
  }
  int p1 = all.fold(0, (a, b) => a + b);

  var seen = <int>{0};
  var stack = <int>[0];
  while (stack.isNotEmpty) {
    var v = stack.removeLast();
    for (var b in btns) {
      var r = apply(v, b);
      if (r != null && r <= 9999 && seen.add(r)) stack.add(r);
    }
  }
  int p2 = seen.fold(0, (a, b) => a + b);
  print(p1);
  print(p2);
}
