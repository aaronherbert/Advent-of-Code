<?php
$in = preg_split('/\s+/', trim(stream_get_contents(STDIN)), -1, PREG_SPLIT_NO_EMPTY);
$cnt = [];
foreach ($in as $v) {
    $k = (int)$v;
    $cnt[$k] = ($cnt[$k] ?? 0) + 1;
}
$ids = array_keys($cnt);
usort($ids, fn($a, $b) => $cnt[$b] <=> $cnt[$a]);
$p1 = $ids[0] * $ids[1] * $ids[2];
$n = count($ids);
$p2 = $ids[$n - 1] * $ids[$n - 2] * $ids[$n - 3];
echo $p1, PHP_EOL, $p2, PHP_EOL;
