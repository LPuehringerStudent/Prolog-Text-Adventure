% ============================================
% enemies.pl — Enemy definitions, AI, and combat
% ============================================

:- dynamic(enemy/4).

% --- Enemy Definitions ---
% enemy(Id, Location, Health, Strength)

init_enemies :-
    retractall(enemy(_,_,_,_)),
    asserta(enemy(police_officer, village_square, 40, 10)),
    asserta(enemy(collaborator_informant, village_square, 20, 5)),
    asserta(enemy(kenpeitai, police_station, 60, 15)),
    asserta(enemy(mounted_police, town_center, 50, 12)),
    asserta(enemy(warehouse_guard, rice_warehouse, 45, 11)),
    asserta(enemy(border_patrol, mountain_pass, 55, 14)).

% --- Listing Enemies ---

list_enemies_here(Room) :-
    enemy(Id, Room, _, _),
    format("⚔️  A ~w is here!~n", [Id]),
    fail.
list_enemies_here(_).

% --- Combat ---

attack :-
    player_location(Room),
    enemy(Id, Room, EHP, EST),
    player_strength(STR),
    NewEHP is EHP - STR,
    format("~n⚔️  You attack the ~w!~n", [Id]),
    (NewEHP =< 0 ->
        retract(enemy(Id, Room, _, _)),
        format("💀 The ~w falls!~n", [Id]),
        format("You have defeated the enemy.~n", []),
        change_heat(10),
        !
    ;
        retract(enemy(Id, Room, EHP, EST)),
        asserta(enemy(Id, Room, NewEHP, EST)),
        format("The ~w staggers (~w HP remaining).~n", [Id, NewEHP]),
        enemy_counterattack(Id, EST),
        !
    ).

attack :-
    format("~nThere is nothing to fight here.~n", []).

enemy_counterattack(Id, EST) :-
    format("The ~w strikes back for ~w damage!~n", [Id, EST]),
    damage_player(EST).

% --- Flee ---

flee :-
    player_location(Room),
    enemy(Id, Room, _, EST),
    (Id == mounted_police ->
        format("~n🏇 The mounted police chase you down: there is no escape on horseback!~n", []),
        enemy_counterattack(Id, EST),
        !
    ;
        random(0, 100, R),
        (R < 50 ->
            format("~n🏃 You scramble away and escape! The ~w loses your trail.~n", [Id]),
            !
        ;
            format("~n🏃 You try to flee, but the ~w catches you!~n", [Id]),
            enemy_counterattack(Id, EST),
            !
        )
    ).

flee :-
    format("~nThere is nothing to flee from.~n", []).

% --- Bribe ---

bribable(police_officer).
bribable(warehouse_guard).

bribe(Item) :-
    ground(Item),
    player_location(Room),
    enemy(Id, Room, _, _),
    bribable(Id),
    holding(Item),
    retract(holding(Item)),
    retract(enemy(Id, Room, _, _)),
    format("~n💰 You offer the ~w to the ~w.~n", [Item, Id]),
    format("They accept the bribe and walk away.~n", []),
    change_reputation(-5),
    !.

bribe(Item) :-
    player_location(Room),
    enemy(Id, Room, _, _),
    bribable(Id),
    \+ holding(Item),
    format("~nYou don't have a ~w to bribe with.~n", [Item]),
    !.

bribe(_) :-
    player_location(Room),
    enemy(_, Room, _, _),
    format("~nThis enemy cannot be bribed.~n", []),
    !.

bribe(_) :-
    format("~nThere is no one here to bribe.~n", []).

% --- Distract ---

distract :-
    player_location(town_center),
    enemy(mounted_police, town_center, _, EST),
    random(0, 100, R),
    (R < 30 ->
        retract(enemy(mounted_police, town_center, _, _)),
        format("~n🎆 You throw a firecracker into the street! The horses panic and the police scatter!~n", []),
        change_heat(5),
        !
    ;
        format("~n🎆 Your distraction fails. The mounted police see you!~n", []),
        enemy_counterattack(mounted_police, EST),
        !
    ).

distract :-
    player_location(Room),
    enemy(_, Room, _, _),
    format("~nThere is nothing here to distract.~n", []),
    !.

distract :-
    format("~nThere is no one here to distract.~n", []).

% --- Random Encounters ---

maybe_spawn_enemy :-
    player_heat(Heat),
    Heat > 50,
    random(0, 100, R),
    R < 30,
    player_location(Room),
    \+ enemy(_, Room, _, _),
    random(0, 2, T),
    (T == 0 ->
        asserta(enemy(police_officer, Room, 40, 10)),
        format("~n🚨 A police officer bursts in, looking for suspicious activity!~n", [])
    ;
        asserta(enemy(kenpeitai, Room, 60, 15)),
        format("~n🚨 A kenpeitai officer storms in, demanding papers!~n", [])
    ),
    !.

maybe_spawn_enemy.
