% ============================================
% quests.pl — Quest system: give, track, complete, fail
% ============================================

:- dynamic(quest/3).
:- dynamic(quest_progress/2).

% --- Core Predicates ---

give_quest(Id, Description) :-
    asserta(quest(Id, Description, active)),
    format('Quest accepted: ~w.~n', [Description]).

complete_quest(Id) :-
    quest(Id, Desc, active),
    retract(quest(Id, Desc, active)),
    asserta(quest(Id, Desc, completed)),
    quest_reward(Id),
    check_villagers_convinced(Id),
    check_act_transition,
    format('~n✅ Quest completed: ~w!~n', [Desc]), !.

complete_quest(Id) :-
    format('Cannot complete quest ~w.~n', [Id]).

fail_quest(Id) :-
    quest(Id, Desc, active),
    retract(quest(Id, Desc, active)),
    asserta(quest(Id, Desc, failed)),
    quest_penalty(Id),
    format('~n❌ Quest failed: ~w.~n', [Desc]), !.

fail_quest(Id) :-
    format('Cannot fail quest ~w.~n', [Id]).

has_quest(Id) :-
    quest(Id, _, active).

quests :-
    quest(_, _, active),
    format('~n📋 Active Quests:~n', []),
    list_quests, !.

quests :-
    format('~nYou have no active quests.~n', []).

list_quests :-
    quest(Id, Desc, active),
    format('  • ~w: ~w~n', [Id, Desc]),
    fail.
list_quests.

% --- Accept Quest ---

accept_quest(declaration) :-
    player_location(village_square),
    npc(revolutionary_yi, village_square, _),
    \+ has_quest(declaration),
    give_quest(declaration, 'Distribute the Declaration of Independence'), !.

accept_quest(journal) :-
    player_location(home),
    npc(mother, home, _),
    \+ has_quest(journal),
    give_quest(journal, 'Hide your brother\'s journal'), !.

accept_quest(eyes_of_the_world) :-
    player_location(foreign_mission),
    npc(missionary_mary, foreign_mission, _),
    \+ has_quest(eyes_of_the_world),
    give_quest(eyes_of_the_world, 'Collect evidence for the missionary'), !.

accept_quest(long_march) :-
    player_location(hidden_cave),
    npc(resistance_leader_ji, hidden_cave, _),
    \+ has_quest(long_march),
    give_quest(long_march, 'Escape to Manchuria'), !.

accept_quest(rice_and_tears) :-
    player_location(market),
    npc(starving_farmer, market, _),
    \+ has_quest(rice_and_tears),
    give_quest(rice_and_tears, 'Steal rice for your mother'), !.

accept_quest(prisoner) :-
    player_location(home),
    npc(sister, home, _),
    sister_status(arrested),
    \+ has_quest(prisoner),
    give_quest(prisoner, 'Free your sister'), !.

accept_quest(the_name) :-
    player_location(village_school),
    npc(student_minho, village_school, _),
    \+ has_quest(the_name),
    give_quest(the_name, 'Hide the student\'s Korean book'), !.

accept_quest(_) :-
    format('No one here is offering that quest, or you already have it.~n', []).

% --- Quest Rewards ---

quest_reward(declaration) :-
    change_reputation(20),
    change_hope(10).

quest_reward(journal) :-
    change_reputation(15).

quest_reward(rice_and_tears) :-
    change_hope(25).

quest_reward(prisoner) :-
    change_hope(30).

quest_reward(eyes_of_the_world) :-
    change_reputation(30).

quest_reward(long_march) :-
    change_reputation(10),
    change_hope(20).

quest_reward(the_name) :-
    change_reputation(10).

quest_reward(the_shrine) :-
    change_hope(15).

quest_reward(the_photograph) :-
    change_reputation(15).

% --- Quest Penalties ---

quest_penalty(declaration) :-
    change_heat(30).

quest_penalty(journal) :-
    change_hope(-50).

quest_penalty(rice_and_tears) :-
    change_heat(40).

quest_penalty(prisoner) :-
    format('Your sister has been deported. She is gone forever.~n', []),
    retract(sister_status(_)),
    asserta(sister_status(deported)).

quest_penalty(eyes_of_the_world) :-
    format('The missionary has been expelled. The evidence is lost.~n', []).

quest_penalty(long_march) :-
    format('You are lost in the mountains.~n', []),
    die.

quest_penalty(_) :-
    true.

% --- Q1: The Declaration ---
% Completes when talking to revolutionary_yi with independence_leaflet
% while the quest is active.

check_quest_completion(declaration) :-
    has_quest(declaration),
    holding(independence_leaflet),
    complete_quest(declaration), !.

% --- Q5: Eyes of the World ---
% Completes when holding all 3 evidence items at foreign_mission

check_quest_completion(eyes_of_the_world) :-
    has_quest(eyes_of_the_world),
    holding(rice_ledger),
    holding(shipping_manifest),
    holding(police_ledger),
    document_movement,
    complete_quest(eyes_of_the_world), !.

% --- Q3: Rice and Tears ---
% Completes when talking to starving_farmer with rice_sack

check_quest_completion(rice_and_tears) :-
    has_quest(rice_and_tears),
    player_location(market),
    npc(starving_farmer, market, _),
    holding(rice_sack),
    complete_quest(rice_and_tears), !.

% --- Q2: The Journal ---
% Completes when journal is found and talking to mother

check_quest_completion(journal) :-
    has_quest(journal),
    journal_found(true),
    complete_quest(journal), !.

% --- Q6: The Long March ---
% Completes when reaching manchurian_border with mountain_map and patrol_schedule

check_quest_completion(long_march) :-
    has_quest(long_march),
    player_location(manchurian_border),
    holding(mountain_map),
    holding(patrol_schedule),
    complete_quest(long_march), !.

check_quest_completion(long_march).

% --- Act Transition Logic ---

check_act_transition :-
    game_act(1),
    quest(declaration, _, completed),
    advance_act, !.

check_act_transition :-
    game_act(2),
    quest(eyes_of_the_world, _, completed),
    advance_act, !.

check_act_transition :-
    game_act(1),
    quest(eyes_of_the_world, _, completed),
    advance_act, !.

check_act_transition :-
    game_act(1),
    player_location(town_center),
    advance_act, !.

check_act_transition.

% --- Villagers Convinced Tracking ---

check_villagers_convinced(declaration) :-
    villagers_convinced(N),
    NewN is N + 1,
    retract(villagers_convinced(_)),
    asserta(villagers_convinced(NewN)), !.

check_villagers_convinced(rice_and_tears) :-
    villagers_convinced(N),
    NewN is N + 1,
    retract(villagers_convinced(_)),
    asserta(villagers_convinced(NewN)), !.

check_villagers_convinced(_).

% --- Puzzle: Prison Break ---

free(brother) :-
    player_location(prison),
    (holding(patrol_schedule), holding(shiv) ->
        format("~n🗝️  You time the guard's patrol perfectly and pick the lock with the shiv.~n", []),
        format("Your brother slips out, silent as smoke.~n", []),
        free_brother_success
    ; holding(rice_sack), holding(japanese_textbook) ->
        format("~n💰 You negotiate with the jailor in broken Japanese, offering rice and a textbook.~n", []),
        format("He looks around, then unlocks the cell.~n", []),
        free_brother_success
    ; holding(explosives) ->
        format("~n💥 You set off a small explosion near the warehouse. Guards rush out.~n", []),
        format("In the chaos, you unlock your brother's cell.~n", []),
        change_heat(20),
        free_brother_success
    ; holding(forged_pass), holding(official_stamp) ->
        format("~n🎫 You pose as a colonial inspector with forged papers and an official stamp.~n", []),
        format("The guards salute and hand over the keys.~n", []),
        free_brother_success
    ;
        format("~n⛓️  You have no way to break him out. You need tools, bribes, or a brilliant bluff.~n", []),
        !
    ).

free(brother) :-
    player_location(prison),
    format("~n⛓️  You have no way to break him out. You need tools, bribes, or a brilliant bluff.~n", []), !.

free(sister) :-
    player_location(prison),
    sister_status(arrested),
    (holding(patrol_schedule), holding(shiv) ->
        format("~n🗝️  You slip past the guards and free your sister from her cell.~n", []),
        free_sister_success
    ; holding(rice_sack), holding(japanese_textbook) ->
        format("~n💰 The jailor accepts your bribe and unlocks her cell.~n", []),
        free_sister_success
    ; holding(explosives) ->
        format("~n💥 An explosion draws the guards away. You free your sister in the chaos.~n", []),
        change_heat(20),
        free_sister_success
    ; holding(forged_pass), holding(official_stamp) ->
        format("~n🎫 Your forged credentials convince the guards to release her.~n", []),
        free_sister_success
    ;
        format("~n⛓️  You cannot free her without a plan.~n", []),
        !
    ).

free(sister) :-
    player_location(prison),
    format("~nYour sister is not here.~n", []), !.

free(_) :-
    format("~nThere is no one here to free.~n", []).

free_brother_success :-
    retract(brother_status(_)),
    asserta(brother_status(freed)),
    change_hope(30),
    (has_quest(prisoner) -> complete_quest(prisoner) ; true),
    !.

free_sister_success :-
    retract(sister_status(_)),
    asserta(sister_status(freed)),
    change_hope(30),
    (has_quest(prisoner) -> complete_quest(prisoner) ; true),
    !.

% --- Puzzle: Declaration Reading ---

read_declaration :-
    player_location(village_square),
    holding(independence_leaflet),
    villagers_convinced(N),
    N >= 2,
    format("~n📜 You climb onto the stone platform beneath the gingko tree.~n", []),
    format("The crowd falls silent as you read the Declaration of Independence.~n", []),
    format("\"We hereby declare that Korea is an independent state...\"~n", []),
    format("When you finish, the crowd erupts. Manse! Manse! Long live Korea!~n", []),
    change_reputation(50),
    (game_act(1) -> advance_act ; true),
    !.

read_declaration :-
    player_location(village_square),
    holding(independence_leaflet),
    player_reputation(Rep),
    Rep > 60,
    format("~n📜 Your reputation precedes you. The villagers gather without hesitation.~n", []),
    format("You read the Declaration beneath the gingko tree. The crowd roars.~n", []),
    change_reputation(50),
    (game_act(1) -> advance_act ; true),
    !.

read_declaration :-
    player_location(village_square),
    holding(independence_leaflet),
    format("~n📜 You try to read the Declaration, but the crowd is too small.~n", []),
    format("You need to convince more villagers first. Help the starving, spread the word.~n", []),
    format("The police seize your leaflets and burn them.~n", []),
    retract(holding(independence_leaflet)),
    change_heat(40),
    !.

read_declaration :-
    player_location(village_square),
    format("~nYou have no declaration to read.~n", []), !.

read_declaration :-
    format("~nYou must be in the Village Square to read the Declaration.~n", []).
