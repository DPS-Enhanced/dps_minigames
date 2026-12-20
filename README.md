<div align="center">

# dps_minigames

**Twelve mini games any script can use, drawn in the DPS Look, for FiveM for GTAV Enhanced.**

A build of [tobs_minigames](https://github.com/Vega421/tobs_minigames) by Vega. GPL-3.0.

[Original documentation](https://vega421.github.io/scripts/tobs-minigames/) · [Exports](https://vega421.github.io/scripts/tobs-minigames/exports/) · [Changelog](CHANGELOG.md)

</div>

---

## What the DPS build changes

- **The DPS Look is the default look.** Haze panels, cream text, orange only where it counts. The original looks are still there.
- **It answers to both names.** `exports.dps_minigames:Lockpick()` and `exports.tobs_minigames:Lockpick()` both work. Do not run tobs_minigames next to it.
- **A deeper lockpick.** A real pin tumbler lock: hold tension, find the one pin that binds, lift it to its line. The wrong pin, or too far, adds strain. Full strain snaps the pick. Let go of tension and every pin drops.
- **A hotwire with two halves.** Join the wires, then start the engine: hold to crank, let go as it catches. Too early stalls. Too late floods.

The pictures are from the page in a browser, not the game.

| The deeper lockpick | The hotwire, wires joined, cranking |
|---|---|
| ![The lockpick: two pins set, a third being lifted](docs/lockpick.png) | ![The hotwire: four wires joined and the engine cranking](docs/hotwire.png) |

Key filing, in the same look, and the key bar that sits at the bottom right of every game:

![Key filing](docs/key-filing.png)

![The key bar](docs/keys.png)

Both deeper games are the default at every difficulty. To get the original for one call, pass options: `Lockpick({deep = false})`, `Hotwire({spark = false})`. To get it for all, change `MG.Lockpick` and `MG.Hotwire` in `config.lua`.

One call from your script opens a minigame and tells you whether the player passed. No framework, database or items needed: it works on Qbox, ESX, QBCore, vRP or no framework at all.

## Minigames

| Minigame        | What the player does                                                                     |
| --------------- | ---------------------------------------------------------------------------------------- |
| **Drill**       | GTA Online's Fleeca drilling screen: push through 4 lock pins without overheating        |
| **Hack**        | GTA Online's hacking laptop: HackConnect.exe, then BruteForce.exe                        |
| **Safe**        | GTA V's safe dial: turn to each number, then turn back when it clicks                    |
| **Thermite**    | Remember which pads lit up on the charge, then press them                                |
| **Keypad**      | Remember the code on the display, then type it                                           |
| **Wires**       | Cut the wires in the order of the clues on the sticky note                               |
| **Lockpick**    | Hold tension, find the pin that binds, lift it to its line. Mind the strain              |
| **Fingerprint** | Clone prints like the Casino heist: pick the 4 pieces of each print before they scramble |
| **Hotwire**     | Join each wire to the terminal with its colour's name, then crank the engine until it catches |
| **Lasers**      | Cross the room on a tablet without touching the moving lasers                            |
| **Key filing**  | File each cut of a key in the vice down to its line                                      |
| **Tracker**     | Sweep a car with an RF detector and find the GPS tracker                                 |

Each has an easy, medium and hard setting. The web minigames are drawn as real objects with GTA's key bar at the bottom right; the drill, hack and safe use GTA V's native screens.

Available in **English, Danish, German, Swedish, Norwegian and Dutch**. The text added for the deeper lockpick and the hotwire's engine start is in English only for now.

## Install

1. Put the `dps_minigames` folder in `resources`. Remove `tobs_minigames` if it is there.

2. Add `ensure dps_minigames` to `server.cfg`, above the scripts that use it.

3. Restart the server and type **`/minigame`** in game. This opens a test menu with every game, all difficulties, the available looks, and **Play all**. Nothing is given or taken. `/minigame <name> [easy|medium|hard]` plays one game straight away. `/tobtracker [easy|medium|hard]` puts a test tracker on the vehicle you are in, or the nearest one within 10 m; it needs the ace `command.tobtracker`.

The defaults in `config.lua` work as they are. Every setting is documented in [Configuration](https://vega421.github.io/scripts/tobs-minigames/configuration/).

The DPS settings are not in those docs. They are `deep` for the lockpick, `spark` for the hotwire, and `MG.Style = "dps"`, the DPS Look. They are described above and in the comments in `config.lua`.

## Use it in your script

```lua
-- client, inside a thread

local passed = exports.tobs_minigames:Keypad("hard")

-- client, with a callback

exports.tobs_minigames:Wires("easy", function(passed) end)

-- server: use this when the result pays out

local passed = exports.tobs_minigames:Play(source, "safe", "hard")
```

A minigame runs in the player's game, so a cheater can fake the result, as with any FiveM minigame. `Play` accepts one answer from that player and rejects results that arrive faster than the game can reasonably be played; your script should still validate anything that pays out.

Every export, option, event and command, including trackers on vehicles for car boosting, is documented in [For developers](https://vega421.github.io/scripts/tobs-minigames/exports/).

## Credits

Made by Vega. GPL-3.0.

* Drill scaleform method names: [meta-hub/fivem-drilling](https://github.com/meta-hub/fivem-drilling) (GPL-3.0)

* Hacking laptop method names: [TransitNode/Hacking_PC](https://github.com/TransitNode/Hacking_PC) and draobrehtom's HackingGame gist (names only)

* Safe dial sprite names: [TimothyDexter/FiveM-SafeCrackingMinigame](https://github.com/TimothyDexter/FiveM-SafeCrackingMinigame) (names only)

* Sound, animation, scenario and prop names checked in [DurtyFree/gta-v-data-dumps](https://github.com/DurtyFree/gta-v-data-dumps)
