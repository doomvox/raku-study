#!/usr/bin/env raku


# ~/End/Cave/RakuStudy/Wall/raku-study/bin/SubSigSchool/51-signature_objects_and_anonymous_subs.raku

# "Signature literals"
#  https://docs.raku.org/language/signatures

use v6.d;
# use v6.e.PREVIEW;

{
    sub stuff ( $a, $b ) {
        say "the first stuff: $a";
        say "the other stuff: $b";
    }
    stuff('Huginn', 'Muninn');
}
# the first stuff: Huginn
# the other stuff: Muninn

say "---";

{ 
    my $stuff = sub ( $a, $b ) {
        say "the first stuff: $a";
        say "the other stuff: $b";
    }
    $stuff.("dust", "bunnies");
# the first stuff: dust
# the other stuff: bunnies

    say $stuff.signature;  # ($a, $b)
  
}

say "---";

{ 
    my $sig = :($a, $b);
    my $stuff = sub {
        say "the first stuff: $a";
        say "the other stuff: $b";
    }
    $stuff.signature = :($a, $b);

    $stuff.("dust", "bunnies");
# the first stuff: dust
# the other stuff: bunnies

}
