:- use_module(library(files)).

test :-
        (   directory_exists("issue_3366_dir") ->
            true
        ;   make_directory("issue_3366_dir")
        ),
        catch(open("issue_3366_dir", write, _), error(Error, _), true),
        writeq(Error),
        nl.
