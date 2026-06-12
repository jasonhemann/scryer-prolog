term_expansion(b, []).

a.
b.
c.
b.

main :-
    a,
    \+ current_predicate(b/0),
    \+ current_predicate([]/0),
    c,
    write(ok).

:- initialization(main).
