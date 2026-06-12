test :-
    asserta((f(X) :- X, X)),
    clause(f(X), BodyA),
    BodyA == (call(X), call(X)),
    assertz((g(Y) :- Y, Y)),
    clause(g(Y), BodyZ),
    BodyZ == (call(Y), call(Y)),
    write(ok).

:- initialization(test).
