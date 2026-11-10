use warnings;
use strict;


open(PRG,'>','blank_ram.asm') or die "Cannot open PRG.\n";

print PRG "  CPU 1802\n";

for (my $lcv=0; $lcv<=65535; $lcv++) {
  print PRG "  BYTE \$0A\n";
}

print PRG "  END\n";

close(PRG);


exit 0;