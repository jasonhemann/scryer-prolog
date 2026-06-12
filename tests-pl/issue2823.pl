:- module(issue2823, []).

:- meta_predicate([a(0), b(1), c(2)]).

a(Goal) :-
    call(Goal).

b(Goal) :-
    call(Goal, x).

c(Goal) :-
    call(Goal, x, y).

local_zero.
local_one(x).
local_two(x, y).

test :-
    a(local_zero),
    b(local_one),
    c(local_two),
    predicate_property(a(_), meta_predicate(a(0))),
    predicate_property(b(_), meta_predicate(b(1))),
    predicate_property(c(_), meta_predicate(c(2))),
    write(ok).

:- initialization(test).
