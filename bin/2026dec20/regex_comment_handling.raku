#!/usr/bin/env raku


## Hm?
##  /home/doom/End/Cave/RakuStudy/Notes/rob-comments_in_gist_regex_rule_token-01.png

{
    my regex a { ' ' }; # regex
    say &a.gist;
    # regex a { ' ' }

    # Too few positionals passed; expected 1 argument but got 0
    #   in regex a at /home/doom/End/Cave/RakuStudy/Wall/raku-study/bin/2026dec20/regex_comment_handling.raku line 5
    #   in block <unit> at /home/doom/End/Cave/RakuStudy/Wall/raku-study/bin/2026dec20/regex_comment_handling.raku line 6

    say &a.raku;
    # regex a { ' ' }
}

{
    my regex a { ' ' } # regex
    say &a.gist;
    # regex a { ' ' } # regex

    # Too few positionals passed; expected 1 argument but got 0
    #   in regex a at /home/doom/End/Cave/RakuStudy/Wall/raku-study/bin/2026dec20/regex_comment_handling.raku line 5
    #   in block <unit> at /home/doom/End/Cave/RakuStudy/Wall/raku-study/bin/2026dec20/regex_comment_handling.raku line 6

    say &a.raku;
    # regex a { ' ' } # regex
}
