:- use_module(library(pio)).

test :-
    open("empty.txt", write, Empty),
    close(Empty),
    open("a.txt", write, AStream),
    put_char(AStream, a),
    close(AStream),
    once(phrase_from_file([], "empty.txt")),
    writeq(empty_ok),
    nl,
    once(phrase_from_file([a], "a.txt")),
    writeq(terminal_ok),
    nl.
