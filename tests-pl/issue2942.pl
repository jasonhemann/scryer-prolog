:- use_module(library(error), []).
:- use_module(library(iso_ext), []).

main :-
    missing_default(findall(x, true, _, []), findall/4),
    missing_default(error(test, context), error/2),
    iso_ext:findall(X, (X = a ; X = b), Xs, []),
    Xs = [a,b],
    catch(error:error(test, context), error(test, context), true),
    write(ok).

missing_default(Goal, PI) :-
    catch((call(Goal), false), error(existence_error(procedure, PI), _), true).

:- initialization(main).
