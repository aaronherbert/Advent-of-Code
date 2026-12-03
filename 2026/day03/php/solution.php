<?php
$lines = preg_split('/\R/', trim(stream_get_contents(STDIN)));
$H = count($lines);
$W = 0;
foreach ($lines as $l) $W = max($W, strlen($l));
$g = array_fill(0, $W * $H, 0);
$trees = [];
for ($y = 0; $y < $H; $y++) {
    $l = $lines[$y];
    for ($x = 0, $n = strlen($l); $x < $n; $x++) {
        if ($l[$x] === '#') {
            $g[$y * $W + $x] = 1;
            $trees[] = [$x, $y];
        }
    }
}
$p1 = 0;
$p2 = 0;
foreach ($trees as [$x, $y]) {
    for ($a = 1; $x + $a < $W && $y + $a < $H; $a++) {
        for ($b = 0; $b <= $x && $y + $a + $b < $H; $b++) {
            if (!$g[($y + $b) * $W + $x + $a]) continue;
            if (!$g[($y + $a) * $W + $x - $b]) continue;
            if (!$g[($y + $a + $b) * $W + $x + $a - $b]) continue;
            $p2++;
            if ($b === 0) $p1++;
        }
    }
}
echo $p1, PHP_EOL, $p2, PHP_EOL;
