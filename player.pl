% ============================================
% player.pl — Player state, stats, and inventory
% ============================================

% --- Dynamic Declarations ---
:- dynamic(player_location/1).
:- dynamic(player_health/1).
:- dynamic(player_strength/1).
:- dynamic(player_reputation/1).
:- dynamic(player_heat/1).
:- dynamic(player_hope/1).
:- dynamic(sister_status/1).
:- dynamic(mother_alive/1).
:- dynamic(brother_status/1).
:- dynamic(game_act/1).
:- dynamic(holding/1).
:- dynamic(movement_documented/1).
:- dynamic(informed_count/1).
:- dynamic(villagers_convinced/1).
:- dynamic(journal_found/1).

% --- Initialization ---

init_player :-
    retractall(player_location(_)),
    retractall(player_health(_)),
    retractall(player_strength(_)),
    retractall(player_reputation(_)),
    retractall(player_heat(_)),
    retractall(player_hope(_)),
    retractall(sister_status(_)),
    retractall(mother_alive(_)),
    retractall(brother_status(_)),
    retractall(game_act(_)),
    retractall(holding(_)),
    retractall(quest(_,_,_)),
    retractall(quest_progress(_,_)),
    retractall(movement_documented(_)),
    retractall(informed_count(_)),
    retractall(villagers_convinced(_)),
    retractall(journal_found(_)),
    asserta(player_location(home)),
    asserta(player_health(100)),
    asserta(player_strength(8)),
    asserta(player_reputation(30)),
    asserta(player_heat(10)),
    asserta(player_hope(50)),
    asserta(sister_status(home)),
    asserta(mother_alive(true)),
    asserta(brother_status(prison)),
    asserta(game_act(1)),
    asserta(movement_documented(false)),
    asserta(informed_count(0)),
    asserta(villagers_convinced(0)),
    asserta(journal_found(false)).

% --- Status Display ---

status :-
    player_location(Loc),
    player_health(HP),
    player_strength(STR),
    player_reputation(Rep),
    player_heat(Heat),
    player_hope(Hope),
    game_act(Act),
    sister_status(Sis),
    mother_alive(Mom),
    brother_status(Bro),
    format("~n┌────────────────────────────────────────┐~n", []),
    format("│  📊 STATUS: Act ~d │~n", [Act]),
    format("├────────────────────────────────────────┤~n", []),
    hp_bar(HP),
    format("│  💪 Strength:   ~d │~n", [STR]),
    format("│  📍 Location:   ~w │~n", [Loc]),
    format("├────────────────────────────────────────┤~n", []),
    format("│  📢 Reputation: ~d   🔥 Heat: ~d   🕯️ Hope: ~d │~n", [Rep, Heat, Hope]),
    format("├────────────────────────────────────────┤~n", []),
    format("│  👨‍👩‍👧 Family │~n", []),
    family_line('Sister', Sis),
    family_line_mother(Mom),
    family_line('Brother', Bro),
    format("└────────────────────────────────────────┘~n", []),
    heat_warning(Heat).

hp_bar(HP) :-
    Hearts is HP // 10,
    Broken is 10 - Hearts,
    format("│  ", []),
    print_hearts(Hearts),
    print_broken(Broken),
    format(" (~d/100) │~n", [HP]).

print_hearts(0) :- !.
print_hearts(N) :-
    N > 0,
    format("❤️ ", []),
    N1 is N - 1,
    print_hearts(N1).

print_broken(0) :- !.
print_broken(N) :-
    N > 0,
    format("💔 ", []),
    N1 is N - 1,
    print_broken(N1).

family_line(Name, Status) :-
    format("│    ~w: ~w │~n", [Name, Status]).

family_line_mother(true) :-
    format("│    Mother: alive (coughing) │~n", []).
family_line_mother(false) :-
    format("│    Mother: deceased │~n", []).

heat_warning(Heat) :-
    Heat > 70,
    format("~n🚨 WARNING: The authorities are watching you closely!~n", []).
heat_warning(Heat) :-
    Heat =< 70.

% --- State Mutators ---

% Health
damage_player(Amount) :-
    player_health(HP),
    NewHP is HP - Amount,
    (NewHP =< 0 ->
        retract(player_health(_)),
        asserta(player_health(0)),
        die
    ;
        retract(player_health(_)),
        asserta(player_health(NewHP))
    ).

heal_player(Amount) :-
    player_health(HP),
    NewHP is HP + Amount,
    (NewHP > 100 ->
        retract(player_health(_)),
        asserta(player_health(100))
    ;
        retract(player_health(_)),
        asserta(player_health(NewHP))
    ).

% Reputation
set_reputation(Value) :-
    retract(player_reputation(_)),
    asserta(player_reputation(Value)).

change_reputation(Delta) :-
    player_reputation(Rep),
    NewRep is Rep + Delta,
    set_reputation(NewRep).

% Heat
set_heat(Value) :-
    retract(player_heat(_)),
    asserta(player_heat(Value)).

change_heat(Delta) :-
    player_heat(Heat),
    NewHeat is Heat + Delta,
    set_heat(NewHeat).

% Hope
set_hope(Value) :-
    retract(player_hope(_)),
    asserta(player_hope(Value)).

change_hope(Delta) :-
    player_hope(Hope),
    NewHope is Hope + Delta,
    set_hope(NewHope).

% Act
advance_act :-
    game_act(Act),
    NewAct is Act + 1,
    NewAct =< 3,
    retract(game_act(_)),
    asserta(game_act(NewAct)),
    format("~n📜 The story advances to Act ~d...~n", [NewAct]),
    act_events(NewAct),
    check_ending, !.

advance_act :-
    format("The story cannot advance further.~n", []).

act_events(2) :- act_2_events.
act_events(3) :- act_3_events.
act_events(_).

check_act_ending :-
    check_ending,
    !.
check_act_ending.

% Movement Documentation
document_movement :-
    movement_documented(true), !.

document_movement :-
    retract(movement_documented(_)),
    asserta(movement_documented(true)),
    format("~n📝 You have documented the movement. Your testimony could reach the world.~n", []), !.

% Death
die :-
    check_death_ending,
    !.

die :-
    format("~n💀 You have died. The morning calm fades to eternal night.~n", []),
    format("Game Over.~n~n", []),
    halt.
