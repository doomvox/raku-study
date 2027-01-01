#!/usr/bin/env raku

# /home/doom/End/Cave/RakuStudy/Wall/raku-study/bin/SubSigSchool/02-signatures.raku
# Friday January  1, 2027  12:34 AM

{
    sub mission ($first, $second = 23) {
        say "first: $first, second: $second";
    }

    mission( 3, 9 ); # first: 3, second: 9

    mission( 3 );    # first: 3, second: 23

    # mission();
    ## Calling mission() will never work with declared signature ($first, $second = 23)
}


{
    sub mission ($first, $second, *@rest) {
        say "first: $first, second: $second, 1st rest: @rest[0]";
    }

    mission( 3, 9, 13, 86 ); # first: 3, second: 9, 1st rest: 13

    mission( 3, 9, 13 );     # first: 3, second: 9, 1st rest: 13

    mission( 3, 9 );    
    # Use of uninitialized value element of type Any in string context.
    # first: 3, second: 9, 1st rest: 
}

# wondered vaguely if a default value would mess with the slurpy array-- A: no, not at all
{
    sub mission ($first, $second = 23, *@rest) {
        say "first: $first, second: $second, 1st rest: @rest[0]";
    }

    mission( 3, 9, 13, 86 ); # first: 3, second: 9, 1st rest: 13

    mission( 3, 9, 13 );     # first: 3, second: 9, 1st rest: 13

    mission( 3  );   
    # Use of uninitialized value element of type Any in string context.
    # first: 3, second: 23, 1st rest: 
}








