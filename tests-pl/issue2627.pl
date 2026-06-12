:- use_module(issue2627_module, []).

main :-
    issue2627_module:loaded,
    catch(loaded,
          error(existence_error(procedure, loaded/0), loaded/0),
          true),
    write(ok).

:- initialization(main).
