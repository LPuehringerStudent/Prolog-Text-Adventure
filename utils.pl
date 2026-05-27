% ============================================
% utils.pl — Helper predicates, formatting, randomness, save/load
% ============================================

% Print each string in a list on its own line.
print_lines([]).
print_lines([H|T]) :-
    format("~w~n", [H]),
    print_lines(T).

% Clear the screen using ANSI escape codes.
clear_screen :-
    format("~c~c~c~c~c~c~c~c", [27, 91, 50, 74, 27, 91, 72]).

% Wait for the user to press Enter.
pause :-
    format("~nPress Enter to continue...", []),
    get_char(_),
    nl.

% ============================================
% Save/Load System
% ============================================

save_game(File) :-
    open(File, write, Stream),
    save_dynamic_facts(Stream),
    close(Stream),
    format("💾 Game saved to ~w.~n", [File]).

save_dynamic_facts(Stream) :-
    Predicates = [
        player_location/1, player_health/1, player_strength/1,
        player_reputation/1, player_heat/1, player_hope/1,
        sister_status/1, mother_alive/1, brother_status/1,
        game_act/1, movement_documented/1, informed_count/1,
        villagers_convinced/1, journal_found/1, holding/1,
        item_at/2, quest/3, quest_progress/2,
        enemy/4, npc/3, blocked_exit/2
    ],
    save_preds(Stream, Predicates).

save_preds(_, []).
save_preds(Stream, [Pred/Arity|Rest]) :-
    functor(Term, Pred, Arity),
    write(Stream, 'retractall('),
    write(Stream, Term),
    write(Stream, ').'),
    nl(Stream),
    findall(Term, call(Term), Terms),
    write_asserts(Stream, Terms),
    save_preds(Stream, Rest).

write_asserts(_, []).
write_asserts(Stream, [Term|Terms]) :-
    write(Stream, 'asserta('),
    writeq(Stream, Term),
    write(Stream, ').'),
    nl(Stream),
    write_asserts(Stream, Terms).

load_game(File) :-
    file_exists(File),
    retractall_saved,
    open(File, read, Stream),
    read_and_assert(Stream),
    close(Stream),
    format("📂 Game loaded from ~w.~n", [File]),
    look, !.

load_game(File) :-
    format("❌ Save file not found: ~w.~n", [File]).

read_and_assert(Stream) :-
    read(Stream, Term),
    (Term == end_of_file ->
        true
    ;
        call(Term),
        read_and_assert(Stream)
    ).

retractall_saved :-
    Predicates = [
        player_location/1, player_health/1, player_strength/1,
        player_reputation/1, player_heat/1, player_hope/1,
        sister_status/1, mother_alive/1, brother_status/1,
        game_act/1, movement_documented/1, informed_count/1,
        villagers_convinced/1, journal_found/1, holding/1,
        item_at/2, quest/3, quest_progress/2,
        enemy/4, npc/3, blocked_exit/2
    ],
    retractall_preds(Predicates).

retractall_preds([]).
retractall_preds([Pred/Arity|Rest]) :-
    functor(Term, Pred, Arity),
    retractall(Term),
    retractall_preds(Rest).
