use strict;
use warnings;

local $/;
my $data = <STDIN>;
my %c;
$c{$1}++ while $data =~ /(-?\d+)/g;

my @desc = sort { $c{$b} <=> $c{$a} || $a <=> $b } keys %c;
my @asc  = sort { $c{$a} <=> $c{$b} || $a <=> $b } keys %c;

my $p1 = 1;
$p1 *= $_ for @desc[0..2];
my $p2 = 1;
$p2 *= $_ for @asc[0..2];

print "$p1\n$p2\n";
