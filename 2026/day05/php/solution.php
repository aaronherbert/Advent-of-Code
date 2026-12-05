<?php
$in = stream_get_contents(STDIN);
preg_match_all('/\[([^\]]+)\]/', $in, $m);
$btns = $m[1];

function applyBtn($v, $b, $limit) {
    $r = $v;
    if ($b === 'oct') {
        $r = (int)decoct($v);
    } elseif ($b === 'bksp') {
        $r = intdiv($v, 10);
    } elseif ($b[0] === '*') {
        $r = $v * (int)substr($b, 1);
    } elseif ($b[0] === '/') {
        $d = (int)substr($b, 1);
        if ($d == 0) return $v;
        $r = intdiv($v, $d);
    } elseif (strpos($b, '->') !== false) {
        [$a, $c] = explode('->', $b, 2);
        if ($a === '') return $v;
        $r = (int)str_replace($a, $c, (string)$v);
    } elseif (ctype_digit($b)) {
        $r = $v == 0 ? (int)$b : (int)((string)$v . $b);
    } else {
        return $v;
    }
    if (!is_int($r) || $r > $limit) return $v;
    return $r;
}

// Part 1
$seen = [0 => true];
$front = [0];
for ($d = 0; $d < 3; $d++) {
    $next = [];
    foreach ($front as $v) {
        foreach ($btns as $b) {
            $r = applyBtn($v, $b, PHP_INT_MAX);
            if (!isset($seen[$r])) {
                $seen[$r] = true;
                $next[] = $r;
            }
        }
    }
    $front = $next;
}
echo array_sum(array_keys($seen)), PHP_EOL;

// Part 2
$seen = [0 => true];
$queue = [0];
for ($i = 0; $i < count($queue); $i++) {
    $v = $queue[$i];
    foreach ($btns as $b) {
        $r = applyBtn($v, $b, 9999);
        if (!isset($seen[$r])) {
            $seen[$r] = true;
            $queue[] = $r;
        }
    }
}
echo array_sum(array_keys($seen)), PHP_EOL;
