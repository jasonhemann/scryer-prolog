main :-
    catch(current_predicate(X:X), error(Error, _), true),
    writeq(Error).

:- initialization(main).
