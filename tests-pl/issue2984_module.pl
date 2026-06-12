:- module(issue2984_module, [exported_predicate/0, cur/1]).

private_predicate.
exported_predicate.

:- dynamic(dynamic_predicate/0).

dynamic_predicate.

cur(Predicate) :-
    current_predicate(Predicate).
