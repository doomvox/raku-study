#!/usr/bin/env raku


# ~/End/Cave/RakuStudy/Wall/raku-study/bin/SubSigSchool/51-signature_objects_and_anonymous_subs.raku

# Guide to signature literals
#  https://docs.raku.org/language/signatures

use v6.d;
# use v6.e.PREVIEW;

## echo raku version


sub stuff ( $a, $b ) {
    say "the first stuff: $a";
    say "the other stuff: $b";
}

stuff( "hey", "ho" );
# Output:
# the first stuff: hey
# the other stuff: ho


my $sig = :($a, $b);

# sub thing ( $sig ) {
#     say "the first thing: $a";
#     say "the other thing: $b";
# }

# stuff( "alpha", "omega" );                  ### TODO thing/stuff name mismatch, WTF... got to redo every example, just-in-case.  Ugh.
# # Variable '$a' is not declared.  Perhaps you forgot a 'sub' if this was


# sub thing $sig {
#     say "the first thing: $a";
#     say "the other thing: $b";
# }

# stuff( "alpha", "omega" );
# # ===SORRY!=== Error while compiling /home/doom/End/Cave/RakuStudy/Wall/raku-study/bin/SubSigSchool/50-signature_objects.raku

# sub thing -> $sig {
#     say "the first thing: $a";
#     say "the other thing: $b";
# }
# stuff( "alpha", "omega" );

# # ===SORRY!=== Error while compiling /home/doom/End/Cave/RakuStudy/Wall/raku-study/bin/SubSigSchool/50-signature_objects.raku
# # Missing block
# # at /home/doom/End/Cave/RakuStudy/Wall/raku-study/bin/SubSigSchool/50-signature_objects.raku:43
# # ------> sub thing⏏ -> $sig {
# #     expecting any of:

## Q: is there a way to use "Standalone Signature object"
## as a sub signature?

## This is fun:
say $sig.^methods;

# (The 'ForeignCode' class is a Rakudo-specific implementation detail and has no serviceable parts inside The 'ForeignCode' class is a Rakudo-specific implementation detail and has no serviceable parts inside The 'ForeignCode' class is a Rakudo-specific implementation detail and has no serviceable parts inside The 'ForeignCode' class is a Rakudo-specific implementation detail and has no serviceable parts inside The 'ForeignCode' class is a Rakudo-specific implementation detail and has no serviceable parts inside Capture arity count params new ACCEPTS raku gist BUILDALL) 

# Actual available methods:
#  arity count params new ACCEPTS raku gist BUILDALL


# sub thing -> $sig {
#      say "the first thing: $a";
#      say "the other thing: $b";
# }
# stuff( "alpha", "omega" );


say $sig.params; # (Mu $a Mu $b)
say $sig.params>>.^methods;

# (from-iterator from-slurpy from-slurpy-onearg from-slurpy-flat new to from ASSIGN-POS BIND-POS reification-target sink STORE eager Capture FLATTENABLE_LIST FLATTENABLE_HASH roll reverse rotate combinations permutations join push append unshift prepend shift pop of item flat lazy-if lazy hyper race Bool Int end Numeric Str sum fmt elems head AT-POS EXISTS-POS iterator ACCEPTS list values keys kv pairs antipairs invert gist raku List Slip Array Supply is-lazy pick sort tail Mix MixHash Bag BagHash Set SetHash BUILDALL chrs)

say "---";

# sub thing ( &$sig ) {
#      say "the first thing: $a";
#      say "the other thing: $b";
# }

# stuff( "alpha", "omega" );

# ===SORRY!=== Error while compiling /home/doom/End/Cave/RakuStudy/Wall/raku-study/bin/SubSigSchool/50-signature_objects.raku
# Malformed parameter


# sub thing  &$sig  {
#      say "the first thing: $a";
#      say "the other thing: $b";
# }

# stuff( "alpha", "omega" );

# ===SORRY!=== Error while compiling /home/doom/End/Cave/RakuStudy/Wall/raku-study/bin/SubSigSchool/50-signature_objects.raku
# Missing block
# at /home/doom/End/Cave/RakuStudy/Wall/raku-study/bin/SubSigSchool/50-signature_objects.raku:91



my &c = sub { say "Look ma, no name!" }
c;     # OUTPUT: «Look ma, no name!␤» 
 
