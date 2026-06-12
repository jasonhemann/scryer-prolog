:- use_module(library(lists)).

test :-
    findall(Module, current_module(Module), Modules),
    (   lists:member(builtins, Modules) ->
        writeq(enumerates_builtins)
    ;   writeq(missing_builtins)
    ),
    nl,
    (   current_module(builtins) ->
        writeq(instantiated_builtins)
    ;   writeq(missing_instantiated_builtins)
    ),
    nl,
    catch(current_module(1), Error, true),
    writeq(Error),
    nl.
