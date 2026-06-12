:- use_module(library(charsio)).

test :-
    write_term_to_chars(_A+_B, [], Chars),
    writeq(Chars),
    nl,
    write_term_to_chars(A+B, [variable_names([foo=A,bar=B])], Named),
    writeq(Named),
    nl.
