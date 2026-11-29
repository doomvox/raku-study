#!/usr/bin/env raku


# ~/End/Cave/RakuStudy/Wall/raku-study/bin/SubSigSchool/51-signature_objects_and_anonymous_subs.raku

# "Signature literals"
#  https://docs.raku.org/language/signatures

use v6.d;
# use v6.e.PREVIEW;

#    use Object::Examine;
#    $some_random_object does Introspector;
#    say $some_random_object.menu;

use Object::Examine;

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

    $stuff does Introspector;
    say $stuff.menu;


    for $stuff.^methods>>.name ->$n {
        say $n if not $n eq '<anon>';
    };
  
# candidates
# cando
# multi
# soft
# is-wrapped
# wrap
# unwrap
# package
# leave
# iterator
# IS-SETTING-ONLY-U
# IS-SETTING-ONLY-D
# prec
# op_props
# precedence
# associative
# thunky
# iffy
# reducer
# equiv
# tighter
# looser
# assoc
# set_op_props
# apply-operator-trait
# gist
# raku
# BUILDALL
# BUILDALL
# of
# returns
# unshift-phaser
# push-phaser
# add_phaser
# callable_for_phaser
# fire_if_phasers
# fire_phasers
# has-phasers
# has-loop-phasers
# has-phaser
# phasers
# WHY
# set_why
# raku
# POSITIONS
# BUILDALL
# BUILDALL
# is-implementation-detail
# precedence
# associative
# thunky
# iffy
# reducer
# bytecode-size
# POSITIONS
# arity
# count
# signature
# cando
# prec
# outer
# static_id
# file
# line
# assuming
# of
# returns
# Capture
# ACCEPTS
# Str
# new
# BUILDALL
# BUILDALL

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
