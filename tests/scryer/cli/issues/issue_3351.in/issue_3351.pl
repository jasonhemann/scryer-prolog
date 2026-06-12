:- use_module(library(charsio)).

test :-
    char_type(a, lower(Lower)),
    (   Lower = "a" ->
        writeq(lower_ok)
    ;   writeq(lower_unexpected(Lower))
    ),
    nl,
    char_type(a, upper(Upper)),
    (   Upper = "A" ->
        writeq(upper_ok)
    ;   writeq(upper_unexpected(Upper))
    ),
    nl.
