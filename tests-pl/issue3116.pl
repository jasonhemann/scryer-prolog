:- use_module(library(dcgs)).
:- use_module(library(pio)).

main :-
    catch(phrase_from_file(seq(_), 'wambook/wambook.pdf'), error(Error, _), true),
    writeq(Error).

:- initialization(main).
