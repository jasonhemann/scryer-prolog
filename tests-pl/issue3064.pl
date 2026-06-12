:- use_module(library(dcgs)).
:- use_module(library(files)).
:- use_module(library(iso_ext)).
:- use_module(library(pio)).

create_invalid_text_file(File) :-
    setup_call_cleanup(
        open(File, write, Stream, [type(binary)]),
        (   put_byte(Stream, 255),
            put_byte(Stream, 65)
        ),
        close(Stream)).

get_char_from_file(File) :-
    setup_call_cleanup(
        open(File, read, Stream),
        get_char(Stream, _),
        close(Stream)).

error_term(Goal, Error) :-
    catch(Goal, error(Error, _), true).

main :-
    File = "issue3064_invalid_text.bin",
    call_cleanup(
        (   create_invalid_text_file(File),
            error_term(get_char_from_file(File), GetCharError),
            error_term(phrase_from_file(seq(_), File), PhraseError),
            writeq(GetCharError-PhraseError)
        ),
        delete_file(File)).

:- initialization(main).
