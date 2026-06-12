main :-
    assertz(foo(42)),
    clause(user:foo(A), Body),
    A = 42,
    Body = true,
    assertz(notuser:foo(7)),
    clause(notuser:foo(B), OtherBody),
    B = 7,
    OtherBody = true,
    catch(clause(_Module:foo(_), _), error(instantiation_error, clause/2), true),
    write(ok).

:- initialization(main).
