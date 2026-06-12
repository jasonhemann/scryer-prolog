:- use_module(library(charsio)).

test :-
    write_term_to_chars(t, [], Chars),
    write_term_to_chars(t, [], Chars),
    writeq(Chars),
    nl,
    (   write_term_to_chars(t, [], "x") ->
        writeq(unexpected_match)
    ;   writeq(mismatch_fails)
    ),
    nl.
