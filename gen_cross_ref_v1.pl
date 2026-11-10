use warnings;
use strict;

unless ( scalar(@ARGV) == 1 ) {
  die "\nUsage: $0 program_file\n\n";
}

my $core_file = $ARGV[0];

my $program_file = $core_file . '.asm';
my $report_file  = $core_file . '.rpt';

my %calling_items;
my %called_items;
my $program_file_line;
my $current_process;
my $called_process;
my $previous_key;

my %routines;
my %never_called;

open(PRG,'<',$program_file) or die "Cannot open program file $program_file.\n";
open(RPT,'>',$report_file)  or die "Cannot open report file $report_file.\n";

while ($program_file_line = <PRG>) {
  chomp($program_file_line);
  
  if ( $program_file_line =~ /^(P|S).+?:/ ) {
    $program_file_line =~ s/[^_A-Z0-9]+//g;
    $current_process = $program_file_line;
    $routines{$current_process} = 1;
  }
  if ( $program_file_line =~ /^[^;]+?CALL [_A-Z0-9]+/ ) {
    ($called_process) = $program_file_line =~ /^[^;]+?CALL ([_A-Z0-9]+)/;
    if ( exists $calling_items{$current_process} ) {
      $calling_items{$current_process}{$called_process}++;
    }
    else {
      $calling_items{$current_process}{$called_process} = 1;
    }
  }
}

for my $key (sort keys %calling_items) {
  for my $subkey (sort keys %{$calling_items{$key}} ) {
    $called_items{$subkey}{$key}=0;
  }
}

$previous_key = '';

print RPT sprintf("%-50s %-50s %-10s\n",'Calling Routine','Called Routine','Count');
print RPT sprintf("%-50s %-50s %-10s\n",'-' x 50,'-' x 50,'-' x 10);

for my $key (sort keys %calling_items) {

  for my $subkey (sort keys %{$calling_items{$key}} ) {

    if ( $key eq $previous_key ) {
      print RPT sprintf("%-50s %-50s %10d\n",'',$subkey,$calling_items{$key}{$subkey});
    }
    else {
      print RPT sprintf("\n%-50s %-50s %10d\n",$key,$subkey,$calling_items{$key}{$subkey});
      $previous_key = $key;
    };
    
  }
}

$previous_key = '';

print RPT "\n" x 3;

print RPT sprintf("%-50s %-50s\n",'Called Routine','Calling Routine');
print RPT sprintf("%-50s %-50s\n",'-' x 50,'-' x 50);

for my $key (sort keys %called_items) {
  for my $subkey (sort keys %{$called_items{$key}} ) {

    if ( $key eq $previous_key ) {
      print RPT sprintf("%-50s %-50s\n",'',$subkey);
    }
    else {
      print RPT sprintf("\n%-50s %-50s\n",$key,$subkey);
      $previous_key = $key;
    };

  }
}


for my $routine_key (sort keys %routines) {
  unless ( exists($called_items{$routine_key}) ) {
    $never_called{$routine_key} = 1;
  }
}

print RPT "\n" x 3;
print RPT "Routines Never Called\n";
for my $routine_key (sort keys %never_called) {
  print RPT $routine_key . "\n";
}

sub find_callers {
  
  my ($called_item,$indent) = @_;
  
  for my $caller ( sort keys %{$called_items{$called_item}} ) {
    
    #print RPT sprintf("%05d:%s%s\n",$indent,(' ' x $indent),$caller);
    print RPT sprintf("%s%s\n",(' ' x $indent),$caller);
    
    find_callers($caller,$indent+2);
    
  }
}

$previous_key = '';

print RPT "\n" x 3;

my $indent = 0;

for my $called_item (sort keys %called_items) {

  my $indent = 0;
  
  #print RPT sprintf("%05d:%s%s\n",$indent,(' ' x $indent),$called_item);
  print RPT sprintf("%s%s\n",(' ' x $indent),$called_item);
  find_callers($called_item,$indent+2);
  print RPT "\n\n";

}


close(PRG);
close(RPT);

exit 0;