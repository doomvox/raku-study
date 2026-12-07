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
