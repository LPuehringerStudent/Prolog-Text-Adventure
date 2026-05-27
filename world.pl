% ============================================
% world.pl — Rooms, connections, and world state
% ============================================

:- dynamic(blocked_exit/2).

% --- Rooms: room(Id, DisplayName, Description) ---

room(home, 'Your Family Home',
    'A traditional hanok with a courtyard garden. The ondol floor is warm, but the house feels hollow since your brother\'s arrest. Your mother\'s cough echoes from the inner room. On the wooden table lies a half-eaten bowl of barley. The rice was taken by tax collectors last week. Through the paper doors, you can hear the village stirring with unusual energy.').

room(village_school, 'The Village School',
    'Once a place where children learned the Thousand Character Classic and Korean poetry. Now Japanese grammar posters cover the walls. The blackboard still has yesterday\'s lesson: "Naisen ittai": Japan and Korea are one body. Your chalk sits on the desk. Outside, you hear students whispering about Seoul.').

room(village_square, 'Village Square',
    'An ancient gingko tree dominates the center. Elders used to gather here to debate village affairs. Today, a crowd is forming. Someone is reading a crumpled leaflet: the Korean Declaration of Independence. A Japanese police officer watches from the corner, hand on his baton.').

room(market, 'The Market',
    'Stalls that once overflowed with rice, persimmons, and dried fish now stand half-empty. Japanese merchants sell imported goods at prices no Korean farmer can afford. A sign announces: "Rice collection quota increased." An old woman is selling her wedding ring for a bag of barley.').

room(town_center, 'Town Center',
    'The heart of colonial administration. Japanese flags hang from every building. A military truck rumbles past. Groups of students are marching, chanting "Manse!" (Long live Korea!). Mounted police are forming a line. The air smells of tear gas and fear.').

room(police_station, 'Police Station',
    'A concrete building that replaced the old magistrate\'s office. Through the barred windows, you hear screams. Your brother might be in one of these cells. A Japanese officer sits at a desk, writing names in a ledger. The walls are covered with wanted posters. Some with faces you recognize.').

room(prison, 'The Holding Cells',
    'Dark, damp, and freezing. Prisoners are packed into cells meant for five. Your brother\'s face is visible in the third cell: bruised but alive. A guard patrols with a rifle. To free anyone here, you\'ll need a key, a distraction, or an incredible bluff.').

room(shinto_shrine, 'Shinto Shrine Construction Site',
    'On the hill where the village shrine to the mountain spirit once stood, workers are building a Japanese Shinto shrine. Korean laborers work under Japanese supervisors. A pile of sacred Korean talismans burns in a bonfire. The symbolism is not subtle.').

room(rice_warehouse, 'Colonial Rice Warehouse',
    'Mountains of rice in burlap sacks, all marked for shipment to Osaka. Korean farmers starve while their harvest sits here under armed guard. The Oriental Development Company\'s logo is stamped on every crate. This is the economy of colonialism in physical form.').

room(government_hall, 'Government Hall',
    'The former Korean governor\'s residence, now flying the Rising Sun flag. Portrait of Emperor Meiji glares from every wall. Bureaucrats shuffle papers that decide who eats and who starves. Ito Hirobumi\'s assassination is still celebrated in secret whispers.').

room(outskirts, 'Village Outskirts',
    'Pine forests and terraced fields. A few families hide here, afraid of the police raids. A foreign missionary\'s compound is visible to the west. To the north, the mountain paths lead toward Manchuria -> freedom, if you can survive the cold and the patrols.').

room(foreign_mission, 'Foreign Missionary Compound',
    'A Methodist mission run by Americans. They are technically neutral, but their presence offers a fragile protection. Missionary Mary F. Scranton documented the Eulsa Treaty signing. She can smuggle letters to the outside world, if she trusts you.').

room(hidden_cave, 'Righteous Army Hideout',
    'A cave behind a waterfall. Korean resistance fighters: remnants of the Righteous Army (Uibyeong) -> they have stockpiled weapons here. Old men with young eyes sit around a fire, planning impossible victories. The spirit of resistance lives in damp shadows.').

room(mountain_pass, 'Mountain Pass',
    'The border between life and death. Snow-covered trails wind through granite peaks. Japanese patrols sweep through weekly. If you have a guide, a map, and luck, you might reach Manchuria. If not, the mountains will bury you beside generations of exiles.').

room(manchurian_border, 'The Yalu River Crossing',
    'The river is half-frozen. On the far bank: China, and beyond it, the Korean Provisional Government in Shanghai. Behind you: everything you\'ve ever known, everyone you couldn\'t save. A border guard\'s lantern flickers in the dark.').

% --- Connections: connection(From, Direction, To) ---
% Home
connection(home, east, village_square).
connection(home, south, village_school).
% Village School
connection(village_school, north, home).
connection(village_school, east, village_square).
% Village Square
connection(village_square, west, home).
connection(village_square, north, market).
connection(village_square, east, outskirts).
connection(village_square, south, town_center).
% Market
connection(market, south, village_square).
% Town Center
connection(town_center, north, village_square).
connection(town_center, east, police_station).
connection(town_center, south, shinto_shrine).
connection(town_center, west, government_hall).
% Police Station
connection(police_station, west, town_center).
connection(police_station, south, prison).
% Prison
connection(prison, north, police_station).
% Shinto Shrine
connection(shinto_shrine, north, town_center).
connection(shinto_shrine, east, rice_warehouse).
% Rice Warehouse
connection(rice_warehouse, west, shinto_shrine).
connection(rice_warehouse, north, government_hall).
% Government Hall
connection(government_hall, north, town_center).
connection(government_hall, east, rice_warehouse).
% Outskirts
connection(outskirts, west, village_square).
connection(outskirts, north, mountain_pass).
connection(outskirts, east, foreign_mission).
% Foreign Mission
connection(foreign_mission, west, outskirts).
% Hidden Cave
connection(hidden_cave, east, outskirts).
connection(hidden_cave, up, mountain_pass).
% Mountain Pass
connection(mountain_pass, south, outskirts).
connection(mountain_pass, down, hidden_cave).
connection(mountain_pass, north, manchurian_border).
% Manchurian Border
connection(manchurian_border, south, mountain_pass).

% --- Navigation ---

% Special case: mountain pass crossing without map
go(north) :-
    player_location(mountain_pass),
    \+ holding(mountain_map),
    random(0, 100, R),
    R < 30,
    retract(player_location(_)),
    asserta(player_location(manchurian_border)),
    look,
    maybe_spawn_enemy,
    check_cold_damage,
    check_quest_completion(long_march),
    check_act_transition,
    check_ending,
    !.

go(north) :-
    player_location(mountain_pass),
    \+ holding(mountain_map),
    format("~n🏔️  The mountain paths are treacherous without a map. You wander for hours and end up back where you started, frostbitten and exhausted.~n", []),
    damage_player(20),
    !.

go(Direction) :-
    ground(Direction),
    player_location(Current),
    connection(Current, Direction, Next),
    \+ blocked_exit(Current, Direction),
    retract(player_location(_)),
    asserta(player_location(Next)),
    look,
    maybe_spawn_enemy,
    check_cold_damage,
    check_quest_completion(long_march),
    check_act_transition,
    check_ending,
    !.

go(Direction) :-
    player_location(Current),
    blocked_exit(Current, Direction),
    format("That way is blocked.~n", []), !.

go(_) :-
    format("You cannot go that way.~n", []).

% --- Looking Around ---

look :-
    player_location(Room),
    room(Room, Name, Desc),
    format("~n=== ~w ===~n~w~n", [Name, Desc]),
    list_items_here(Room),
    list_npcs_here(Room),
    list_enemies_here(Room),
    list_exits(Room).

list_exits(Room) :-
    connection(Room, Dir, _),
    \+ blocked_exit(Room, Dir),
    format("There is a path to the ~w.~n", [Dir]),
    fail.
list_exits(_).

% --- Act Transition Events ---

act_2_events :-
    format("~n🔥 ACT II: THE IRON HAND~n", []),
    format("March 2, 1919. The crackdown begins.~n", []),
    format("Gunshots echo from the town center. Students scatter into alleys.~n", []),
    format("Your sister has gone to the square. The streets are no longer safe.~n~n", []),
    asserta(blocked_exit(town_center, south)),
    (enemy(mounted_police, town_center, _, _) -> true ; asserta(enemy(mounted_police, town_center, 50, 12))),
    retract(npc(sister, home, _)),
    asserta(npc(sister, village_square, 'Your Sister')),
    retract(sister_status(_)),
    asserta(sister_status(protest)),
    change_heat(15),
    !.

act_3_events :-
    format("~n🌑 ACT III: THE LONG NIGHT~n", []),
    format("March 3, 1919. House-to-house searches.~n", []),
    format("The village headman works with the police. Trust no one.~n~n", []),
    (blocked_exit(town_center, south) -> retract(blocked_exit(town_center, south)) ; true),
    (enemy(village_headman, home, _, _) -> true ; asserta(enemy(village_headman, home, 30, 8))),
    change_heat(10),
    !.

% --- Environmental Hazards ---

check_cold_damage :-
    player_location(Loc),
    (Loc == mountain_pass ; Loc == manchurian_border),
    \+ holding(warm_blanket),
    format("~n❄️  The biting cold cuts through your clothes. You lose 5 health to frostbite.~n", []),
    damage_player(5), !.
check_cold_damage.
