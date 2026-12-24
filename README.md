# Wander

An 8-bit exploration game in Blood. Every island is generated from a seed.

![Walking from camp through forest and snow to a shrine, finding a relic, then opening the map](demo.gif)

    blood build wander.main -o ./wander
    ./wander          # a random island
    ./wander 7        # the island with seed 7

Find five relics hidden in ruined shrines, then walk back to camp. Humming stones point to the
nearest relic you have not found.

Odd seeds are summer islands and even seeds are autumn ones, so each win leads into the other season.

| Key | Does |
|---|---|
| Arrows / WASD | walk |
| M | island map (pauses) |
| Space / Enter | start, next island |
| Esc | quit |

`world.blood` makes the island, `game.blood` holds the rules, `render.blood`, `figures.blood`
and `art.blood` draw, and `main.blood` runs the window. `./wander --shots DIR [SEED]` saves the main screens as PNGs into an
existing folder. Tests: `blood test`.
