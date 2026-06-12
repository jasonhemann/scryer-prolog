:- use_module(library(charsio)).

test :-
    (   char_type('_', alpha) ->
        writeq(unexpected_alpha_underscore)
    ;   writeq(not_alpha_underscore)
    ),
    nl,
    (   char_type('¡', alpha) ->
        writeq(unexpected_alpha_inverted_exclamation)
    ;   writeq(not_alpha_inverted_exclamation)
    ),
    nl,
    (   char_type(a, alpha) ->
        writeq(alpha_letter)
    ;   writeq(missing_alpha_letter)
    ),
    nl.
