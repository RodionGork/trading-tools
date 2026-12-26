use v5.16;
use strict;

my @rises = (0);
my @swings = (0);
my $streak = 0;
my $cnt = 0;
my $ssum = 0;
my $total = 0;

while (my $s = <STDIN>) {
	chomp $s;
	my @tick = split /,/, $s;
	my $rise = $tick[4] - $tick[1];
	my $swing = $tick[2] - $tick[3];
	if (!$streak) {
		if ($rises[-1] > $ARGV[0] && $rise > $ARGV[1] && $swing < $rise*1.5 && $swings[-1] < $rises[-1]*1.5) {
			print $tick[0] . ' ' . $rises[-1] . ' ' . $rise;
			$streak = 1;
			$cnt += 1;
		}
	} else {
		$ssum += $rise;
		print ' ' . $rise;
		if ($rise < 0) {
			print " = $ssum\n";
			$total += $ssum;
			$streak = 0;
			$ssum = 0;
		}
	}
	push @rises, $rise;
	push @swings, $swing;
}
say "streaks: $cnt, total: $total";
