% Места в списке идут по кругу вправо.

sprava(X, Y, [mesto(Y, _), mesto(X, _), _, _]).
sprava(X, Y, [_, mesto(Y, _), mesto(X, _), _]).
sprava(X, Y, [_, _, mesto(Y, _), mesto(X, _)]).
sprava(X, Y, [mesto(X, _), _, _, mesto(Y, _)]).

sleva(X, Y, Mesta) :-
    sprava(Y, X, Mesta).

reshenie(Flora, Sport, Kosmos) :-
    % Нафа ставим первым, Нуф сидит напротив него.
    permutation([wolf, nif], [Vtoroy, Chetvertyy]),
    permutation([flora, sport, kosmos, fauna],
                [Tema1, Tema2, Tema3, Tema4]),

    Mesta = [mesto(naf, Tema1),
             mesto(Vtoroy, Tema2),
             mesto(nuf, Tema3),
             mesto(Chetvertyy, Tema4)],

    sleva(wolf, naf, Mesta),
    member(mesto(wolf, fauna), Mesta),
    Tema3 \= sport,

    member(mesto(Kosmos, kosmos), Mesta),
    sprava(nif, Kosmos, Mesta),

    member(mesto(Flora, flora), Mesta),
    member(mesto(Sport, sport), Mesta).
