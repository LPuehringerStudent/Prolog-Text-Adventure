# Prolog Text Adventure — Complete Developer Guide

> Based on the HTL Leonding / Posch project: *Programming Text Adventures in Prolog*  
> Target runtime: **GNU Prolog** (`gprolog`)

---

## Table of Contents

1. [Project Overview](#1-project-overview)
2. [Project Structure](#2-project-structure)
3. [Core Prolog Mechanics for Games](#3-core-prolog-mechanics-for-games)
4. [The World Model](#4-the-world-model)
5. [Player State & Dynamic Predicates](#5-player-state--dynamic-predicates)
6. [Game Loop & Command Parsing](#6-game-loop--command-parsing)
7. [Combat & Enemies](#7-combat--enemies)
8. [Inventory System](#8-inventory-system)
9. [Randomness & Dice Rolls](#9-randomness--dice-rolls)
10. [Formatted Output](#10-formatted-output)
11. [Debugging Techniques](#11-debugging-techniques)
12. [Complete Minimal Example](#12-complete-minimal-example)
13. [Common Pitfalls](#13-common-pitfalls)
14. [Quick Reference Card](#14-quick-reference-card)

---

## 1. Project Overview

A text adventure in Prolog is built on three pillars:

| Pillar | Prolog Concept | Game Equivalent |
|--------|---------------|-----------------|
| **Knowledge** | Facts & Rules | World map, item stats, enemy data |
| **State** | Dynamic predicates | Player location, HP, inventory |
| **Logic** | Unification & Backtracking | Command parsing, pathfinding, combat |

Unlike imperative languages, you **describe** the game world. The Prolog engine resolves player commands by searching the knowledge base.

---

## 2. Project Structure

### 2.1 Multi-File Setup

Prolog provides `include/1` to split code across files (similar to C's `#include`).

```prolog
:- include('Library.pl').
```

**Important:** Prolog has **no include guards**. You must prevent double-includes manually.

### 2.2 Recommended File Layout

```
project/
├── main.pl              % Entry point, game loop
├── world.pl             % Rooms, connections, descriptions
├── items.pl             % Objects, weapons, consumables
├── player.pl            % Player state, stats, inventory
├── enemies.pl           % Enemy definitions, AI, combat
├── commands.pl          % Parser, action handlers
└── utils.pl             % Helpers, formatting, random
```

**`main.pl`** (entry point):
```prolog
:- include('world.pl').
:- include('items.pl').
:- include('player.pl').
:- include('enemies.pl').
:- include('commands.pl').
:- include('utils.pl').

:- initialization(start).
```

---

## 3. Core Prolog Mechanics for Games

### 3.1 The Cut (`!`)

The cut **freezes** all decisions made so far in the current predicate. If backtracking hits the cut, it skips to the next alternative **outside** the predicate.

**Classic Example — `max/3`:**

Without cut (BUG):
```prolog
max(X, Y, X) :- X >= Y.
max(X, Y, Y).              % Always matches, even when X > Y
```
```prolog
?- max(5, 3, Z).
Z = 5 ;                    % Correct
Z = 3.                     % WRONG — backtracked into second clause
```

With cut (correct):
```prolog
max(X, Y, X) :- X >= Y, !.
max(X, Y, Y).
```

**Game Use-Case:** Ensure a command handler executes exactly once.
```prolog
handle(go, Direction) :- 
    can_move(Direction), !, 
    move_player(Direction).
handle(go, _) :- 
    write('You cannot go that way.'), nl.
```

### 3.2 Fail (`fail/0`)

`fail/0` forces backtracking. Useful for loops and negation.

```prolog
list_inventory :- 
    holding(Item), 
    format("- ~w~n", [Item]), 
    fail.                   % Force backtrack to next item
list_inventory.             % Empty catch-all succeeds when no more items
```

### 3.3 Negation as Failure (`\+`)

```prolog
is_dark(Room) :- 
    \+ has_light(Room).
```
`\+ Goal` succeeds if `Goal` cannot be proven.

---

## 4. The World Model

### 4.1 Rooms as Facts

```prolog
room(kitchen, 'Kitchen', 'A dimly lit kitchen. Smells of garlic.').
room(hall, 'Grand Hall', 'Marble pillars stretch to the ceiling.').
room(garden, 'Garden', 'Overgrown roses and a rusty gate.').
```

### 4.2 Connections (Directed Graph)

```prolog
connection(kitchen, south, hall).
connection(hall, north, kitchen).
connection(hall, east, garden).
connection(garden, west, hall).
```

### 4.3 Navigation Predicate

```prolog
go(Direction) :- 
    player_location(Current),
    connection(Current, Direction, Next),
    set_location(Next),
    look, !.
go(_) :- 
    write('You cannot go that way.'), nl.
```

### 4.4 Looking Around

```prolog
look :- 
    player_location(Room),
    room(Room, Name, Desc),
    format("~n=== ~w ===~n~w~n", [Name, Desc]),
    list_items_here(Room),
    list_exits(Room),
    list_enemies_here(Room).
```

---

## 5. Player State & Dynamic Predicates

Static facts cannot change at runtime. For mutable state, use **dynamic predicates**.

### 5.1 Declaration

```prolog
:- dynamic(player_location/1).
:- dynamic(player_health/1).
:- dynamic(player_strength/1).
:- dynamic(holding/1).
```

Place these **before** any clauses of the predicate and **before** using `assert`/`retract`.

### 5.2 The State Update Pattern

```prolog
set_location(NewLoc) :- 
    retract(player_location(_)),      % Remove old fact
    asserta(player_location(NewLoc)).  % Insert new fact
```

### 5.3 Player Initialization

```prolog
init_player :- 
    asserta(player_location(kitchen)),
    asserta(player_health(100)),
    asserta(player_strength(10)),
    asserta(holding(flashlight)).
```

### 5.4 Health Management

```prolog
damage_player(Amount) :- 
    player_health(HP),
    NewHP is HP - Amount,
    retract(player_health(_)),
    asserta(player_health(NewHP)),
    (NewHP =< 0 -> die ; true).

heal_player(Amount) :- 
    player_health(HP),
    NewHP is HP + Amount,
    retract(player_health(_)),
    asserta(player_health(NewHP)).

die :- 
    format("~n💀 You have died. Game Over.~n"),
    halt.
```

---

## 6. Game Loop & Command Parsing

### 6.1 Simple Command Loop

```prolog
start :- 
    init_world,
    init_player,
    welcome,
    game_loop.

game_loop :- 
    repeat,
    write('> '),
    read(Command),
    process(Command),
    (Command == quit ; Command == halt), !.

welcome :- 
    format("~n🎮 Welcome to the Prolog Adventure!~n"),
    format("Type 'help.' for commands.~n~n").
```

### 6.2 Command Dispatch

```prolog
process(help) :- show_help, !.
process(look) :- look, !.
process(n) :- go(north), !.
process(s) :- go(south), !.
process(e) :- go(east), !.
process(w) :- go(west), !.
process(take(X)) :- take(X), !.
process(drop(X)) :- drop(X), !.
process(inventory) :- show_inventory, !.
process(attack) :- combat_round, !.
process(quit) :- format("Bye!~n"), !.
process(X) :- format("Unknown command: ~w~n", [X]).

show_help :- 
    format("Commands:~n"),
    format("  n. s. e. w.      — Move~n"),
    format("  look.            — Look around~n"),
    format("  take(Item).      — Pick up item~n"),
    format("  drop(Item).      — Drop item~n"),
    format("  inventory.       — Show inventory~n"),
    format("  attack.          — Attack enemy in room~n"),
    format("  quit.            — Exit~n").
```

### 6.3 Using `read/1` vs. Custom Parser

`read/1` parses Prolog terms. For natural language, build a tokenizer:

```prolog
% Simple tokenizer for "take the sword"
parse(Input, Command) :- 
    split_string(Input, " ", " ", Words),
    words_to_command(Words, Command).

words_to_command(["take", "the", X], take(Item)) :- atom_string(Item, X).
words_to_command(["go", X], go(Dir)) :- atom_string(Dir, X).
```

---

## 7. Combat & Enemies

### 7.1 Enemy Definition

```prolog
:- dynamic(enemy/4).  % enemy(Id, Location, Health, Strength)

enemy(alien, garden, 40, 8).
enemy(troll, hall, 60, 12).
```

### 7.2 Placing Enemies Dynamically

```prolog
place_enemy_at(Location) :- 
    asserta(enemy(alien, Location, 40, 8)).
```

### 7.3 Combat Round

```prolog
combat_round :- 
    player_location(Room),
    enemy(Id, Room, EHP, EST),
    player_health(PHP),
    player_strength(PST),

    % Player hits enemy
    NewEHP is EHP - PST,
    format("You hit the ~w for ~w damage!~n", [Id, PST]),

    (NewEHP =< 0 -> 
        format("The ~w dies!~n", [Id]),
        retract(enemy(Id, Room, _, _))
    ; 
        retract(enemy(Id, Room, _, _)),
        asserta(enemy(Id, Room, NewEHP, EST)),

        % Enemy hits back
        NewPHP is PHP - EST,
        format("The ~w hits you for ~w damage!~n", [Id, EST]),
        retract(player_health(_)),
        asserta(player_health(NewPHP)),
        (NewPHP =< 0 -> die ; true)
    ), !.

combat_round :- 
    write('There is nothing to fight here.'), nl.
```

### 7.4 Listing Enemies in Room

```prolog
list_enemies_here(Room) :- 
    enemy(Id, Room, HP, ST),
    format("👽 🛑 A ~w with health ~w and strength ~w is here!~n", [Id, HP, ST]),
    fail.
list_enemies_here(_).
```

---

## 8. Inventory System

### 8.1 Picking Up Items

```prolog
:- dynamic(item_at/2).   % item_at(Item, Location)
:- dynamic(holding/1).   % holding(Item)

item_at(sword, hall).
item_at(apple, kitchen).
item_at(coin, garden).

take(Item) :- 
    player_location(Room),
    item_at(Item, Room),
    asserta(holding(Item)),
    retract(item_at(Item, Room)),
    format("You picked up the ~w.~n", [Item]), !.
take(Item) :- 
    format("There is no ~w here.~n", [Item]).
```

### 8.2 Dropping Items

```prolog
drop(Item) :- 
    holding(Item),
    player_location(Room),
    asserta(item_at(Item, Room)),
    retract(holding(Item)),
    format("You dropped the ~w.~n", [Item]), !.
drop(Item) :- 
    format("You are not holding a ~w.~n", [Item]).
```

### 8.3 Show Inventory

```prolog
show_inventory :- 
    holding(_), 
    format("~n🎒 Inventory:~n"),
    list_inventory, !.
show_inventory :- 
    format("~nYour inventory is empty.~n").

list_inventory :- 
    holding(Item),
    format("  • ~w~n", [Item]),
    fail.
list_inventory.
```

---

## 9. Randomness & Dice Rolls

### 9.1 Initialization

Always call `randomize/0` (or `setrand/1`) once at startup:

```prolog
init_random :- 
    randomize.  % Seeds RNG with current time
```

### 9.2 Generating Numbers

```prolog
roll_d6(Result) :- 
    random(1, 7, Result).   % Lower bound inclusive, upper bound EXCLUSIVE

roll_damage(Base, Variance, Result) :- 
    random(0, Variance, V),
    Result is Base + V.

% Critical hit chance
critical_hit :- 
    random(1, 101, Roll),
    Roll =< 10.             % 10% chance
```

### 9.3 Random Enemy Spawn

```prolog
maybe_spawn_enemy :- 
    random(1, 101, R),
    R =< 30,                % 30% chance
    player_location(Room),
    asserta(enemy(rat, Room, 10, 2)),
    format("A wild rat appears!~n"), !.
maybe_spawn_enemy.
```

---

## 10. Formatted Output

### 10.1 `format/2` Syntax

| Specifier | Meaning |
|-----------|---------|
| `~w` | Write term (no quotes) |
| `~q` | Write term with quotes |
| `~d` | Integer |
| `~f` | Float |
| `~n` | Newline |
| `~a` | Atom (no quotes) |
| `~s` | String (list of chars) |
| `~~` | Literal `~` |

### 10.2 Examples

```prolog
status :- 
    player_health(HP),
    player_location(Loc),
    room(Loc, Name, _),
    format("~n┌─────────────────────────┐~n"),
    format("│ HP: ~d  Location: ~w~n", [HP, Name]),
    format("└─────────────────────────┘~n").
```

### 10.3 Emojis

Prolog atoms support Unicode. You can embed emojis directly:
```prolog
format("🔥 The dragon breathes fire!~n").
format("🗡️  You equip the sword.~n").
format("🧙 A wizard blocks your path.~n").
```

---

## 11. Debugging Techniques

### 11.1 Tracing Execution

```prolog
?- trace.       % Enable step-by-step debugging
?- notrace.     % Disable tracing
?- nodebug.     % Alias for notrace
```

During trace mode:
- Press **Enter** → next step
- Press **a** → abort current query
- Press **h** → help

### 11.2 Spy Points

```prolog
?- spy(take/1).     % Break when take/1 is called
?- nospy(take/1).   % Remove spy point
```

### 11.3 Listing Dynamic State

```prolog
?- listing(player_location).   % Show current player_location facts
?- listing(holding).           % Show inventory
?- listing(enemy).             % Show all enemies
```

### 11.4 Debug Print

```prolog
debug_log(Msg) :- 
    write('DEBUG: '), write(Msg), nl.
```

---

## 12. Complete Minimal Example

Save as `adventure.pl` and run with `gprolog`:

```prolog
% ============================================
% adventure.pl — Minimal Prolog Text Adventure
% ============================================

% --- Dynamic Declarations ---
:- dynamic(player_location/1).
:- dynamic(player_health/1).
:- dynamic(player_strength/1).
:- dynamic(holding/1).
:- dynamic(item_at/2).
:- dynamic(enemy/4).

% --- World ---
room(kitchen, 'Kitchen', 'A rusty kitchen with broken plates.').
room(hall, 'Hall', 'A grand hall with dusty portraits.').
room(garden, 'Garden', 'Weeds choke the flower beds.').

connection(kitchen, south, hall).
connection(hall, north, kitchen).
connection(hall, east, garden).
connection(garden, west, hall).

% --- Items ---
item_at(knife, kitchen).
item_at(coin, hall).

% --- Enemies ---
enemy(rat, garden, 15, 3).

% --- Player Setup ---
init :- 
    randomize,
    asserta(player_location(kitchen)),
    asserta(player_health(100)),
    asserta(player_strength(8)),
    welcome,
    look.

welcome :- 
    format("~n🎮 PROLOG ADVENTURE~n"),
    format("Type 'help.' for commands.~n~n").

% --- Core Commands ---
start :- init.

n :- go(north).
s :- go(south).
e :- go(east).
w :- go(west).

go(Dir) :- 
    player_location(Here),
    connection(Here, Dir, There),
    retract(player_location(_)),
    asserta(player_location(There)),
    look, !.
go(_) :- 
    format("You can't go that way.~n").

look :- 
    player_location(Room),
    room(Room, Name, Desc),
    format("~n=== ~w ===~n~w~n", [Name, Desc]),
    list_items(Room),
    list_exits(Room),
    list_enemies(Room).

list_items(Room) :- 
    item_at(Item, Room),
    format("There is a ~w here.~n", [Item]),
    fail.
list_items(_).

list_exits(Room) :- 
    connection(Room, Dir, _),
    format("There is a path to the ~w.~n", [Dir]),
    fail.
list_exits(_).

list_enemies(Room) :- 
    enemy(Type, Room, HP, ST),
    format("🐀 A ~w (HP:~w, ST:~w) is here!~n", [Type, HP, ST]),
    fail.
list_enemies(_).

% --- Inventory ---
take(Item) :- 
    player_location(Room),
    item_at(Item, Room),
    asserta(holding(Item)),
    retract(item_at(Item, Room)),
    format("You take the ~w.~n", [Item]), !.
take(Item) :- 
    format("No ~w here.~n", [Item]).

drop(Item) :- 
    holding(Item),
    player_location(Room),
    asserta(item_at(Item, Room)),
    retract(holding(Item)),
    format("You drop the ~w.~n", [Item]), !.
drop(Item) :- 
    format("You don't have a ~w.~n", [Item]).

inventory :- 
    holding(_),
    format("~n🎒 You carry:~n"),
    holding(Item),
    format("  • ~w~n", [Item]),
    fail.
inventory :- 
    \+ holding(_),
    format("~nYour inventory is empty.~n").

% --- Combat ---
attack :- 
    player_location(Room),
    enemy(Type, Room, EHP, EST),
    player_strength(PST),
    player_health(PHP),

    NewEHP is EHP - PST,
    format("You hit the ~w for ~w dmg.~n", [Type, PST]),

    (NewEHP =< 0 ->
        format("The ~w dies!~n", [Type]),
        retract(enemy(Type, Room, _, _))
    ;
        retract(enemy(Type, Room, _, _)),
        asserta(enemy(Type, Room, NewEHP, EST)),
        NewPHP is PHP - EST,
        format("The ~w hits back for ~w dmg!~n", [Type, EST]),
        retract(player_health(_)),
        asserta(player_health(NewPHP)),
        (NewPHP =< 0 -> die ; true)
    ), !.
attack :- 
    format("Nothing to attack here.~n").

die :- 
    format("~n💀 YOU DIED~n"),
    halt.

% --- Help ---
help :- 
    format("~nCommands:~n"),
    format("  n. s. e. w.    — Move~n"),
    format("  look.          — Look around~n"),
    format("  take(Item).     — Pick up~n"),
    format("  drop(Item).     — Drop~n"),
    format("  inventory.     — Check items~n"),
    format("  attack.        — Fight~n"),
    format("  help.          — This help~n"),
    format("  quit.          — Exit~n~n").

quit :- halt.
```

### How to Run

```bash
$ gprolog
GNU Prolog 1.5.0
| ?- ['adventure.pl'].
compiling .../adventure.pl for byte code...
.../adventure.pl compiled

(1 ms) yes
| ?- start.

🎮 PROLOG ADVENTURE
Type 'help.' for commands.

=== Kitchen ===
A rusty kitchen with broken plates.
There is a knife here.
There is a path to the south.

yes
| ?- s.

=== Hall ===
A grand hall with dusty portraits.
There is a coin here.
There is a path to the north.
There is a path to the east.

yes
| ?- take(coin).
You take the coin.

yes
| ?- e.

=== Garden ===
Weeds choke the flower beds.
There is a path to the west.
🐀 A rat (HP:15, ST:3) is here!

yes
| ?- attack.
You hit the rat for 8 dmg.
The rat hits back for 3 dmg!

yes
| ?- attack.
You hit the rat for 8 dmg.
The rat dies!

yes
```

---

## 13. Common Pitfalls

| Pitfall | Why It Happens | Fix |
|---------|---------------|-----|
| `No permission to modify static procedure` | Forgot `:- dynamic/1` | Add `:- dynamic(pred/arity).` before first use |
| Multiple player locations | `asserta` without `retract` | Always retract old state before asserting new |
| Backtracking into wrong clauses | Missing cut (`!`) | Add cut after deterministic choice |
| `random/3` always same sequence | Forgot `randomize/0` | Call once at program start |
| Infinite loop in `game_loop` | `repeat` without proper exit condition | Ensure a clause matches exit condition with `!` |
| Include file loaded twice | No include guards | Track includes manually or use `ensure_loaded` (SWI) |
| `write/1` outputs atoms with quotes | Use `format("~w", [X])` instead | `~w` strips quotes, `~q` keeps them |

---

## 14. Quick Reference Card

### Dynamic Predicates
```prolog
:- dynamic(foo/2).
asserta(foo(a,b)).      % Add at beginning
assertz(foo(c,d)).      % Add at end
retract(foo(a,b)).      % Remove specific
retractall(foo(_,_)).   % Remove all matching
listing(foo).           % View all facts
```

### Control Flow
```prolog
!, fail, true, repeat, \+ Goal
```

### Arithmetic
```prolog
X is 5 + 3.             % Assignment
X =:= Y.                % Equal
X =\= Y.               % Not equal
X < Y. X > Y. X =< Y. X >= Y.
```

### I/O
```prolog
write(X), nl, read(X), get_char(X), format("~w~n", [X])
```

### Random
```prolog
randomize.               % Seed RNG
random(1, 7, X).         % 1 ≤ X < 7
```

### Debug
```prolog
trace, notrace, spy(pred/arity), nospy(pred/arity)
```

---

## Appendix: Extending the Engine

### Quest System
```prolog
:- dynamic(quest/3).  % quest(Id, Description, Completed)

complete_quest(Id) :- 
    quest(Id, Desc, false),
    retract(quest(Id, Desc, false)),
    asserta(quest(Id, Desc, true)),
    format("Quest completed: ~w~n", [Desc]).
```

### NPC Dialogue Trees
```prolog
dialogue(merchant, 
    ['Hello, traveler!', 
     'I sell potions and swords.',
     'What do you need?']).

talk(NPC) :- 
    dialogue(NPC, Lines),
    print_lines(Lines).

print_lines([]).
print_lines([H|T]) :- format("~w~n", [H]), print_lines(T).
```

### Save/Load (Basic)
```prolog
save_game(File) :- 
    tell(File),
    listing(player_location),
    listing(player_health),
    listing(holding),
    told.

load_game(File) :- 
    [File].  % Consult the saved facts
```

---

*End of guide. Happy adventuring in Prolog! 🧙*
