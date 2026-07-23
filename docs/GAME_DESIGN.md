# Game Design Brief

## High concept

A lightweight, top-down pixel RPG built around exploration, character encounters,
and approachable turn-based battles.

The final setting and story are intentionally open. The first goal is to prove that
the core loop is enjoyable before expanding the world.

## Technical direction

- Engine: Godot 4.7
- Language: GDScript
- Renderer: Compatibility
- Base resolution: 320 × 180
- Art direction: Pixel art with nearest-neighbor texture filtering
- Initial platform: macOS
- Later platforms: Windows and web, after the first playable is stable

## Core loop

1. Explore a small area.
2. Talk to characters and discover a task.
3. Enter a turn-based encounter.
4. Choose an action and resolve the round.
5. Earn a reward that helps with further exploration.
6. Return to the quest giver and complete the task.

## First vertical slice

The first playable should take about five to ten minutes and contain:

- One small outdoor map
- One controllable player character
- One NPC with a short conversation
- One quest: defeat a nearby creature and recover an item
- One turn-based battle
- One reward
- A clear end-of-demo message

## Battle rules for the prototype

The first battle system will deliberately stay small:

- One player against one enemy
- Player acts first
- Two commands: **Attack** and **Defend**
- Attack deals `max(1, attacker_attack - defender_defense)` damage
- Defend reduces the next incoming hit by half
- Victory occurs when enemy HP reaches zero
- Defeat occurs when player HP reaches zero
- The battle can be restarted immediately after defeat

Items, parties, elemental weaknesses, status effects, and complex initiative are
outside the first prototype. They can be considered after the basic encounter is
fun and readable.

## Milestones

- [x] Choose the engine and rendering approach
- [x] Choose turn-based combat
- [x] Create the initial exploration scene
- [ ] Add map collision
- [ ] Add dialogue progression
- [x] Implement the first battle
- [x] Connect the battle to an overworld encounter
- [ ] Add the quest and reward
- [ ] Replace placeholder visuals and text
- [ ] Export and playtest a macOS build

## Definition of done

The vertical slice is complete when a new player can launch the game, understand
the controls without explanation, complete the quest, win or retry the battle, and
reach the end message without encountering a blocker.
