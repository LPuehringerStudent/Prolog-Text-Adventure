# Project Epics — The Land of the Morning Calm

> A development roadmap for implementing the Prolog Text Adventure.  
> Each epic is **self-contained**, has **clear acceptance criteria**, and can be **stopped and resumed** independently.  
> When you finish an epic, check it off and commit. When you resume, read the current epic and its status.

---

## Legend

| Status | Meaning |
|--------|---------|
| 🔴 **Not Started** | No work done yet. Ready to begin. |
| 🟡 **In Progress** | Some work done. Check the epic's notes for what's left. |
| 🟢 **Complete** | All acceptance criteria met. Files are stable. |

---

## Epic 0: Project Bootstrap
**Status:** 🟢 Complete  
**Goal:** Repository is ready for Prolog development.

### Scope
- Create the recommended file layout from `docs/info.md`
- Add a `README.md` with build/run instructions
- Ensure `gprolog` can compile and run a "hello world" entry point

### Files to Create
```
├── main.pl
├── world.pl
├── items.pl
├── player.pl
├── enemies.pl
├── npcs.pl
├── quests.pl
├── endings.pl
├── commands.pl
└── utils.pl
```

### Acceptance Criteria
- [ ] All `.pl` files exist (can be empty stubs with comments)
- [ ] `main.pl` loads all includes without error
- [ ] `gprolog` can consult `main.pl` and run `start.`
- [ ] `README.md` explains how to build and run

### Dependencies
None. This is the starting point.

---

## Epic 1: Core Engine & Game Loop
**Status:** 🟢 Complete

---

## Epic 2: World Model — Rooms & Navigation
**Status:** 🟢 Complete

---

## Epic 3: Player State & Stats
**Status:** 🟢 Complete

---

## Epic 4: Inventory System
**Status:** 🟢 Complete

---

## Epic 5: NPCs & Dialogue System
**Status:** 🟢 Complete

---

## Epic 6: Quest System
**Status:** 🟢 Complete  
**Goal:** The game runs, accepts input, and loops until quit.

### Scope
- Dynamic predicate declarations
- Game loop with `repeat`
- Command parsing (`read/1` or simple tokenizer)
- `process/1` dispatcher
- `help.` and `quit.` commands
- `welcome/0` and `start/0` initialization

### Files to Touch
- `main.pl` — entry point, includes, `start/0`, `game_loop/0`
- `commands.pl` — `process/1`, `help/0`, `quit/0`
- `utils.pl` — formatting helpers, debug utilities

### Acceptance Criteria
- [ ] `start.` prints welcome message and enters game loop
- [ ] Player can type `help.` and see a command list
- [ ] Player can type `quit.` and exit cleanly
- [ ] Unknown commands produce a friendly error
- [ ] Loop does not crash on invalid input

### Dependencies
Epic 0

---

## Epic 2: World Model — Rooms & Navigation
**Status:** 🔴 Not Started  
**Goal:** Player can move around the world and look at rooms.

### Scope
- All `room/3` facts from `story.md`
- All `connection/3` facts (directed graph)
- `go/1` command with failure handling
- `look/0` command showing room name, description, exits
- `n.`, `s.`, `e.`, `w.` shortcuts
- Blocked exits for Act II/III events

### Files to Touch
- `world.pl` — all rooms and connections
- `commands.pl` — `go/1`, `look/0`, `n/0`, `s/0`, `e/0`, `w/0`
- `utils.pl` — `list_exits/1`

### Acceptance Criteria
- [ ] Player can navigate the full map without crashes
- [ ] `look.` shows the correct room name and description
- [ ] `go(north).` works; `go(up).` works where defined
- [ ] Invalid direction prints "You cannot go that way."
- [ ] Blocked exits can be dynamically added/removed
- [ ] All 15+ rooms are implemented with emojis

### Dependencies
Epic 1

---

## Epic 3: Player State & Stats
**Status:** 🔴 Not Started  
**Goal:** Player has meaningful mutable state beyond location.

### Scope
- `player_location/1`, `player_health/1`, `player_strength/1`
- New stats: `player_reputation/1`, `player_heat/1`, `player_hope/1`
- `sister_status/1`, `mother_alive/1`, `brother_status/1`
- `game_act/1` to track narrative progress
- `status/0` command to view all stats
- `heal/1`, `damage/1`, `set_reputation/1`, etc.

### Files to Touch
- `player.pl` — all dynamic predicates, init, getters/setters
- `commands.pl` — `status/0`, `inventory/0`
- `main.pl` — `init_player/0` called from `start/0`

### Acceptance Criteria
- [ ] `status.` shows HP, location, reputation, heat, hope, act
- [ ] `damage_player/1` reduces HP; at 0 triggers `die/0`
- [ ] `player_reputation` can be increased/decreased
- [ ] `player_heat` above 70 triggers warning text
- [ ] `game_act` initializes to 1 and can be advanced
- [ ] All state updates use the retract/assert pattern correctly

### Dependencies
Epic 1

---

## Epic 4: Inventory System
**Status:** 🔴 Not Started  
**Goal:** Player can find, pick up, drop, and examine items.

### Scope
- `item_at/2` facts for all items
- `holding/1` for player inventory
- `take/1`, `drop/1`, `examine/1` commands
- `inventory/0` to list carried items
- Special items: `hidden_compartment` at HOME, `hidden_korean_book` at SCHOOL

### Files to Touch
- `items.pl` — item definitions, descriptions, `examine/1` responses
- `player.pl` — `holding/1` dynamic, inventory display
- `commands.pl` — `take/1`, `drop/1`, `inventory/0`, `examine/1`

### Acceptance Criteria
- [ ] Player can `take(chalk).` when in the right room
- [ ] Player cannot take items not present
- [ ] `inventory.` lists all held items with emojis
- [ ] `drop(chalk).` places item in current room
- [ ] `examine(chalk).` shows historical significance
- [ ] Hidden items require conditions to discover

### Dependencies
Epic 2, Epic 3

---

## Epic 5: NPCs & Dialogue System
**Status:** 🔴 Not Started  
**Goal:** Player can talk to characters and get branching responses.

### Scope
- `npc/3` or `npc/2` definitions (name, location, description)
- `talk/1` command
- Dialogue trees for 8 major NPCs
- Conditions based on stats (reputation, heat, quest status)
- NPCs can move between acts

### Files to Touch
- `npcs.pl` — all NPC definitions and dialogue predicates
- `commands.pl` — `talk/1`
- `world.pl` — `list_npcs_here/1` for `look/0`

### Acceptance Criteria
- [ ] `talk(mother).` works when mother is present
- [ ] Dialogue changes based on `player_heat` and `game_act`
- [ ] `talk(revolutionary_yi).` can give quest Q1
- [ ] `talk(collaborator_choi).` offers the dark path
- [ ] NPCs not present produce "There is no one by that name here."
- [ ] Dialogue trees support at least 3 levels of depth

### Dependencies
Epic 2, Epic 3

---

## Epic 6: Quest System
**Status:** 🔴 Not Started  
**Goal:** Quests can be given, tracked, completed, and failed.

### Scope
- `quest/3` dynamic: `quest(Id, Description, Status)`
- `give_quest/1`, `complete_quest/1`, `fail_quest/1`
- `quests/0` command to list active quests
- Quest Q1–Q6 and SQ1–SQ3 from `story.md`
- Quest rewards update player stats

### Files to Touch
- `quests.pl` — quest definitions, conditions, rewards
- `commands.pl` — `quests/0`
- `npcs.pl` — quest-giving dialogue

### Acceptance Criteria
- [ ] Accepting Q1 sets `quest(declaration, _, active)`
- [ ] Delivering 3 leaflets completes Q1 and grants +20 reputation
- [ ] `quests.` shows active quests only
- [ ] Completed quests are hidden or marked
- [ ] Failing a quest updates status and prints consequence
- [ ] Quests can require items, stats, or location conditions

### Dependencies
Epic 3, Epic 4, Epic 5

---

## Epic 7: Enemies, Combat & Random Encounters
**Status:** 🔴 Not Started  
**Goal:** Combat works; enemies can be fought, avoided, or bribed.

### Scope
- `enemy/4` dynamic definitions
- `attack/0` command for combat rounds
- `flee/0`, `bribe/1`, `distract/0` non-lethal options
- `list_enemies_here/1`
- Random encounter system based on `player_heat`
- `die/0` and `game_over/0`

### Files to Touch
- `enemies.pl` — enemy stats, combat logic, AI
- `commands.pl` — `attack/0`, `flee/0`, `bribe/1`
- `player.pl` — `damage_player/1`, `die/0`
- `utils.pl` — randomness, encounter checks

### Acceptance Criteria
- [ ] `attack.` hits the enemy in the room
- [ ] Combat is turn-based (player hits, then enemy hits back)
- [ ] Enemy death removes them and prints victory message
- [ ] Player death triggers `die/0` and halts
- [ ] `flee.` has success chance based on enemy type
- [ ] `bribe(rice_sack).` works if holding item and enemy accepts
- [ ] High `player_heat` can spawn random `kenpeitai` encounters

### Dependencies
Epic 2, Epic 3, Epic 4

---

## Epic 8: Puzzles, Act Transitions & Events
**Status:** 🔴 Not Started  
**Goal:** The story progresses through 3 acts with meaningful puzzles.

### Scope
- `advance_act/0` predicate
- Act transition events (blocked exits, new enemies, NPC moves)
- Puzzle 1: Hidden compartment (HOME)
- Puzzle 2: Forged pass (MARKET)
- Puzzle 3: Prison break (POLICE_STATION → PRISON)
- Puzzle 4: Mountain crossing (MOUNTAIN_PASS)
- Puzzle 5: Declaration reading (VILLAGE_SQUARE)
- Time/turn system (optional: moves advance time)

### Files to Touch
- `quests.pl` — puzzle completion rewards
- `world.pl` — `blocked_exit/2` dynamics
- `npcs.pl` — NPC relocation between acts
- `utils.pl` — `advance_act/0`, event triggers
- `commands.pl` — puzzle-specific commands

### Acceptance Criteria
- [ ] `game_act` advances from 1 → 2 → 3 based on quest completion
- [ ] Act II blocks `south` from TOWN_CENTER and spawns mounted_police
- [ ] Hidden compartment requires `chalk` to solve reliably
- [ ] Prison break has 4 valid solutions (stealth, bribery, distraction, deception)
- [ ] Mountain crossing without `mountain_map` has high failure chance
- [ ] Declaration reading requires 2 convinced villagers
- [ ] Each act has unique narrative text on transition

### Dependencies
Epic 2, Epic 3, Epic 4, Epic 5, Epic 6, Epic 7

---

## Epic 9: Endings
**Status:** 🔴 Not Started  
**Goal:** All 6 endings are reachable and provide closure.

### Scope
- `ending/0` predicate that checks conditions and branches
- `ending_witness/0` — documentation + missionary
- `ending_exile/0` — Manchuria border crossing
- `ending_martyr/0` — die during protest with documented flag
- `ending_survivor/0` — low heat, no protest, survive
- `ending_collaborator/0` — inform on 3+ villagers
- `ending_ghost/0` — die without documenting
- Epilogue text for each ending
- Post-ending prompt to restart or quit

### Files to Touch
- `endings.pl` — all ending predicates and epilogues
- `main.pl` — `check_ending/0` called in game loop or after key events
- `commands.pl` — `restart/0` (optional)

### Acceptance Criteria
- [ ] Each ending has unique text of at least 3 paragraphs
- [ ] Ending conditions are checkable via a single `ending/0` call
- [ ] Witness ending requires Q5 completed and `movement_documented(true)`
- [ ] Exile ending requires `player_location(manchurian_border)`
- [ ] Martyr ending triggers on HP 0 in TOWN_CENTER during Act II protest
- [ ] Collaborator ending tracks `informed_count/1` dynamically
- [ ] After ending, player can type `restart.` or `quit.`

### Dependencies
Epic 3, Epic 6, Epic 8

---

## Epic 10: Polish, UX & Playtesting
**Status:** 🟢 Complete  
**Goal:** The game feels complete, fair, and bug-free.

### Scope
- `help/0` shows all commands with emojis
- Consistent formatting across all output
- Edge case handling (e.g., `take(all).`, empty inventory)
- Balance: combat not too hard, not too easy
- Spell-check all room descriptions and dialogue
- Save/load system (optional: `save_game/1`, `load_game/1`)
- Tutorial / intro sequence

### Files to Touch
- All files — review and polish
- `utils.pl` — save/load if implemented
- `commands.pl` — `help/0` final version

### Acceptance Criteria
- [ ] `help.` lists every valid command with examples
- [ ] No room has broken exits or missing descriptions
- [ ] All items can be examined and have historical text
- [ ] Combat is winnable without perfect play
- [ ] At least 3 endings are reachable in a single playthrough path
- [ ] Game does not crash on unexpected input
- [ ] `save(File).` and `load(File).` work (if implemented)

### Dependencies
All other epics

---

## Quick Resume Guide

If you are **picking up this project after a break**, do this:

1. Read this file (`story/epics.md`) to see which epics are marked 🟢 or 🟡.
2. Open the **lowest-numbered incomplete epic**.
3. Read its **Dependencies** — ensure those epics are 🟢.
4. Read its **Acceptance Criteria** — those are your TODOs.
5. Read its **Files to Touch** — those are where you work.
6. When done, check off all criteria and mark the epic 🟢.

---

## Suggested Commit Points

| When | Commit Message |
|------|----------------|
| Epic 0 done | `chore: bootstrap project files` |
| Epic 1 done | `feat: core game loop and command parser` |
| Epic 2 done | `feat: world map with 15 rooms` |
| Epic 3 done | `feat: player stats (hp, rep, heat, hope)` |
| Epic 4 done | `feat: inventory system with historical items` |
| Epic 5 done | `feat: 8 NPCs with dialogue trees` |
| Epic 6 done | `feat: quest system with 9 quests` |
| Epic 7 done | `feat: combat, enemies, and random encounters` |
| Epic 8 done | `feat: puzzles and 3-act progression` |
| Epic 9 done | `feat: 6 unique endings` |
| Epic 10 done | `polish: help, formatting, balance, save/load` |

---

*"A journey of a thousand li begins with a single predicate."*
