:- use_module(library(format), [portray_clause_//1]).

:- initialization(test).

test :-
   phrase(portray_clause_(//), Cs),
   (  Cs == "// .\n" ->
      write(ok)
   ;  false
   ).
