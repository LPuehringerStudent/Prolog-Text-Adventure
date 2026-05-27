% ============================================
% npcs.pl — NPC definitions and dialogue trees
% ============================================

:- dynamic(npc/3).

% --- NPC Initialization ---

init_npcs :-
    retractall(npc(_,_,_)),
    asserta(npc(mother, home, 'Your Mother')),
    asserta(npc(sister, home, 'Your Sister')),
    asserta(npc(student_minho, village_school, 'Student Minho')),
    asserta(npc(revolutionary_yi, village_square, 'Revolutionary Yi')),
    asserta(npc(starving_farmer, market, 'Starving Farmer')),
    asserta(npc(collaborator_choi, police_station, 'Collaborator Choi')),
    asserta(npc(missionary_mary, foreign_mission, 'Missionary Mary')),
    asserta(npc(resistance_leader_ji, hidden_cave, 'Resistance Leader Ji')),
    asserta(npc(brother_kim, prison, 'Brother Kim')).

% --- Talk Command ---

talk(NPC) :-
    ground(NPC),
    player_location(Room),
    npc(NPC, Room, Name),
    format("~n🗣️  You speak to ~w.~n", [Name]),
    dialogue(NPC), !.

talk(_) :-
    format("There is no one by that name here. Use lowercase, e.g. 'talk(mother).'~n", []).

% --- Dialogue Predicates ---

dialogue(mother) :-
    \+ has_quest(journal),
    format('Yun-seo... your brother\'s journal. Hide it. If they find it...~n', []),
    format('I heard the students in Seoul are marching. Is it true?~n', []),
    format('Don\'t be a hero. Heroes die. Be a son.~n', []),
    format('Type "accept(journal)." if you will hide the journal.~n', []),
    player_heat(Heat),
    Heat > 70,
    format('The police were asking about you. Leave. Now.~n', []), !.

dialogue(mother) :-
    check_quest_completion(journal),
    !.

dialogue(mother) :-
    has_quest(journal),
    format('Did you hide the journal? You must find it first. Search the floorboards at home.~n', []), !.

dialogue(mother) :- true.

dialogue(sister) :-
    \+ has_quest(prisoner),
    sister_status(arrested),
    format('They took me, oppa. The police. I\'m so scared.~n', []),
    format('Please... get me out. I don\'t want to die here.~n', []),
    format('Type "accept(prisoner)." if you will free her.~n', []), !.

dialogue(sister) :-
    game_act(Act),
    Act =:= 1,
    \+ sister_status(arrested),
    format('I\'m going to the protest, oppa. Don\'t try to stop me.~n', []),
    format('They can\'t arrest all of us. There are thousands marching.~n', []),
    brother_status(Bro),
    Bro \= prison,
    format('Oppa! Is that really him?~n', []), !.

dialogue(sister) :-
    game_act(Act),
    Act >= 2,
    \+ sister_status(arrested),
    format('The streets are burning, oppa. I saw them hit a student.~n', []),
    format('What are we going to do?~n', []), !.

dialogue(sister) :-
    format('She looks away, clutching her sleeve.~n', []).

dialogue(student_minho) :-
    format('Teacher... are we still allowed to speak Korean?~n', []),
    format('My father said the police took our neighbor last night.~n', []),
    format('I hid my Korean book under the floorboards. Will you tell?~n', []), !.

dialogue(revolutionary_yi) :-
    check_quest_completion(declaration),
    !.

dialogue(revolutionary_yi) :-
    \+ has_quest(declaration),
    format('The Declaration has been read in Pagoda Park. Now every village must answer.~n', []),
    format('We need people to spread the word. Do you have courage?~n', []),
    format('If you can write, we need someone to document what happens. The world must know.~n', []),
    format('Type "accept(declaration)." to join the cause.~n', []),
    holding(old_rifle),
    format('The Righteous Army never died. It only slept.~n', []), !.

dialogue(revolutionary_yi) :-
    has_quest(declaration),
    \+ holding(independence_leaflet),
    format('Find the Declaration and bring it back. The village must know.~n', []), !.

dialogue(revolutionary_yi) :-
    has_quest(declaration),
    holding(independence_leaflet),
    format('You have the Declaration. Good. Speak to the people.~n', []), !.

dialogue(revolutionary_yi) :- true.

dialogue(starving_farmer) :-
    \+ has_quest(rice_and_tears),
    format('Please... my children haven\'t eaten in two days.~n', []),
    format('The warehouse is full of rice, but they won\'t give us any.~n', []),
    format('Type "accept(rice_and_tears)." if you will help.~n', []), !.

dialogue(starving_farmer) :-
    check_quest_completion(rice_and_tears),
    !.

dialogue(starving_farmer) :-
    has_quest(rice_and_tears),
    format('Did you bring the rice? My children are waiting.~n', []), !.

dialogue(collaborator_choi) :-
    format('Yun-seo. You look tired. Why don\'t you sit down, tell me what you know?~n', []),
    format('Inform on three neighbors, and your brother walks free. Simple.~n', []),
    format('Japan brings modernity. You want to live in the Joseon dirt forever?~n', []), !.

dialogue(missionary_mary) :-
    check_quest_completion(eyes_of_the_world),
    !.

dialogue(missionary_mary) :-
    \+ has_quest(eyes_of_the_world),
    format('I\'ve seen what they do in that police station. I write to my bishop every week.~n', []),
    format('If you have evidence: real evidence, not rumors -> I can get it to Shanghai.~n', []),
    format('An Jung-geun was a Christian, did you know? He wrote about justice before he shot Ito.~n', []),
    format('Type "accept(eyes_of_the_world)." if you will gather evidence.~n', []),
    player_reputation(Rep),
    Rep > 60,
    format('You are brave. I will pray for you.~n', []), !.

dialogue(missionary_mary) :-
    has_quest(eyes_of_the_world),
    format('Bring me the rice ledger, the shipping manifest, and the police ledger.~n', []), !.

dialogue(missionary_mary) :- true.

dialogue(resistance_leader_ji) :-
    \+ has_quest(long_march),
    format('We fought them in 1907. We fight them now. We will fight them in 1945.~n', []),
    format('You don\'t look like a soldier. But soldiers need food, letters, and eyes.~n', []),
    format('If you want to fight, take the rifle. But know: once you fire it, you are dead already.~n', []),
    format('Type "accept(long_march)." if you wish to join the escape.~n', []),
    sister_status(arrested),
    format('We have people near the prison. It will cost us.~n', []), !.

dialogue(resistance_leader_ji) :-
    has_quest(long_march),
    format('The path to Manchuria is treacherous. Bring a map and a schedule.~n', []), !.

dialogue(resistance_leader_ji) :- true.

dialogue(brother_kim) :-
    format('Yun-seo? How did you... never mind. Get out of here.~n', []),
    format('The journal. Did you hide it? Good. Everything is in there.~n', []),
    format('Don\'t break me out. They\'ll burn the village. Document. Survive. Remember.~n', []), !.

% --- Room NPC Listing ---

list_npcs_here(Room) :-
    npc(_, Room, Name),
    format("~w is here.~n", [Name]),
    fail.
list_npcs_here(_).
