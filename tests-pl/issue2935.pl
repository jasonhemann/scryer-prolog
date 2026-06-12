:- use_module(library(dcgs)).

main :-
    asserta((q(A) :- phrase(!, A))),
    q(Qs),
    Qs = [],
    asserta((r(A) :- phrase([], A))),
    r(Rs),
    Rs = [],
    assertz((s(A) :- phrase(!, A))),
    s(Ss),
    Ss = [],
    write(ok).

:- initialization(main).
