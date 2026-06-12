:- use_module(library(charsio)).

:- set_prolog_flag(double_quotes, codes).

syntax_error(Chars) :-
    catch((read_from_chars(Chars, _), false),
          error(syntax_error(_), _),
          true).

main :-
    "abc"||K = [97,98,99|K],
    ""||K == K,
    "a"||"b"||"c" = [97,98,99],
    "α"||Tail = [945|Tail],
    atom_chars('[97,98]||Tail.', ListSyntax),
    syntax_error(ListSyntax),
    write(ok).

:- initialization(main).
