use strict; use warnings;
local $/;
my $in = <STDIN>;
my @ops;
while ($in =~ /\[([^\]]+)\]/g) {
    my $b = $1;
    if ($b eq 'oct') { push @ops, sub { 0 + sprintf("%o", $_[0]) } }
    elsif ($b eq 'bksp') { push @ops, sub { int($_[0] / 10) } }
    elsif ($b =~ /^\*(\d+)$/) { my $a = $1; push @ops, sub { $_[0] * $a } }
    elsif ($b =~ /^\/(\d+)$/) { my $a = $1; push @ops, sub { $a ? int($_[0] / $a) : $_[0] } }
    elsif ($b =~ /^(\d+)->(\d+)$/) {
        my ($x, $y) = ($1, $2);
        my $q = quotemeta $x;
        push @ops, sub { my $s = "$_[0]"; $s =~ s/$q/$y/g; 0 + $s };
    }
    elsif ($b =~ /^(\d+)$/) {
        my $a = $1;
        push @ops, sub { $_[0] == 0 ? 0 + $a : 0 + ("$_[0]" . $a) };
    }
}

# part 1
my %all = (0 => 1);
my %cur = (0 => 1);
for (1 .. 3) {
    my %next;
    for my $v (keys %cur) {
        for my $op (@ops) {
            my $r = $op->($v);
            $next{$r} = 1;
        }
    }
    $all{$_} = 1 for keys %next;
    %cur = %next;
}
my $s1 = 0;
$s1 += $_ for keys %all;

# part 2
my %seen = (0 => 1);
my @queue = (0);
while (@queue) {
    my $v = shift @queue;
    for my $op (@ops) {
        my $r = $op->($v);
        next if $r >= 10000;
        next if $seen{$r}++;
        push @queue, $r;
    }
}
my $s2 = 0;
$s2 += $_ for keys %seen;
print "$s1\n$s2\n";
