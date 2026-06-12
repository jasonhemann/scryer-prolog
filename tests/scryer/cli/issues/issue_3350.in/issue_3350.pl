test :-
    catch(number_chars(_Number, "not_a_number"), Error, true),
    writeq(Error),
    nl,
    catch(number_chars(_EmptyNumber, ""), EmptyError, true),
    writeq(EmptyError),
    nl.
