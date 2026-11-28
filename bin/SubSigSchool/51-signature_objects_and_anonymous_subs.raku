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

    for $stuff.^methods>>.name ->$n {
        say $n if not $n eq '<anon>';
    };
  
}


say "---";

# { 
#     my $sig = :($a, $b);
#     my $stuff = sub {
#         say "the first stuff: $a";
#         say "the other stuff: $b";
#     }
#     $stuff.signature = $sig

#     $stuff.("able", "baker");

# # ===SORRY!=== Error while compiling /home/doom/End/Cave/RakuStudy/Wall/raku-study/bin/SubSigSchool/51-signature_objects_and_anonymous_subs.raku
# # Variable '$a' is not declared.  Perhaps you forgot a 'sub' if this was
# # intended to be part of a signature?
# # at /home/doom/End/Cave/RakuStudy/Wall/raku-study/bin/SubSigSchool/51-signature_objects_and_anonymous_subs.raku:42
# # ------>         say "the first stuff: ⏏$a";


# }
