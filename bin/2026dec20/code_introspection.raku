#!/usr/bin/env raku

my $c2 = sub           {  defined $^input };
my $c3 =     -> $input {  defined  $input };

say $c2.raku;
# sub ($input) { #`(Sub|94168487403856) ... }

say $c3.raku;
# -> $input { #`(Block|94168487310944) ... }

say "arity: ";
say $c3.arity;  # 1


say $c3.signature;  # ($input)

