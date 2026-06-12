:- use_module(library(charsio)).

test :-
    get_line_to_chars(user_input, Chars, ""),
    Chars == "abc",
    write(ok).

:- initialization(test).
