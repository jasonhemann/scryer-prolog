:- use_module(library(clpz)).

a :- clpz:(_ in 3..5\/7).
b :-      (_ in 3..5\/7).

run :-
        a,
        b,
        write(ok),
        nl.

:- initialization(run).
