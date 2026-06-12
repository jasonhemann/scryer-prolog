:- use_module(library(dcgs)).
:- use_module(library(files)).
:- use_module(library(iso_ext)).
:- use_module(library(pio)).

invalid_file(File) :-
    setup_call_cleanup(open(File, write, S, [type(binary)]),
                       put_byte(S, 255),
                       close(S)).

representation_character_error(error(representation_error(character), _)).

check_get_char(File) :-
    setup_call_cleanup(open(File, read, S),
                       catch(get_char(S, _), E, true),
                       close(S)),
    representation_character_error(E).

check_get_code(File) :-
    setup_call_cleanup(open(File, read, S),
                       catch(get_code(S, _), E, true),
                       close(S)),
    representation_character_error(E).

check_phrase_from_file(File) :-
    catch(phrase_from_file(seq(_), File), E, true),
    representation_character_error(E).

main :-
    File = "issue2250_invalid_utf8.bin",
    call_cleanup((invalid_file(File),
                  check_get_char(File),
                  check_get_code(File),
                  check_phrase_from_file(File),
                  write(ok)),
                 catch(delete_file(File), _, true)).

:- initialization(main).
