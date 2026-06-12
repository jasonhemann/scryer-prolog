run :-
        findall(Bs, setof(B, B^(B=a;B=b), Bs), Sols),
        writeq(Sols),
        nl.

:- initialization(run).
