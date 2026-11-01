% ARTI 303 - Lab 07
% Lists Tasks

% ==================================
% Task 1: Delete Every Occurrence
% ==================================

% Base Case
deleteElement(_, [], []).

% Recursive Case
deleteElement(X, [H|T], Result) :-
    ( X == H ->
        deleteElement(X, T, Result)
    ;
        Result = [H|Rest],
        deleteElement(X, T, Rest)
    ).


% ==================================
% Task 2: Add at the End
% ==================================

% Base Case
add_at_the_end(X, [], [X]).

% Recursive Case
add_at_the_end(X, [H|T], [H|Rest]) :-
    add_at_the_end(X, T, Rest).