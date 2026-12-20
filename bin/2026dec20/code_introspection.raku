#!/usr/bin/env raku

my $c2 = sub           {  defined $^input };
my $c3 =     -> $input {  defined  $input };

say $c2.raku;
say $c3.raku;
