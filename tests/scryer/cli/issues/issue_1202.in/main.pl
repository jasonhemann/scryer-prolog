main :-
    consult(discont),
    consult(facts),
    findall(X, a(X), Xs),
    writeq(Xs),
    nl.
