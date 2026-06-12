run :-
        catch(close(1+1), error(Error, _), true),
        writeq(Error),
        nl.

:- initialization(run).
