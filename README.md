# Wander

An 8-bit exploration game in Blood. Every island is generated from a seed.

![Walking from camp through forest and snow to a shrine, finding a relic, then opening the map](demo.gif)

    blood build wander.main -o ./wander
    ./wander          # play; your progress is saved in ~/.wander
    ./wander 7        # visit the island with seed 7, without saving

The year has stopped. Find five relics hidden in ruined shrines and bring them home to start it again.
Humming stones point to the nearest relic, and somebody left a voice in them. Husks roam the island:
raise your lantern to put them to sleep, or run. Each shrine has a guardian with its own attack:
dodge until it tires, then calm it with your light. If you fall, Maren carries you back to camp with your
relics safe.

Odd seeds are summer islands and even seeds are autumn ones, so each win leads into the other season.

| Key | Does |
|---|---|
| Arrows / WASD | walk |
| M | island map (pauses) |
| Space / Enter | talk, raise the lantern, start |
| N | new game, on the title screen |
| Esc | quit |

`world.blood` makes the island, `game.blood`, `husks.blood` and `guardians.blood` hold the rules, `story.blood`
has every line of dialogue, `save.blood` reads and writes the save file, `render.blood`, `figures.blood`
and `art.blood` draw, and `main.blood` runs the window. `./wander --shots DIR [SEED]` saves the main screens as PNGs into an
existing folder. Tests: `blood test`.
