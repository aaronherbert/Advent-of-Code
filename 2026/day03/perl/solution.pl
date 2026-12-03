use strict; use warnings;
my @g = map { [map { $_ eq '#' ? 1 : 0 } split //] } grep { length } split /\n/, do { local $/; <STDIN> };
my $H = @g;
my ($p1, $p2) = (0, 0);
for my $r (0..$H-1) {
    my $W = @{$g[$r]};
    for my $c (0..$W-1) {
        next unless $g[$r][$c];
        for my $a (1..$H-1-$r) {
            last if $c + $a >= $W;
            for my $b (0..$r) {
                last if $c + $a + $b >= $W;
                next unless $g[$r+$a][$c+$b];
                next unless $g[$r-$b][$c+$a];
                next unless $g[$r+$a-$b][$c+$a+$b];
                $p2++;
                $p1++ if $b == 0;
            }
        }
    }
}
print "$p1\n$p2\n";
