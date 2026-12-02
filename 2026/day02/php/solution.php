<?php
$s = trim(stream_get_contents(STDIN));
$map = ['r'=>0,'o'=>1,'y'=>2,'g'=>3,'b'=>4,'v'=>5];
$cnt = array_fill(0, 6, 0);
$cur = 0;
$total = 0;
$n = strlen($s);
for ($i = 0; $i < $n; $i++) {
    if (!isset($map[$s[$i]])) continue;
    $t = $map[$s[$i]];
    $cnt[$t]++;
    $d = ($t - $cur + 6) % 6;
    if ($d == 0) $d = 6;
    $total += $d;
    $cur = $t;
}
echo $total, PHP_EOL;

$total2 = 0;
$cur = 0;
$left = array_sum($cnt);
while ($left > 0) {
    for ($d = 6; $d >= 1; $d--) {
        $t = ($cur + $d) % 6;
        if ($cnt[$t] > 0) {
            $cnt[$t]--;
            $total2 += $d;
            $cur = $t;
            break;
        }
    }
    $left--;
}
echo $total2, PHP_EOL;
