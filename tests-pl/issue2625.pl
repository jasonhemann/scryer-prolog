:- meta_predicate(p(0)).

p(t).

main :-
    (   p(_) ->
        write(unexpected_success),
        false
    ;   write(meta_variable_qualified)
    ).

:- initialization(main).
