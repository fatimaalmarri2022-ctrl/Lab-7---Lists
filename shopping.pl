% ARTI 303 - Programming for AI
% Lab 7 - Shopping Program
% Deliverable: shopping.pl
% Run with SWI-Prolog using: ?- shopping.

% Start the program with a basket containing five items.
shopping :-
    InitialBasket = [coffee, milk, chocolate, apple, juice],
    menu(InitialBasket).

% Display the menu and process the user's choice.
% The menu is called again after every action.
menu(Basket) :-
    nl,
    write('** SHOPPING LIST **'), nl,
    write('d. display all items.'), nl,
    write('a. Add an item to the list.'), nl,
    write('e. exit.'), nl,
    write('ENTER YOUR CHOICE: '),
    read_line_to_string(user_input, Choice),
    process_choice(Choice, Basket).

% Display all items, then show the menu again.
process_choice("d", Basket) :-
    nl,
    write('Your shopping list:'), nl,
    display_items(Basket),
    menu(Basket).

% Add a new item to the end of the list, then show the menu again.
process_choice("a", Basket) :-
    write('Enter the item you want to add it: '),
    read_line_to_string(user_input, ItemInput),
    normalize_space(string(CleanItem), ItemInput),
    (   CleanItem = ""
    ->  write('No item was entered. Nothing was added.'), nl,
        menu(Basket)
    ;   atom_string(Item, CleanItem),
        append(Basket, [Item], NewBasket),
        write('The item has been added.'), nl,
        menu(NewBasket)
    ).

% Exit the program.
process_choice("e", _Basket) :-
    nl,
    write('Goodbye!'), nl.

% Handle end-of-file safely.
process_choice(end_of_file, _Basket) :-
    nl,
    write('Goodbye!'), nl.

% Handle an invalid menu choice.
process_choice(_Choice, Basket) :-
    nl,
    write('Invalid choice. Please enter d, a, or e.'), nl,
    menu(Basket).

% Recursive display:
% Base case - stop when the list is empty.
display_items([]).

% Recursive case - display the head, then process the tail.
display_items([Head|Tail]) :-
    write(Head), nl,
    display_items(Tail).
