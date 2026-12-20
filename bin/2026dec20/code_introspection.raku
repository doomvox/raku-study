#!/usr/bin/env raku

my $c2 = sub           {  defined $^input };
my $c3 =     -> $input {  defined  $input };

