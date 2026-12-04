<?php
function solve(string $s): int {
    $n = strlen($s);
    $pos = [];
    $ch = [];
    for ($i = 0; $i < $n; $i++) {
        if ($s[$i] !== '?') {
            $pos[] = $i;
            $ch[] = $s[$i];
        }
    }
    $k = count($pos);
    if ($k === 0) return 1;
    $stamp = array_fill(0, $n + 1, 0);
    $val = array_fill(0, $n + 1, '');
    for ($p = 1; $p <= $n; $p++) {
        $ok = true;
        for ($j = 0; $j < $k; $j++) {
            $r = $pos[$j] % $p;
            if ($stamp[$r] !== $p) {
                $stamp[$r] = $p;
                $val[$r] = $ch[$j];
            } elseif ($val[$r] !== $ch[$j]) {
                $ok = false;
                break;
            }
        }
        if ($ok) return $p;
    }
    return $n;
}

$lines = preg_split('/\R/', trim(stream_get_contents(STDIN)));
$total = 0;
$all = '';
foreach ($lines as $l) {
    $l = trim($l);
    if ($l === '') continue;
    $total += solve($l);
    $all .= $l;
}
echo $total, PHP_EOL, solve($all), PHP_EOL;
