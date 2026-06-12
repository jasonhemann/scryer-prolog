:- use_module(library(charsio)).

:- initialization(main).

main :-
    catch(read_from_chars("(|) = T.", _), error(Error, _), true),
    writeq(Error),
    nl.
