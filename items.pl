% ============================================
% items.pl — Item definitions and interactions
% ============================================

:- dynamic(item_at/2).
:- dynamic(holding/1).

% --- Item Placement ---
% Items placed in their starting rooms.
% Hidden items (brothers_journal, hidden_korean_book, hidden_compartment)
% will be revealed by Epic 8 puzzles.

item_at(mothers_amulet, home).
item_at(chalk, village_school).
item_at(japanese_textbook, village_school).
item_at(independence_leaflet, village_square).
item_at(barley_bag, market).
item_at(forged_pass, market).
item_at(rice_ledger, market).
item_at(broken_sign, town_center).
item_at(korean_flag, town_center).
item_at(prison_key, police_station).
item_at(wanted_poster, police_station).
item_at(police_ledger, police_station).
item_at(shiv, prison).
item_at(burning_talisman, shinto_shrine).
item_at(shinto_bell, shinto_shrine).
item_at(workers_tools, shinto_shrine).
item_at(rice_sack, rice_warehouse).
item_at(company_stamp, rice_warehouse).
item_at(shipping_manifest, rice_warehouse).
item_at(annexation_document, government_hall).
item_at(ito_portrait, government_hall).
item_at(official_stamp, government_hall).
item_at(mountain_map, outskirts).
item_at(warm_blanket, outskirts).
item_at(medicine_herbs, outskirts).
item_at(bible, foreign_mission).
item_at(typewriter, foreign_mission).
item_at(foreign_newspaper, foreign_mission).
item_at(old_rifle, hidden_cave).
item_at(explosives, hidden_cave).
item_at(righteous_army_banner, hidden_cave).
item_at(snowshoes, mountain_pass).
item_at(patrol_schedule, mountain_pass).
item_at(frozen_body, mountain_pass).
item_at(raft, manchurian_border).
item_at(frozen_river, manchurian_border).

% --- Taking Items ---

take(Item) :-
    ground(Item),
    player_location(Room),
    item_at(Item, Room),
    asserta(holding(Item)),
    retract(item_at(Item, Room)),
    format("You picked up the ~w.~n", [Item]), !.

take(Item) :-
    format("There is no ~w here.~n", [Item]).

% --- Dropping Items ---

drop(Item) :-
    ground(Item),
    holding(Item),
    player_location(Room),
    asserta(item_at(Item, Room)),
    retract(holding(Item)),
    format("You dropped the ~w.~n", [Item]), !.

drop(Item) :-
    format("You are not holding a ~w.~n", [Item]).

% --- Inventory ---

inventory :-
    holding(_),
    format("~n🎒 Inventory:~n", []),
    list_inventory, !.

inventory :-
    format("~nYour inventory is empty.~n", []).

list_inventory :-
    holding(Item),
    format("  • ~w~n", [Item]),
    fail.
list_inventory.

% --- Examine ---

examine(Item) :-
    ground(Item),
    item_desc(Item, Text),
    format("~n🔍 ~w~n", [Item]),
    print_string(Text), nl, !.

examine(Item) :-
    format("~nYou don't know anything special about the ~w.~n", [Item]).

print_string([]).
print_string([H|T]) :- put_code(H), print_string(T).

% Historical significance descriptions
item_desc(mothers_amulet,
    "A jade amulet blessed by the village mudang. Shamanism and folk religion were suppressed under Japanese rule, with forced Shinto worship replacing centuries of Korean spiritual practice. Your mother never let go of this faith.").

item_desc(chalk,
    "A stub of white chalk. Once used to teach Korean poetry, now you must use it to write Japanese grammar lessons. The colonial education system sought to erase Korean language and identity from the classroom.").

item_desc(japanese_textbook,
    "A primer of Japanese language and ideology. Textbooks like this were distributed to enforce the 'naisen ittai' policy: the fiction that Korea and Japan were one body, one family.").

item_desc(independence_leaflet,
    "A crumpled copy of the Korean Declaration of Independence, read aloud in Pagoda Park on March 1, 1919. Thousands of copies were distributed across the peninsula, sparking the largest peaceful protest in Korean history.").

item_desc(barley_bag,
    "A small bag of barley. Rice was the staple food of Korea, but colonial extraction policies sent over 40%% of Korean rice to Japan by the 1930s. Ordinary Koreans were forced to eat barley and millet while their harvest fed the empire.").

item_desc(forged_pass,
    "A forged identity document. Under colonial rule, movement was tightly controlled. Passes and permits determined who could travel, trade, or even visit neighboring villages.").

item_desc(rice_ledger,
    "A merchant's ledger documenting rice shipments. It records the brutal economics of colonialism: tons of Korean rice sent to Osaka while local farmers starved. Evidence like this could reach foreign journalists.").

item_desc(broken_sign,
    "A shattered wooden shop sign, trampled during the protests. The March 1st Movement began peacefully, but colonial authorities responded with massacres and brutal suppression across the peninsula.").

item_desc(korean_flag,
    "The Taegeukgi, the Korean national flag. Displaying this flag became an act of resistance punishable by imprisonment or death after 1910.").

item_desc(prison_key,
    "A heavy iron key from the police station. Colonial prisons filled with activists, students, and ordinary Koreans who dared to speak their own language or resist the occupation.").

item_desc(wanted_poster,
    "A poster offering rewards for information on independence activists. The colonial administration relied heavily on informants: Korean collaborators known as chinilpa -> to suppress dissent.").

item_desc(police_ledger,
    "A thick ledger listing arrests, interrogations, and forced confessions. The Japanese military police (kenpeitai) were notorious for torture and extrajudicial killings throughout the colonial period.").

item_desc(shiv,
    "A sharpened piece of metal, crude but deadly. Prisoners fashioned weapons like this from whatever they could find. Your brother might have needed it.").

item_desc(burning_talisman,
    "A half-burned Korean spirit talisman. The colonial government systematically destroyed Korean religious sites and forced Koreans to worship at Shinto shrines: a form of cultural genocide.").

item_desc(shinto_bell,
    "A brass bell for the new Shinto shrine being built on sacred Korean ground. Forced Shinto worship was one of the most hated policies of colonial rule, an attempt to erase Korean spiritual identity.").

item_desc(workers_tools,
    "Simple farming tools repurposed for forced construction labor. Koreans were conscripted to build infrastructure that served Japanese interests, not Korean needs.").

item_desc(rice_sack,
    "A burlap sack of rice stamped with the Oriental Development Company's mark. This Japanese corporation seized Korean land and sent the harvest to Japan, creating famine conditions in rural Korea.").

item_desc(company_stamp,
    "The official seal of the Oriental Development Company. Founded in 1908, this company was the primary instrument of land seizure and agricultural extraction in colonial Korea.").

item_desc(shipping_manifest,
    "A manifest listing rice shipments to Osaka. Between 1920 and 1930, Korean rice consumption dropped by 28%% while exports to Japan soared. This is the economy of colonialism in numbers.").

item_desc(annexation_document,
    "A copy of the Japan-Korea Annexation Treaty of August 22, 1910. Signed under duress, it erased Korean sovereignty and began 35 years of direct colonial rule.").

item_desc(ito_portrait,
    "A portrait of Ito Hirobumi, the first Resident-General of Korea. His assassination by Korean independence fighter An Jung-geun in 1909 was celebrated across Korea, and accelerated Japan's push for full annexation.").

item_desc(official_stamp,
    "A colonial administration stamp. Every permit, tax, and regulation required Japanese approval. Bureaucracy itself became a weapon of control.").

item_desc(mountain_map,
    "A hand-drawn map of mountain paths leading to Manchuria. Korean guerrillas operated from bases in Manchuria throughout the colonial period, conducting raids and maintaining resistance networks.").

item_desc(warm_blanket,
    "A thick wool blanket. Refugees fleeing to Manchuria faced freezing temperatures, bandits, and Japanese patrols. Many died on the mountain trails.").

item_desc(medicine_herbs,
    "Dried herbs used in traditional Korean medicine. The colonial administration promoted Western medicine while suppressing Korean medical traditions, part of the broader erasure of Korean culture.").

item_desc(bible,
    "A Korean-language Bible. Christian missionaries were among the few foreigners who documented colonial atrocities. Many Korean independence activists, including An Jung-geun, were Christians.").

item_desc(typewriter,
    "A Western typewriter. Foreign missionaries and journalists used tools like this to smuggle reports of colonial violence to the international press, bypassing Japanese censorship.").

item_desc(foreign_newspaper,
    "An English-language newspaper from Shanghai. The international press occasionally reported on Korean resistance, though Western powers largely ignored the colonial situation in favor of maintaining relations with Japan.").

item_desc(old_rifle,
    "A rusted rifle from the Righteous Army (Uibyeong). Korean guerrillas fought scattered resistance campaigns from 1907 through the 1920s, refusing to accept Japanese rule.").

item_desc(explosives,
    "A small cache of dynamite and blasting caps. Sabotage of colonial infrastructure was a constant threat for Japanese authorities: bridges, railroads, and telegraph lines were prime targets.").

item_desc(righteous_army_banner,
    "A tattered banner of the Righteous Army. These fighters were mostly peasants and former soldiers who took up arms against impossible odds, fighting for a Korea that no longer existed on any map.").

item_desc(snowshoes,
    "Woven snowshoes for mountain travel. Escaping to Manchuria required crossing snow-covered passes where one wrong step could mean death from exposure.").

item_desc(patrol_schedule,
    "A handwritten note with Japanese patrol timings. Accurate intelligence was the difference between life and death for refugees and resistance fighters alike.").

item_desc(frozen_body,
    "The body of a refugee who did not survive the crossing. The mountains between Korea and Manchuria are littered with the bones of those who tried to escape and failed.").

item_desc(raft,
    "A small wooden raft, barely seaworthy. The Yalu River is the border between Korea and China. Crossing it means leaving everything behind.").

item_desc(frozen_river,
    "The Yalu River, half-frozen in early March. Beyond it lies exile, uncertainty, and the distant hope of a Korean Provisional Government in Shanghai.").

% --- Room Item Listing ---

list_items_here(Room) :-
    item_at(Item, Room),
    format("There is a ~w here.~n", [Item]),
    fail.
list_items_here(_).

% --- Puzzle: Hidden Compartment ---

search :-
    player_location(home),
    journal_found(true),
    format("~nYou already found the hidden compartment.~n", []), !.

search :-
    player_location(home),
    holding(chalk),
    asserta(holding(brothers_journal)),
    asserta(journal_found(true)),
    format("~n🪵 You use the chalk to mark the loose floorboard your brother always talked about.~n", []),
    format("Beneath it, wrapped in oilcloth, is his journal. Every meeting, every name, every plan.~n", []),
    format("You now have: brothers_journal.~n", []), !.

search :-
    player_location(home),
    random(0, 5, R),
    R =:= 0,
    asserta(holding(brothers_journal)),
    asserta(journal_found(true)),
    format("~n🪵 By pure luck, you step on a loose floorboard. Beneath it is your brother's journal.~n", []),
    format("You now have: brothers_journal.~n", []), !.

search :-
    player_location(home),
    format("~n🪵 You search the floorboards but find nothing unusual. Maybe you need something to mark them with.~n", []), !.

search :-
    format("~nThere is nothing to search here.~n", []).

% --- Puzzle: Use Item ---

use(forged_pass) :-
    player_location(Loc),
    (Loc == police_station ; Loc == government_hall),
    player_heat(Heat),
    Heat > 50,
    format("~n🎫 You flash the forged pass. The guard squints, then calls for his superior.~n", []),
    format("The flaw is spotted! They know it's fake!~n", []),
    (enemy(police_officer, Loc, _, _) -> enemy_counterattack(police_officer, 10) ; true),
    change_heat(15), !.

use(forged_pass) :-
    player_location(Loc),
    (Loc == police_station ; Loc == government_hall),
    format("~n🎫 You flash the forged pass with confidence. The guard waves you through.~n", []),
    format("Safe passage, for now.~n", []), !.

use(forged_pass) :-
    format("~nYou can't use a forged pass here.~n", []).

use(typewriter) :-
    player_location(foreign_mission),
    holding(typewriter),
    format("~n🖨️  You sit at the typewriter and hammer out everything you have seen.~n", []),
    format("The arrests. The rice shipments. The screams from the police station.~n", []),
    document_movement, !.

use(typewriter) :-
    holding(typewriter),
    format("~n🖨️  You have a typewriter, but you need a safe place to write.~n", []), !.

use(forged_pass) :-
    player_location(Loc),
    (Loc == police_station ; Loc == government_hall),
    player_heat(Heat),
    Heat > 50,
    format("~n🎫 You flash the forged pass. The guard squints, then calls for his superior.~n", []),
    format("The flaw is spotted! They know it's fake!~n", []),
    (enemy(police_officer, Loc, _, _) -> enemy_counterattack(police_officer, 10) ; true),
    change_heat(15), !.

use(forged_pass) :-
    player_location(Loc),
    (Loc == police_station ; Loc == government_hall),
    format("~n🎫 You flash the forged pass with confidence. The guard waves you through.~n", []),
    format("Safe passage, for now.~n", []), !.

use(forged_pass) :-
    format("~nYou can't use a forged pass here.~n", []).

use(Item) :-
    ground(Item),
    holding(Item),
    format("~nYou fiddle with the ~w but can't figure out how to use it here.~n", [Item]), !.

use(Item) :-
    format("~nYou don't have a ~w to use.~n", [Item]).

% --- Inform Command ---

inform :-
    player_location(police_station),
    npc(collaborator_choi, police_station, _),
    informed_count(N),
    NewN is N + 1,
    retract(informed_count(_)),
    asserta(informed_count(NewN)),
    change_heat(-10),
    format("~n🎌 You whisper a name to Collaborator Choi. He writes it down.~n", []),
    format("Your heat drops, but something inside you breaks.~n", []),
    (NewN >= 3 ->
        format("~n⚠️  You have informed on three villagers. The collaborator smiles.~n", []),
        format("He pats your shoulder. 'You made the right choice,' he says.~n", [])
    ;
        true
    ),
    check_ending, !.

inform :-
    player_location(police_station),
    format("~nThere is no one here to inform on.~n", []), !.

inform :-
    format("~nYou have no one to inform on from here.~n", []).
