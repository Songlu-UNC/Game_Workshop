# Game Workshop

Game Workshop is a lightweight, top-down pixel RPG with turn-based combat.

The game is being built in Godot with a deliberately small first goal: a short
playable quest that combines exploration, dialogue, and one battle.

## Project status

**First playable in development**

The prototype includes a pixel-style overworld, player movement, an NPC
conversation, a visible enemy encounter, and a complete one-on-one battle with
victory, defeat, retry, and return states. The next milestone is the first quest.

## Tech stack

- Godot 4.7
- GDScript
- Compatibility renderer
- 320 × 180 base resolution
- macOS first, with Windows and web planned later

## Getting started

1. Install the standard version of
   [Godot 4.7](https://godotengine.org/download/macos/).
2. Clone this repository:

   ```bash
   git clone https://github.com/Songlu-UNC/Game_Workshop.git
   cd Game_Workshop
   ```

3. Open Godot, select **Import**, and choose `project.godot`.
4. Press <kbd>F5</kbd> or click **Run Project**.

## Controls

- Move: <kbd>W</kbd><kbd>A</kbd><kbd>S</kbd><kbd>D</kbd> or arrow keys
- Interact/continue: <kbd>Space</kbd> or <kbd>Enter</kbd>
- Battle menu: arrow keys or <kbd>Tab</kbd>
- Confirm a battle action: <kbd>Space</kbd> or <kbd>Enter</kbd>

## Project structure

```text
Game_Workshop/
├── docs/       # Game design and planning
├── scenes/     # Godot scenes
├── scripts/    # GDScript game logic
└── project.godot
```

The current scope and milestone checklist live in
[`docs/GAME_DESIGN.md`](docs/GAME_DESIGN.md).

## Contributing

This is currently a personal project. Contribution guidelines may be added later.

## License

All rights reserved unless a license is added to this repository.
