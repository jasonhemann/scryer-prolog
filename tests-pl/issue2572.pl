:- use_module(library(os)).

main :-
    setenv("SCRYER_ISSUE_2572", "enumerated"),
    getenv(Key, Value),
    Key = "SCRYER_ISSUE_2572",
    Value = "enumerated",
    write(ok).

:- initialization(main).
