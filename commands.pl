% ============================================
% commands.pl — Command parser and action handlers
% ============================================

% process/1 — dispatch player commands.
% Each clause ends with ! to prevent backtracking into alternatives.
% Variable arguments are intercepted and routed to friendly hint stubs.

process(help) :- show_help, !.
process(quit) :- quit_game, !.
process(halt) :- quit_game, !.
process(end_of_file) :- quit_game, !.

process(status) :- status, !.
process(look) :- look, !.
process(inventory) :- inventory, !.

process(n) :- go(north), !.
process(s) :- go(south), !.
process(e) :- go(east), !.
process(w) :- go(west), !.
process(u) :- go(up), !.
process(d) :- go(down), !.

process(go(Direction)) :- var(Direction), go, !.
process(go(Direction)) :- go(Direction), !.

process(take(X)) :- var(X), take, !.
process(take(X)) :- take(X), !.

process(drop(X)) :- var(X), drop, !.
process(drop(X)) :- drop(X), !.

process(examine(X)) :- var(X), examine, !.
process(examine(X)) :- examine(X), !.

process(talk(X)) :- var(X), talk, !.
process(talk(X)) :- talk(X), !.

process(attack) :- attack, !.
process(flee) :- flee, !.

process(bribe(X)) :- var(X), bribe, !.
process(bribe(X)) :- bribe(X), !.

process(distract) :- distract, !.
process(search) :- search, !.

process(use(X)) :- var(X), use, !.
process(use(X)) :- use(X), !.

process(free(X)) :- var(X), free, !.
process(free(X)) :- free(X), !.

process(read_declaration) :- read_declaration, !.
process(inform) :- inform, !.
process(restart) :- restart_game, !.

process(accept(X)) :- var(X), accept, !.
process(accept(X)) :- accept_quest(X), !.

process(quests) :- quests, !.
process(tutorial) :- tutorial, !.

process(save(X)) :- var(X), save, !.
process(save(X)) :- save_game(X), !.

process(load(X)) :- var(X), load, !.
process(load(X)) :- load_game(X), !.

% Catch-all for unknown commands.
process(X) :-
    format("Unknown command: ~w. Type 'help.' or 'tutorial.' for guidance.~n", [X]).

% --- 0-arity friendly stubs ---
% These prevent existence_error crashes and give hints for partial commands.

take :- format("Take what? Try 'take(chalk).'~n", []).
drop :- format("Drop what? Try 'drop(chalk).'~n", []).
examine :- format("Examine what? Try 'examine(chalk).'~n", []).
talk :- format("Talk to whom? Try 'talk(mother).'~n", []).
go :- format("Go where? Try 'go(north).' or just 'n.'~n", []).
bribe :- format("Bribe with what? Try 'bribe(rice_sack).'~n", []).
use :- format("Use what? Try 'use(forged_pass).'~n", []).
free :- format("Free whom? Try 'free(brother).'~n", []).
accept :- format("Accept what? Try 'accept(declaration).'~n", []).
save :- format("Save to what file? Try \"save('mygame.sav').\"~n", []).
load :- format("Load from what file? Try \"load('mygame.sav').\"~n", []).

% show_help/0 — list all available commands.
show_help :-
    format("~n📜 Available Commands:~n", []),
    format("  help.              : Show this help~n", []),
    format("  tutorial.          : Show a quick-start guide~n", []),
    format("  status.            : Show your full status panel~n", []),
    format("  look.              : Look around~n", []),
    format("  n.  s.  e.  w.     : Move (north, south, east, west)~n", []),
    format("  u.  d.             : Move up or down~n", []),
    format("  go(Direction).     : Move in a direction~n", []),
    format("  inventory.         : Check your inventory~n", []),
    format("  take(Item).        : Pick up an item~n", []),
    format("  drop(Item).        : Drop an item~n", []),
    format("  examine(Item).     : Examine an item's history~n", []),
    format("  talk(Person).      : Talk to someone~n", []),
    format("  attack.            : Fight an enemy~n", []),
    format("  flee.              : Try to escape combat~n", []),
    format("  bribe(Item).       : Bribe an enemy with an item~n", []),
    format("  distract.          : Create a distraction~n", []),
    format("  search.            : Search the room for hidden items~n", []),
    format("  use(Item).         : Use an item in the current location~n", []),
    format("  free(Person).      : Attempt to free someone from prison~n", []),
    format("  read_declaration.  : Read the Declaration in the square~n", []),
    format("  inform.            : Inform on a neighbor (dark path)~n", []),
    format("  accept(Quest).     : Accept a quest from an NPC~n", []),
    format("  quests.            : List active quests~n", []),
    format("  save(File).        : Save your progress~n", []),
    format("  load(File).        : Load a saved game~n", []),
    format("  restart.           : Restart the game~n", []),
    format("  quit.              : Exit the game~n~n", []).

% tutorial/0 — concise beginner guide.
tutorial :-
    format("~n📖 Quick Tutorial:~n", []),
    format("  1. Move with n/s/e/w or go(direction).~n", []),
    format("  2. look. to see where you are and who is nearby.~n", []),
    format("  3. take(item). and examine(item). to interact with objects.~n", []),
    format("  4. talk(person). to speak with NPCs and accept quests.~n", []),
    format("  5. attack. or flee. when enemies appear.~n", []),
    format("  6. Use items with use(item). and search. for secrets.~n", []),
    format("  7. Your choices affect reputation, heat, and hope.~n", []),
    format("  8. Multiple endings exist: explore different paths!~n", []),
    format("  9. save('file'). and load('file'). to preserve progress.~n", []),
    format("  10. Type help. anytime for the full command list.~n~n", []).

% quit_game/0 — gracefully end the session.
quit_game :-
    format("~n👋 Goodbye. Remember the morning calm.~n~n", []).
