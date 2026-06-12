:- use_module(library(lists)).
:- use_module(issue2984_module, [cur/1]).

main :-
    findall(Predicate, cur(Predicate), Predicates),
    (   member(private_predicate/0, Predicates),
        member(dynamic_predicate/0, Predicates),
        member(exported_predicate/0, Predicates),
        \+ member(repl/0, Predicates)
    ->  write(ok)
    ;   writeq(Predicates)
    ).

:- initialization(main).
