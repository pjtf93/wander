# Wander

An 8-bit exploration game in Blood. Every island is generated from a seed.

![Maren at camp, walks through four seasons and a night, chasing the white fox, a guardian fight, and sailing to an islet](demo.gif)

    blood build wander.main -o ./wander
    ./wander          # play; your progress is saved in ~/.wander
    ./wander 7        # visit the island with seed 7, without saving

The year has stopped. Find five relics hidden in ruined shrines and bring them home to start it again.
Humming stones point to the nearest relic, and somebody left a voice in them. Husks roam the island:
raise your lantern to put them to sleep, or run. Each shrine has a guardian with its own attack:
dodge until it tires, then calm it with your light.

Strike back with a staff, a sling or a bell hammer. Three blows in a row end in a heavy one, a sleeping foe takes
double, and the staff can knock sparks back. Stags charge and must be dodged, mourners throw sparks, and wardens
hide behind a shield: get behind it, dazzle it, or use the hammer. The further the story goes, the more of them.

Acorns lie under the oaks. Oto the trader takes them for a raft, an extra heart, a brighter lantern or
a rumour about a relic. With the raft you can sail to the islets, where someone hid pages of a diary. If you fall, Maren carries you back to camp with your
relics safe.

Each island is stuck in one season, and mending it leads to the next. The story starts in summer and ends
in spring, four islands later; after that you can keep wandering. In winter you can walk on frozen shallows.

A white fox lives near each camp. Follow it, and it digs up what earlier Wanderers left behind.

Every island hides a cave. Light its three cold braziers with your lantern to open the vault below.

The weather changes as you go. Rain and mist hide you from husks, lightning lights up the land around you,
a strong wind speeds up the raft, and a blizzard slows you down.

A day lasts four minutes. After dark husks see further and move faster, but acorns glimmer; sit with Maren
to sleep until morning.

| Key | Does |
|---|---|
| Arrows / WASD | walk |
| M | island map (pauses), or leave the shop |
| Space / Enter | talk, buy, raise the lantern, start |
| X or K | strike |
| C or L | roll; nothing can hurt you while rolling |
| Q | next weapon |
| N | new game, on the title screen |
| J | journal of voices, pages and keepsakes |
| V | music and sounds, sounds only, or silence |
| Esc | close what is open, or quit |

`world.blood` makes the island, `game.blood`, `husks.blood`, `foes.blood`, `combat.blood`, `guardians.blood`, `trade.blood`, `whitefox.blood` and `cave.blood` hold the rules, `story.blood`
has every line of dialogue, `save.blood` reads and writes the save file, `render.blood`, `figures.blood`,
`seasons.blood`, `weather.blood`, `daylight.blood` and `art.blood` draw, and `main.blood` runs the window. `./wander --shots DIR [SEED]` saves the main screens as PNGs into an
existing folder. `synth.blood` turns arithmetic into sound, `tunes.blood` holds the music and
effects, and `speaker.blood` plays them through OpenAL. Tests: `blood test`.

## Mac app

    ./macos/make-app.sh

This makes `dist/Wander.app` and `dist/Wander-mac.zip`, which run without Blood installed. They need a Mac
with Apple silicon and macOS 15 or later.

The app is not signed with an Apple developer account, so macOS blocks it the first time. Try to open it
once, then go to System Settings, Privacy & Security, and choose Open Anyway.
