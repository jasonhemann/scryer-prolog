run :-
    catch(call(foo, 1), error(Error, _), true),
    writeq(Error),
    nl,
    (   current_predicate(foo/1) ->
        write(unexpected),
        nl
    ;   write(ok),
        nl
    ).

:- initialization(run).
