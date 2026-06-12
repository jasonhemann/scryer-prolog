/** Predicates from [*Indexing dif/2*](https://arxiv.org/abs/1607.01590).

This library provides predicates for reification: a relation is expressed as
a Boolean truth value, either the atom `true` or the atom `false`. Reified
predicates can be used with `if_/3` and related higher-order predicates to
avoid committing to one branch too early.

Example:

```
?- tfilter(=(a), [X,Y], Es).
   X = a, Y = a, Es = "aa"
;  X = a, Es = "a", dif:dif(a,Y)
;  Y = a, Es = "a", dif:dif(a,X)
;  Es = [], dif:dif(a,X), dif:dif(a,Y).
```
*/

:- module(reif, [if_/3, (=)/3, (',')/3, (;)/3, cond_t/3, dif/3,
		         memberd_t/3, tfilter/3, tmember/2, tmember_t/3,
		         tpartition/4]).

:- use_module(library(dif)).

:- meta_predicate(if_(1, 0, 0)).

%% if_(+If_1, :Then_0, :Else_0).
%
% Calls the reified predicate `If_1` and commits to exactly one branch.
% If `If_1` yields `true`, `Then_0` is called. If it yields `false`,
% `Else_0` is called. Any other nonvar value raises `type_error(boolean, T)`;
% leaving the truth value variable raises `instantiation_error`.
%
% For example:
%
% ```
% ?- if_(=(X, a), X = a, X = b).
%    X = a
% ;  X = b, dif:dif(b,a).
% ```
if_(If_1, Then_0, Else_0) :-
    call(If_1, T),
    (  T == true  -> call(Then_0)
    ;  T == false -> call(Else_0)
    ;  nonvar(T) -> throw(error(type_error(boolean, T), _))
    ;  throw(error(instantiation_error, _))
    ).

%% =(?X, ?Y, ?T).
%
% Reified equality. `T` is `true` iff `X` and `Y` are equal, and `false`
% iff they are different. If the two terms cannot yet be distinguished,
% the predicate leaves residual goals such as unification or `dif/2`.
=(X, Y, T) :-
    (  X == Y -> T = true
    ;  X \= Y -> T = false
    ;  T = true, X = Y
    ;  T = false, dif(X, Y)
    ).

%% dif(?X, ?Y, ?T).
%
% Reified disequality. `T` is `true` iff `dif(X, Y)` holds, and `false`
% iff `X` and `Y` are equal.
dif(X, Y, T) :-
  =(X, Y, NT),
  non(NT, T).

non(true, false).
non(false, true).

:- meta_predicate(tfilter(2, ?, ?)).

%% tfilter(:Pred_2, ?Xs, ?Ys).
%
% True when `Ys` contains exactly those elements of `Xs` for which the
% reified predicate `Pred_2` is true. `Pred_2` is called as
% `call(Pred_2, X, T)`.
tfilter(_, [], []).
tfilter(C_2, [E|Es], Fs0) :-
   if_(call(C_2, E), Fs0 = [E|Fs], Fs0 = Fs),
   tfilter(C_2, Es, Fs).

:- meta_predicate(tpartition(2, ?, ?, ?)).

%% tpartition(:Pred_2, ?Xs, ?Ts, ?Fs).
%
% Partitions `Xs` into `Ts` and `Fs`. `Ts` contains elements for which
% `Pred_2` reifies to `true`; `Fs` contains the remaining elements.
tpartition(P_2, Xs, Ts, Fs) :-
   i_tpartition(Xs, P_2, Ts, Fs).

i_tpartition([], _P_2, [], []).
i_tpartition([X|Xs], P_2, Ts0, Fs0) :-
   if_( call(P_2, X)
      , ( Ts0 = [X|Ts], Fs0 = Fs )
      , ( Fs0 = [X|Fs], Ts0 = Ts ) ),
   i_tpartition(Xs, P_2, Ts, Fs).

:- meta_predicate(','(1, 1, ?)).

%% ','(:A_1, :B_1, ?T).
%
% Reified conjunction. `T` is `true` iff both `A_1` and `B_1` reify to
% `true`.
','(A_1, B_1, T) :-
    if_(A_1, call(B_1, T), T = false).

:- meta_predicate(';'(1, 1, ?)).

%% ';'(:A_1, :B_1, ?T).
%
% Reified disjunction. `T` is `true` iff at least one of `A_1` and `B_1`
% reifies to `true`.
';'(A_1, B_1, T) :-
    if_(A_1, T = true, call(B_1, T)).

:- meta_predicate(cond_t(1, 0, ?)).

%% cond_t(:If_1, :Then_0, ?T).
%
% Reified conditional. If `If_1` reifies to `true`, `Then_0` is called and
% `T` is `true`; otherwise `T` is `false`.
cond_t(If_1, Then_0, T) :-
   if_(If_1, ( Then_0, T = true ), T = false ).

%% memberd_t(?E, ?Xs, ?T).
%
% Reified list membership using disequality constraints. `T` is `true` iff
% `E` is a member of `Xs`, and `false` iff it is different from every member.
memberd_t(E, Xs, T) :-
   i_memberd_t(Xs, E, T).

i_memberd_t([], _, false).
i_memberd_t([X|Xs], E, T) :-
   if_( X = E, T = true, i_memberd_t(Xs, E, T) ).

:- meta_predicate(tmember(2, ?)).

%% tmember(:Pred_2, ?Xs).
%
% True if `Pred_2` reifies to `true` for at least one element of `Xs`.
tmember(P_2, [X|Xs]) :-
   if_( call(P_2, X), true, tmember(P_2, Xs) ).

:- meta_predicate(tmember_t(2, ?, ?)).

%% tmember_t(:Pred_2, ?Xs, ?T).
%
% Reified form of `tmember/2`. `T` is `true` iff `Pred_2` reifies to `true`
% for at least one element of `Xs`.
tmember_t(_P_2, [], false).
tmember_t(P_2, [X|Xs], T) :-
   if_( call(P_2, X), T = true, tmember_t(P_2, Xs, T) ).
