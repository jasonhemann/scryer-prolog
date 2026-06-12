:- multifile(a/1).
:- discontiguous(a/1).
a(1).

:- multifile(a/1).
:- discontiguous(a/1).
a(2).

:- discontiguous(b/1).
:- multifile(b/1).
b(1).

:- discontiguous(b/1).
:- multifile(b/1).
b(2).

test :-
   findall(A, a(A), As),
   findall(B, b(B), Bs),
   write([As,Bs]).

:- initialization(test).
