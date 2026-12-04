use strict;
use warnings;

sub minperiod {
    my ($s) = @_;
    my $n = length $s;
    my @pos;
    my @ch;
    for my $i (0 .. $n - 1) {
        my $c = substr($s, $i, 1);
        if ($c ne '?') { push @pos, $i; push @ch, $c; }
    }
    return 1 unless @pos;
    my $k = @pos;
    for my $p (1 .. $n) {
        my %seen;
        my $ok = 1;
        for my $j (0 .. $k - 1) {
            my $r = $pos[$j] % $p;
            my $e = $seen{$r};
            if (defined $e) {
                if ($e ne $ch[$j]) { $ok = 0; last; }
            } else {
                $seen{$r} = $ch[$j];
            }
        }
        return $p if $ok;
    }
    return $n;
}

local $/;
my $in = <STDIN>;
my @lines = grep { length } map { s/\s+//gr } split /\n/, $in;
my $total = 0;
$total += minperiod($_) for @lines;
print "$total\n";
print minperiod(join '', @lines), "\n";
