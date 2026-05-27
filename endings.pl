% ============================================
% endings.pl — All six game endings and epilogues
% ============================================

% --- Death Ending Hook ---

check_death_ending :-
    player_location(town_center),
    game_act(2),
    movement_documented(true),
    ending_martyr, !.

check_death_ending :-
    player_location(Loc),
    (Loc == prison ; Loc == mountain_pass ; Loc == police_station),
    \+ movement_documented(true),
    ending_ghost, !.

% --- Live Ending Checks ---

check_ending :-
    ending, !.
check_ending.

ending :-
    player_location(foreign_mission),
    movement_documented(true),
    quest(eyes_of_the_world, _, completed),
    ending_witness, !.

ending :-
    player_location(manchurian_border),
    quest(long_march, _, completed),
    ending_exile, !.

ending :-
    game_act(Act),
    Act >= 2,
    player_heat(Heat),
    Heat < 30,
    \+ quest(declaration, _, completed),
    ending_survivor, !.

ending :-
    informed_count(N),
    N >= 3,
    player_heat(Heat),
    Heat =< 0,
    ending_collaborator, !.

% --- Ending: The Witness 🕊️ ---

ending_witness :-
    format("~n═══════════════════════════════════════════~n", []),
    format("           🕊️  ENDING: THE WITNESS~n", []),
    format("═══════════════════════════════════════════~n~n", []),
    format("You survive, and your evidence reaches the international press.~n", []),
    format("The March 1st Movement becomes global news. Foreign newspapers~n", []),
    format("that once ignored Korea now carry front-page stories of the~n", []),
    format("atrocities you documented. Your brother's journal is published~n", []),
    format("in Shanghai in 1921, and his name is spoken in exile circles.~n~n", []),
    format("You spend the next twenty-six years in exile, writing. You never~n", []),
    format("see your mother again, but her amulet stays in your pocket.~n", []),
    format("Korea will be free in 1945, not because of you alone, but~n", []),
    format("because thousands like you refused to let the story die.~n~n", []),
    format("📜 Epilogue:~n", []),
    format("   \"In 1948, you return to a divided homeland. The village is~n", []),
    format("    smaller than you remembered. But the gingko tree in the~n", []),
    format("    square still stands.\"~n", []),
    play_again, !.

% --- Ending: The Exile 🌉 ---

ending_exile :-
    format("~n═══════════════════════════════════════════~n", []),
    format("           🌉  ENDING: THE EXILE~n", []),
    format("═══════════════════════════════════════════~n~n", []),
    format("You cross the Yalu River on a moonless night. Behind you,~n", []),
    format("gunshots echo against the granite peaks. Ahead: uncertainty,~n", []),
    format("poverty, and the long work of building a government in exile.~n~n", []),
    format("You join the Korean Provisional Government in Shanghai. Your~n", []),
    format("fight continues in classrooms, in newspaper offices, in the~n", []),
    format("shadows of foreign cities. Korea remembers the diaspora.~n~n", []),
    format("📜 Epilogue:~n", []),
    format("   \"In 1945, you return with the liberating armies. Your~n", []),
    format("    Manchurian frostbite never fully heals. Neither does your~n", []),
    format("    hope.\"~n", []),
    play_again, !.

% --- Ending: The Martyr ✊ ---

ending_martyr :-
    format("~n═══════════════════════════════════════════~n", []),
    format("           ✊  ENDING: THE MARTYR~n", []),
    format("═══════════════════════════════════════════~n~n", []),
    format("The mounted police charge. You fall, but not before pressing~n", []),
    format("a leaflet into a foreign reporter's hand. Your death is~n", []),
    format("recorded. Your name appears on a monument in 1960.~n~n", []),
    format("You become one of the seven thousand martyrs of the March 1st~n", []),
    format("Movement. The game ends, but the movement does not. Every~n", []),
    format("year on March 1st, someone lays a flower where you fell.~n~n", []),
    format("📜 Epilogue:~n", []),
    format("   \"They buried you in a mass grave. But they could not bury~n", []),
    format("    what you carried.\"~n", []),
    play_again, !.

% --- Ending: The Survivor 🏠 ---

ending_survivor :-
    format("~n═══════════════════════════════════════════~n", []),
    format("           🏠  ENDING: THE SURVIVOR~n", []),
    format("═══════════════════════════════════════════~n~n", []),
    format("You hide. You survive. You teach Japanese grammar to children~n", []),
    format("who will forget their own language. You hate yourself, but~n", []),
    format("your mother lives, and your sister marries.~n~n", []),
    format("Decades later, you tell your grandchildren stories in Korean~n", []),
    format("Quietly, in the dark. Survival is not resistance. But it is~n", []),
    format("not surrender, either.~n~n", []),
    format("📜 Epilogue:~n", []),
    format("   \"In 1960, you finally speak your truth. The young people~n", []),
    format("    call you a coward. They do not understand the cost of~n", []),
    format("    breath.\"~n", []),
    play_again, !.

% --- Ending: The Collaborator 🎌 ---

ending_collaborator :-
    format("~n═══════════════════════════════════════════~n", []),
    format("           🎌  ENDING: THE COLLABORATOR~n", []),
    format("═══════════════════════════════════════════~n~n", []),
    format("Your brother walks free, but he never speaks to you again.~n", []),
    format("You receive a minor post in the colonial administration.~n", []),
    format("The rice flows. The shrine rises. You are safe, and empty.~n~n", []),
    format("In 1945, the liberators come. In 1948, you are tried as a~n", []),
    format("traitor. The verdict is read in a courtroom where you once~n", []),
    format("sat in power.~n~n", []),
    format("📜 Epilogue:~n", []),
    format("   \"The verdict is read. You think of the old woman in the~n", []),
    format("    market, selling her ring. You do not feel guilty. You~n", []),
    format("    feel nothing at all.\"~n", []),
    play_again, !.

% --- Ending: The Ghost 💀 ---

ending_ghost :-
    format("~n═══════════════════════════════════════════~n", []),
    format("           💀  ENDING: THE GHOST~n", []),
    format("═══════════════════════════════════════════~n~n", []),
    format("You are forgotten. Your file is burned in 1945. Your family~n", []),
    format("never learns what happened. The world moves on without you.~n~n", []),
    format("There is no monument. There is no name. Only silence, and~n", []),
    format("the knowledge that you were not the only one.~n~n", []),
    format("📜 Epilogue:~n", []),
    format("   \"There is no epilogue for the forgotten. Only the next~n", []),
    format("    name.\"~n", []),
    play_again, !.

% --- Post-Ending Prompt ---

play_again :-
    format("~nType 'restart.' to play again or 'quit.' to exit.~n", []),
    repeat,
    write('> '),
    read(Command),
    (Command == restart ->
        restart_game
    ; Command == quit ->
        halt
    ; Command == halt ->
        halt
    ;
        format("Unknown choice.~n", [])
    ),
    (Command == restart ; Command == quit ; Command == halt), !.
