main :-
    consult(no_dcgs),
    no_dcg_not_defined,
    consult(with_dcgs),
    b(S, S),
    write(ok),
    nl.

no_dcg_not_defined :-
    catch((a(_, _), fail), error(existence_error(procedure,a/2), a/2), true).
