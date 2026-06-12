:- ensure_loaded('issue2954_dep.pl').

main :-
    issue2954_value(ok),
    write(ok).

:- initialization(main).
