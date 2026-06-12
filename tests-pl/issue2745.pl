:- initialization(test).

test :-
   loader:expand_goal(((X = t ; X = t), call(X)), user, Expanded),
   Expected = ((X = t ; X = t), call(user:t)),
   loader:expand_goal(((Y = a ; Y = b), call(Y)), user, Guarded),
   GuardedExpected = ((Y = a ; Y = b), call(Y)),
   (  Expanded == Expected,
      Guarded == GuardedExpected ->
      write(ok)
   ;  false
   ).
