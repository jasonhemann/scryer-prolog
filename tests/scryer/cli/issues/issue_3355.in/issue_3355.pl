test :-
    current_op(Priority, fy, Op),
    Op = (\),
    writeq(general(Priority, Op)),
    nl,
    current_op(200, fy, Op1),
    Op1 = (\),
    writeq(constrained(Op1)),
    nl.
