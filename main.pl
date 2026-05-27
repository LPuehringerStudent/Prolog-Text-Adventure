% ============================================
% main.pl — Entry point for The Land of the Morning Calm
% ============================================

:- include('world.pl').
:- include('items.pl').
:- include('player.pl').
:- include('enemies.pl').
:- include('npcs.pl').
:- include('quests.pl').
:- include('endings.pl').
:- include('commands.pl').
:- include('utils.pl').

:- initialization(start).

% init_game/0 — seed RNG and initialize all game state.
init_game :-
    randomize,
    init_player,
    init_enemies,
    init_npcs.

% welcome/0 — print the title screen and brief premise.
welcome :-
    format("~n🌸 The Land of the Morning Calm 🌸~n", []),
    format("A Prolog Text Adventure~n", []),
    format("Topic: Korea under Japanese Colonial Rule (1910-1945)~n~n", []),
    format("It is March 1, 1919. You are Kim Yun-seo, a village schoolteacher.~n", []),
    format("The March 1st Movement has begun in Seoul. Your village stirs.~n", []),
    format("What will you do?~n~n", []),
    format("Type 'help.' for commands.~n", []).

% game_loop/0 — repeat until the player types quit or halt.
game_loop :-
    repeat,
    write('> '),
    read(Command),
    process(Command),
    (Command == quit ; Command == halt ; Command == end_of_file), !.

% start/0 — main entry point called by initialization.
start :-
    init_game,
    welcome,
    game_loop.

% restart_game/0 — reset and restart.
restart_game :-
    init_game,
    welcome,
    game_loop.
