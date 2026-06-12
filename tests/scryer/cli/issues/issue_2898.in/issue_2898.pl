test :-
    catch(predicate_property(_Predicate, _Property), Error, true),
    writeq(Error),
    nl,
    catch(predicate_property(_Module:_Predicate0, _Property0), Error0, true),
    writeq(Error0),
    nl.
