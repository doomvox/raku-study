#!/usr/bin/env raku

my @slices = (1,2,3), (4,5,6);
my @letters = "a".."z";

   say @letters[ @slices[0]<> ]; # (b c d)
   say @letters[ @slices[0,1]<> ]; # (d d)
   say @letters[ @slices[0,1]<> ]; # (d d)
   say @letters[ @slices[1,0]<> ]; # (d d)
   say @letters[ @slices[1]<>, @slices[0]<> ]; # ((e f g) (b c d)


# (b c d)
# (d d)
# (d d)
# (d d)
# ((e f g) (b c d))


say "===";
say @slices;                    # [(1 2 3) (4 5 6)]
say "---";
say @slices[0,1]<>;             # ((1 2 3) (4 5 6))
say @letters[ @slices[0,1]<> ]; # (d d)
say "---";
say | @slices[0,1]<>;             # (1 2 3)(4 5 6)
say @letters[ | @slices[0,1]<> ]; # (d d)

say "---";

say @letters[ @slices[0;1]<> ]; # c
say @letters[ @slices[0..1]<> ]; # (d d)

say "---";

# Anton
say @letters[ | @slices[0] ];  # (b c d)
say @letters[ | @slices[1] ];  # (e f g)

# Anton

say @letters[ @slices[0].Seq ];                # (b c d)
say @letters[ @slices.flat(:hammer) ];         # (b c d e f g)
say @letters[ @slices[1,0].flat(:hammer) ];    # (e f g b c d)
say @letters[ @slices[1,0].flat(:hammer) ];    # (e f g b c d)


say "==="

 my @a = "a".."z";
 my $indices1 = (^3,4..6); say @a[$indices1<>];
 my List $indices2 = ((0,1,2),(4,5,6)); say @a[$indices2<>];
 my List @indices3 = ((0,1,2),(4,5,6)); say @indices3[0,1]; say @a[@indices3[0,1]<>];
 my List @indices4 = ((0,1,2),(4,5,6)); say @indices4[1,0]; say @a[@indices4[1,0]<>];
# ((a b c) (e f g))
# ((a b c) (e f g))
# ((0 1 2) (4 5 6))
# (d d)
# ((4 5 6) (0 1 2))
# (d d)

say "==="

 my @a = "a".."z";
 my $indices1 = (^3,4..6); say @a[$indices1<>];
 my List $indices2 = ((0,1,2),(4,5,6));    say @a[$indices2<>];
 my @indices3 is List = ((0,1,2),(4,5,6)); say @indices3[0,1]; say @a[@indices3[0,1]<>];
 my @indices4 is List = ((0,1,2),(4,5,6)); say @indices4[1,0]; say @a[@indices4[1,0]<>];

# ((a b c) (e f g))
# ((a b c) (e f g))
# ((0 1 2) (4 5 6))
# ((a b c) (e f g))
# ((4 5 6) (0 1 2))
# ((e f g) (a b c))


## All are agreed this should be easier to deal with...
