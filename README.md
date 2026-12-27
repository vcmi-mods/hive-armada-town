# Hive Armada

A new town for Heroes of Might and Magic III, played with the VCMI engine.

A huge starship crashed on a planet full of hunters. Alien parasites took over the crew and built a hive around the wreck. The hunters stalk it for worthy prey. Now all of them fight under one banner.

**Version 1.0.0**, the first public one. Tested with VCMI 1.7.5 and 1.8.0, in English and Russian. Reports about bugs and balance are very welcome.

![town](screenshots/01-town.png)
![big battle](screenshots/02-big-battle.png)
![adventure map](screenshots/03-adventure-map.png)

## What is in it
- a town with its own animated screen, music, siege battlefield and buildings
- 14 creatures on 7 levels
- 17 heroes in two classes: the **Hunter** (might) and the **Technomancer** (magic)
- a war machine, the **Plasma Turret**, instead of the Ballista
- an artifact, the **Hunter's Trophy Belt**
- 7 dwellings on the adventure map
- its own ground, **Crash Canyon**, also on random maps

## Creatures
| Level | Creature | Upgrade | What is special |
|---|---|---|---|
| 1 | Parasite Larva | Burrower | The Burrower can dig under units and obstacles, but moves 2 hexes less that turn |
| 2 | Trooper | Shock Trooper | Shooters. The Shock Trooper can split its shot between two enemies, 60% damage each |
| 3 | Big Slug | The Dune Don | Your army gets +20% attack. The Dune Don also slows all enemies by 20% |
| 4 | Cloaked Hunter | Elder Hunter | Cloaked until its first attack or the end of round 3: it cannot be attacked or cursed. The Elder Hunter deals 50% more damage from behind |
| 5 | Droid | Battle Droid | Shooters. The Battle Droid has no penalty for distance or obstacles |
| 6 | Jet Trooper | Void Blade | Fly. The Void Blade carries 2 rockets per battle; each also hits the hexes around its target |
| 7 | Hive Queen | Hive Empress | Once per battle: Spawn Brood, a stack of Larvae (Burrowers for the Empress) that fights until the battle ends |

**Special moves** have a button in the battle panel. The Shock Trooper splits its shot by default: click the first enemy, then the second. The Shoot button gives one full shot instead. The Void Blade attacks hand to hand by default, the Rockets button switches to rockets for that turn. The computer player does not use Split Shot, Rockets and Burrow yet.

## Special buildings
| Building | What it does |
|---|---|
| Trophy Hall | gives a visiting hero the Trophy Belt: +1 attack for each battle won |
| Hive Nursery | more Parasite Larvae and Troopers each week |
| Salvage Yard | sells the Plasma Turret and gives 1 crystal a day |
| Spawning Pools | more Parasite Larvae each week |
| Rift Gate (Grail) | the usual Grail income and growth, and +2 attack for your Hive Armada troops |

The town has no shipyard. That is on purpose.

## The land: Crash Canyon
The Hive Armada has its own ground, Crash Canyon. Its troops are at home there; other heroes move slowly on it, as in a swamp. It appears on random maps and can be used in maps made with the VCMI map editor (`.vmap`). Old Heroes III maps (`.h3m`) cannot contain it; there the town stands on the ground of the map.

## How to install
You need Heroes of Might and Magic III (Complete or Shadow of Death) and [VCMI](https://vcmi.eu) 1.7.0 or newer. Tested versions: 1.7.5 and 1.8.0.

1. Copy the folder `hive-armada` into the `Mods` folder of your VCMI user folder. The VCMI launcher shows where it is. On Windows it is usually `Documents\My Games\vcmi\Mods`, from VCMI 1.8.0 on `AppData\Local\vcmi\Mods`.
2. Start the VCMI launcher, open the mod list and switch **Hive Armada** on.
3. Start a game and choose Hive Armada as your town.

The part `Mods/vcmi18` inside the mod is loaded by VCMI 1.8.0 and newer only. Leave it where it is.

Optional: the mod `vcmi-extras` shows icons for the creature abilities.

## Still from the original game
A few things are not our own yet. The mod only names them, and your own copy of Heroes III shows them: eight specialty icons, mines, wells and some other stock buildings on Crash Canyon, its music and hoofbeats, the tavern video, the page behind the mage guild and the small building pictures for campaign bonuses. No game files are included.

## Made with AI, openly
The ideas, the story, the design decisions and the endless picky feedback are human. Almost everything else was made with AI tools: Claude (Anthropic) wrote the configuration, the scripts that build and animate the 3D figures, the texts and the Russian translation; Gemini (Google) painted the hero portraits and the town after our own design. Some creatures start from free 3D models, all named in CREDITS.md. The music and sounds are made by our own code, some sounds with free CC0 samples, without an AI music generator. If you do not like AI in mods, this one is not for you, and that is fine.

## Credits
The Hive Queen and the Hive Empress are adapted from models by [HighPolyDensity](https://sketchfab.com/HighPolyDensity), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), modified. All sources and licences are in [CREDITS.md](hive-armada/CREDITS.md). Heroes of Might and Magic III belongs to its owners.

## Licence
Our own work in this mod is licensed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/): you may share and change it if you name **ArkadiDoktor** and keep the same licence. The full text is in [LICENSE](LICENSE). Outside models and sounds keep their own licences, see [CREDITS.md](hive-armada/CREDITS.md). The licence does not cover anything that belongs to Heroes of Might and Magic III.
