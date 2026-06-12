run :-
        catch(current_predicate(http/http_open:_), error(Error, _), true),
        writeq(Error),
        nl.

:- initialization(run).
