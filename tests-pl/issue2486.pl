:- use_module(library(csv)).
:- use_module(library(dcgs)).
:- use_module(library(files), [delete_file/1]).
:- use_module(library(iso_ext), [setup_call_cleanup/3]).
:- use_module(library(pio), [phrase_from_file/2]).

main :-
    File = "issue2486.csv",
    setup_call_cleanup(
        write_csv(File, frame(["col1","col2","col3","col4"], [["one",2,[],"three"]])),
        (   phrase_from_file(seq(Cs), File),
            (   Cs = "col1,col2,col3,col4\none,2,,three" ->
                write(csv_output_ok)
            ;   write(Cs),
                false
            )
        ),
        delete_file(File)
    ).

:- initialization(main).
