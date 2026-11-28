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

# sub thing  &$sig  {
#      say "the first thing: $a";
#      say "the other thing: $b";
# }

# stuff( "alpha", "omega" );

# ===SORRY!=== Error while compiling /home/doom/End/Cave/RakuStudy/Wall/raku-study/bin/SubSigSchool/50-signature_objects.raku
# Missing block
# at /home/doom/End/Cave/RakuStudy/Wall/raku-study/bin/SubSigSchool/50-signature_objects.raku:91



# my &c = sub { say "Look ma, no name!" }
# c;     # OUTPUT: «Look ma, no name!␤» 
 
