use strict; use warnings;
local $/;
my $s = <STDIN>;
$s =~ s/[^roygbv]//g;
my %idx = (r=>0,o=>1,y=>2,g=>3,b=>4,v=>5);
my @p = map { $idx{$_} } split //, $s;
my ($cur, $t1) = (0, 0);
for my $t (@p) {
    my $d = ($t - $cur) % 6;
    $d = 6 if $d == 0;
    $t1 += $d;
    $cur = $t;
}
my @cnt = (0) x 6;
$cnt[$_]++ for @p;
my ($t2, $c) = (0, 0);
for (1 .. scalar @p) {
    my ($best, $bt) = (0, -1);
    for my $t (0 .. 5) {
        next unless $cnt[$t];
        my $d = ($t - $c) % 6;
        $d = 6 if $d == 0;
        if ($d > $best) { $best = $d; $bt = $t; }
    }
    $cnt[$bt]--;
    $t2 += $best;
    $c = $bt;
}
print "$t1\n$t2\n";
