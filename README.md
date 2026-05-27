# The Land of the Morning Calm

A Prolog text adventure game about Korea under Japanese colonial rule (1910–1945).

## How to Run

Requires **GNU Prolog** (`gprolog`).

```bash
gprolog --init-goal "['main.pl']"
```

Then start the game with:

```prolog
| ?- start.
```

Or in one line:

```bash
gprolog --init-goal "['main.pl'], start"
```

## Project Structure

| File | Purpose |
|------|---------|
| `main.pl` | Entry point, includes all modules |
| `world.pl` | Rooms, connections, navigation |
| `items.pl` | Objects, weapons, consumables |
| `player.pl` | Player state, stats, inventory |
| `enemies.pl` | Enemy definitions, combat |
| `npcs.pl` | NPCs and dialogue trees |
| `quests.pl` | Quest tracking and rewards |
| `endings.pl` | Game endings and epilogues |
| `commands.pl` | Parser and action handlers |
| `utils.pl` | Helpers, formatting, random |
| `story/story.md` | Full story bible |
| `story/epics.md` | Development roadmap |

## Documentation

- `docs/info.md` — Prolog text adventure developer guide
- `docs/emojis.md` — Emoji reference for in-game use
- `story/story.md` — Complete story, world map, NPCs, quests, endings
- `story/epics.md` — Implementation roadmap with acceptance criteria

## License

[Your license here]
