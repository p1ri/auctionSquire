# WoW Forever stat system, talents and Forever-specific stat weights

Research date: 2026-12-28.

Primary code sources:
- `wowsims/forever` (WoWSims Forever simulator, https://wowsims.com/forever/), shallow-cloned at commit `3081201d834c24aa2f41286b41fc269ab3e1e74c` (2026-12-27), latest release `v1.0.156` (2026-12-27). It was created 2026-09-19.
- `Gethe/wow-ui-source` branch `forever`, commit `2b3f093` titled "1.60.1 (71619)" (2026-12-22).

GitHub links below point at `master` or `forever` and may drift after those commits. Item counts are my own counts over the sim's `assets/database/db.json` (7,901 items).

## 1. What WoW Forever is and how it differs from Classic Era, SoD and Anniversary

### Takeaway
WoW Forever is a separate, permanent "Year 1" Azeroth game included in the WoW subscription. It was announced at BlizzCon on 2026-09-12 and released 2026-11-04. Unlike Classic Era it is not a faithful 1.12 recreation. It adds zones, quests, dungeons, races and race/class combos. Its itemization is reworked into TBC-style ratings and Stamina gives 15 HP. Its talent trees were rebuilt as Trait trees: about 118 new talents, about 66–86 Classic talents removed, and a new 16-point milestone.

### Cited Findings
- Release history: announced at BlizzCon 2026 on 2026-09-12, beta from 2026-09-17, full release 2026-11-04. Level cap stays at 60. It is set in "the first year of World of Warcraft" in a separate continuity. — [Wikipedia: World of Warcraft: Forever](https://en.wikipedia.org/wiki/World_of_Warcraft:_Forever)
- Content and modes (Wikipedia):
  - Classic "recreates the original game as it was"; Forever expands it.
  - 3 new zones, more than 1,000 quests, 9 dungeons and 2 raids planned.
  - New Skyborne Elf race and new race/class combos.
  - Hardcore ruleset scheduled for 2027-02-04. Optional Self-Found mode blocks the AH, trade and mail.
  - No flying mounts.
  - Source: [Wikipedia](https://en.wikipedia.org/wiki/World_of_Warcraft:_Forever)
- Blizzard's announcement:
  - "Built from the original level 1–60 world."
  - New zones include Mount Hyjal, Shen'dralas, the Riverglades and Zephras Isle, plus nine new 5-player dungeons.
  - New combos: Human Hunter, Dwarf Shaman, Gnome Priest, Orc Mage, Troll Warlock and Undead Paladin. The Skyborne race requires the Heroic Pack.
  - Also: an account-wide Legacy System, the 15v15 Darkspear Islands battleground, and Rulesets instead of realms.
  - No talent or itemization details.
  - Sources: [Blizzard: Return to Azeroth in World of Warcraft: Forever (Oct 29)](http://worldofwarcraft.blizzard.com/en-us/news/24315643/return-to-azeroth-in-world-of-warcraft-forever); [Blizzard News: WoW Forever Now Live](https://news.blizzard.com/en-us/article/24315820/world-of-warcraft-forever-now-live)
- Wowhead has a Forever section and links a "Forever PTR (1.60.2)" version of item pages, so a 1.60.2 PTR exists. — [Wowhead Forever](https://www.wowhead.com/forever); [Wowhead Forever item 15063](https://www.wowhead.com/forever/item=15063/devilsaur-gauntlets)
- Forever's UI code uses its own game type, `camelot`, with dedicated `Camelot/` UI folders for talents, spellbook and inspect. TOCs declare e.g. `## AllowLoadGameType: standard, camelot`. — [wow-ui-source forever: Blizzard_PlayerSpells.toc](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_PlayerSpells/Blizzard_PlayerSpells.toc)
- Itemization rework (MetaBot, published 2026-10-29, updated 2026-12-22):
  - 4,547 new and 1,559 reworked items.
  - 348 item-level changes, 340 required-level changes, 52 weapon-speed changes.
  - Onyxia head rewards dropped from ilvl 74 to 65.
  - Classic "Equip:" percentages became stat lines.
  - Source: [MetaBot: WoW Forever Item Changes vs Classic](https://metabot.gg/en/wow-forever/guides/item-changes-vs-classic)
- Stamina: each point above 20 now gives 15 HP instead of 10, after Blizzard's 2026-12-01 hotfix. — [Swing Timer stat weights page](https://swingtimer.com/wow-forever/stat-weights/). The sim's code agrees: `HealthPerStamina = 15 // A player's health per Stamina point beyond the first 20, which give 1 each (EV-0245)`, and pets stay at 10. — [wowsims/forever sim/core/character.go](https://github.com/wowsims/forever/blob/master/sim/core/character.go)
- Bosses are still level 63. Swing Timer sims "one level 63 target", and Bisbeard's caps are "vs. level 63 bosses". — [Swing Timer](https://swingtimer.com/wow-forever/stat-weights/); [Bisbeard Forever stat caps](https://forever.bisbeard.com/guides/stat-caps-and-weights)

### Inferences
- Rebuilt talents, unified ratings and 15 HP per Stamina all mean vanilla 1.12 stat weights should not be reused uncritically for Forever.

### Gaps
- No Blizzard patch notes or blue post with full class and talent change lists were fetched. The talent figures in section 6 come from fan sites that read client data.

## 2. Are hit, crit, dodge, parry, block, defense, haste, expertise and armor penetration percentages or ratings on Forever items?

### Takeaway
Internally they are TBC-style **ratings**. Hit, crit and haste each use one shared rating for melee, ranged and spells.

Level-60 conversions from the game's CombatRatings gametable:

| Stat | Rating per 1% |
|---|---|
| Hit | 10 |
| Crit | 14 |
| Haste | 10 |
| Expertise | 10 |
| Dodge | 12 |
| Parry | 15 |
| Block | 5 |

Defense is 1 rating per skill point.

Converted Classic items carry exactly 14 crit rating per former +1% crit and 10 hit rating per former +1% hit. How the in-game tooltip prints the number is **not settled**. Wowhead's Forever tooltip shows "by 1.0%", while one guide says items read "+14 Critical Strike".

### Cited Findings
- **Sim constants from the game files.** The sim's generated constants are:
  - `ExpertiseRatingPerExpertisePercent = 10`
  - `DefenseRatingPerDefenseLevel = 1`
  - `DodgeRatingPerDodgePercent = 12`
  - `ParryRatingPerParryPercent = 15`
  - `BlockRatingPerBlockPercent = 5`
  - `HitRatingPerHitPercent = 10`
  - `CritRatingPerCritPercent = 14`
  - `HasteRatingPerHastePercent = 10`
  - They are generated from the CombatRatings gametable (`combatratings.txt`) at level 60. — [sim/core/base_stats_auto_gen.go](https://github.com/wowsims/forever/blob/master/sim/core/base_stats_auto_gen.go); [tools/base_stats_parser.py](https://github.com/wowsims/forever/blob/master/tools/base_stats_parser.py)
- **One shared rating per stat.** The parser aborts if hit, crit or haste rating "converts differently per channel" (Melee, Ranged, Spell). The proto calls them "Shared Secondaries: one rating each converts into the melee, ranged and spell percentages alike". — [tools/base_stats_parser.py](https://github.com/wowsims/forever/blob/master/tools/base_stats_parser.py); [proto/common.proto](https://github.com/wowsims/forever/blob/master/proto/common.proto)
- Hit and crit were reportedly merged into one stat each at Blizzard's Deep Dive panel on 2026-09-13. — Search-result summaries of [pewpewshop](https://pewpewshop.pro/wow-boost/blog~wow-forever-combines-hit-and-crit-into-one-stat-each-what-changes) and [Conquest Capped](https://conquestcapped.com/guides/wow-forever/wow-forever-stats/) (not fetched; secondary)
- **Example items in the sim's item DB:**
  - Devilsaur Gauntlets: 9 Sta, 28 AP, 28 RAP, **14 crit rating**, 103 armor.
  - Lionheart Helm: 18 Str, **20 hit rating, 28 crit rating**, 565 armor.
  - Source: [wowsims/forever assets/database/db.json](https://github.com/wowsims/forever/blob/master/assets/database/db.json)
- **Value counts in the same DB:**

  | Stat | Items | Most common values |
  |---|---|---|
  | Crit rating | 772 | 14 (557 items), 28 (44 items) |
  | Hit rating | 451 | 10 (264 items), 20 (21 items) |
  | Dodge rating | 98 | 12 (61 items) |
  | Parry rating | 23 | 15 (16 items) |
  | Block rating | 28 | 5, 10, 15 |
  | Defense | 336 | 4–9 typical |

  Source: [db.json](https://github.com/wowsims/forever/blob/master/assets/database/db.json)
- **MetaBot's conversion counts:**
  - +1% crit → 14 crit rating: 333 items. +2% crit → 28: 30 items.
  - +1% hit → 10 hit rating: 109 items. +2% hit → 20: 11 items.
  - +X spell damage → X Spell Power: 494 items.
  - It says the game applies the percentage "at runtime" and "at lower levels a rating can be worth more".
  - Source: [MetaBot](https://metabot.gg/en/wow-forever/guides/item-changes-vs-classic)
- **Aggroly** (published 2026-11-09) says Forever items list ratings such as "+14 Critical Strike". It gives crit 14, hit 10 and dodge 12 per 1%, with parry 15 and block 5 not confirmed with an item. It says scaling below level 60 is "not tested". It derived the values from item comparisons and cites no Blizzard source. — [Aggroly](https://aggroly.com/wow/forever/guides/stat-ratings-explained/)
- **Conflict, tooltip display.** Wowhead's Forever tooltip API renders Devilsaur Gauntlets (ilvl 58, req. 53) as "Equip: Improves your chance to get a critical strike by 1.0%." and "Equip: +28 Attack Power.", with set bonus "(2) Set : Improves your chance to hit by 2.0%." — [Wowhead Forever tooltip API, item 15063](https://nether.wowhead.com/forever/tooltip/item/15063). The "1.0%" decimal differs from vanilla's "1%".
- **Conflict, percent vs rating.** A search-result summary of one site says Forever items show hit, crit and expertise as flat percentages. — [wowforeverclasses](https://wowforeverclasses.com/articles/stats-explained-wow-forever) (snippet only, not fetched)
- **Bisbeard** (updated 2026-12-26, client 1.60.1.71346) gives the same table, plus 2.5 expertise rating per expertise skill point and 0.04% dodge, parry, block and miss per defense point. — [Bisbeard](https://forever.bisbeard.com/guides/stat-caps-and-weights). The sim matches: `MissDodgeParryBlockCritChancePerDefense = 0.04`. — [sim/core/constants.go](https://github.com/wowsims/forever/blob/master/sim/core/constants.go)
- **Caps vs level-63 bosses** (Bisbeard):
  - Melee and ranged special-attack hit: 8% (80 rating)
  - Spell hit: 17% (170 rating)
  - Dual-wield white hit: 27%
  - Expertise soft cap: 6.5% (65 rating)
  - Uncrittable: 440 Defense (+140 over the base 300)
  - Source: [Bisbeard](https://forever.bisbeard.com/guides/stat-caps-and-weights)
- Items are hotfix-tuned with non-round ratings. For example, Tunic of the Restless went from 10 to 13 hit rating. — [wow.gg Dec 2026 item buffs](https://wow.gg/guides/wow-forever-item-buffs-december-2026) (snippet only)

### Inferences
- The client strings fit rating-based item mods: "Increases your critical strike by %s.", "Increases your hit by %s.", "Increases your haste by %s.", "Increases your expertise by %s." and "Increases your armor piercing by %s.". I could not verify whether `%s` is the raw rating ("14") or a formatted percent ("1.0%").
- The addon should detect the unit. A bare integer is a rating. "x.x%" should be multiplied back at level-60 values: 14 for crit, 10 for hit, haste and expertise, 12 for dodge, 15 for parry and 5 for block.
- If ratings scale with level as in TBC (unconfirmed), level-60 constants undervalue ratings for leveling characters.

### Gaps
- Not verified on the 1.60.1 client: the exact in-game tooltip line, and the `GetItemStats` keys and values.
- No confirmed sub-60 rating conversions.
- No primary Blizzard statement on the hit cap or the rating system.

## 3. Do Forever items actually carry haste, expertise or armor penetration?

### Takeaway
Expertise is uncommon (about 72 items) and haste is rare (12 items). Armor penetration appears on **no** item stat line in the sim DB, although sim presets still weight it. Weapon skill survives on only 21 items, mostly +1. Feral AP is on 2 items.

### Cited Findings
- **Stat-line counts by stat** (sim item DB, base-scaling stat lines):
  - Expertise rating, 72 items (common values 10, 11, 12, 9): Blackskull Shield 10, Expert Goldminer's Helmet 11, Relentless Scythe 10, Edgemaster's Handguards 10.
  - Haste rating, 12 items: Girdle of Living Granite (ilvl 68) 20, Deepwell Armguards (ilvl 65) 10, Shard of the Defiler (ilvl 70) 150.
  - Armor penetration: 0 items.
  - Spell piercing (spell penetration): 108 items.
  - Feral AP: 2 items.
  - MP5: 331 items. HP5: 72 items.
  - Flat bonus physical damage: 8 items.
  - Source: [db.json](https://github.com/wowsims/forever/blob/master/assets/database/db.json)
- **Edgemaster's Handguards in Forever:** 10 expertise rating, 201 armor, +1 physical damage, and +1 weapon skill each for Axes, Daggers and Swords. Only 21 items carry weapon skill, 20 of them at +1. — [db.json](https://github.com/wowsims/forever/blob/master/assets/database/db.json); [proto/common.proto](https://github.com/wowsims/forever/blob/master/proto/common.proto)
- **Sim note on expertise sources.** The sim says expertise "sources are mostly flat percentages (talents, the Hyjal flask); ExpertiseRating covers the few rating-denominated ones (the tier 1 4P bonuses)". That comment conflicts with the 72 items carrying ExpertiseRating. — [proto/common.proto](https://github.com/wowsims/forever/blob/master/proto/common.proto)
- **Armor penetration.**
  - The sim defines `ArmorPenPerPercentArmor = 5.92`; its meaning is not documented. — [constants.go](https://github.com/wowsims/forever/blob/master/sim/core/constants.go)
  - Bisbeard calls the stat "Armor Piercing", says it ignores flat armor, and lists no rating conversion. — [Bisbeard](https://forever.bisbeard.com/guides/stat-caps-and-weights)
- **Spell power is TBC-style.** Healing and spell damage are separate, and healing items carry about one third spell damage (e.g. Glowing Brightwood Staff: 150 healing, 50 spell damage). — [db.json](https://github.com/wowsims/forever/blob/master/assets/database/db.json); [MetaBot](https://metabot.gg/en/wow-forever/guides/item-changes-vs-classic)

### Inferences
- Haste and armor penetration barely matter when scoring AH items. Keep small non-zero weights for future content.

### Gaps
- Not verified: which items, if any, carry armor penetration via equip effects.
- Counts are as of 2026-12-27 and may change with hotfixes.

## 4. Forever-specific sims, calculators and stat-weight tables (with every number found)

### Takeaway
Forever-specific weights exist. The primary source is the **WoWSims Forever** EP presets. They are **per point** (per rating point for ratings), normalized as follows:

| Specs | Reference stat = 1 |
|---|---|
| Melee | AP |
| Casters | Spell Damage |
| Healers | Healing Power |
| Hunters | Agility |

Mage, Warlock, Holy Paladin, Protection Paladin, Restoration Shaman and Restoration Druid have **no** presets in the sim. Bisbeard (top-5 weights per spec) and Swing Timer (per-1% weights) publish all specs from WoWSims-based runs, but in different units.

### Cited Findings

**A. WoWSims Forever built-in EP presets** (commit of 2026-12-27, release v1.0.156). Values are per stat point. — [wowsims/forever ui/specs](https://github.com/wowsims/forever/tree/master/ui/specs)

**Warrior DPS**, AP = 1 ([presets.ts](https://github.com/wowsims/forever/blob/master/ui/specs/warrior/dps/presets.ts)):

| Preset | Str | Agi | ArP | Hit | Haste | Crit | Exp | MH DPS | OH DPS |
|---|---|---|---|---|---|---|---|---|---|
| Pre-BiS Fury | 2.2 | 1.7 | 0.39 | 1.69 | 1.76 | 2.26 | 2.35 | 12.59 | 2.66 |
| Pre-BiS Arms | 2.2 | 1.76 | 0.46 | 5.03 | 1.29 | 2.32 | 1.57 | 16.71 | — |
| BiS Fury (default) | 2.2 | 1.49 | 0.44 | 2.41 | 2.11 | 1.98 | 2.62 | 10.52 | 4.2 |
| BiS Arms | 2.2 | 1.92 | 0.5 | 4.88 | 1.32 | 2.54 | 1.78 | 17.24 | — |

**Protection Warrior** ([presets.ts](https://github.com/wowsims/forever/blob/master/ui/specs/warrior/protection/presets.ts)). Block rating is 0 in all four presets.

| Preset | Sta | HP5 | Str | Agi | AP | Hit | Crit | Haste | Exp | ArP | Def | Block value | Dodge | Parry | Armor | MH DPS |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Pre-BiS Offensive | 1.15 | 0.13 | 0.62 | 0.6 | 0.27 | 0.07 | 0.44 | 0.27 | 3.55 | 0.11 | 0.54 | 0.78 | 0.11 | 0.17 | 0.09 | 1.41 |
| Pre-BiS Balanced | 1.15 | 0.07 | 0.62 | 0.56 | 0.27 | 0.04 | 0.44 | 0.27 | 2.16 | 0.11 | 0.32 | 0.74 | 0.09 | 0.11 | 0.07 | 1.39 |
| BiS Offensive | 1.15 | 0.07 | 0.64 | 0.74 | 0.27 | 0.02 | 0.47 | 0.33 | 0.95 | 0.12 | 0.61 | 1.1 | 0.28 | 0.27 | 0.1 | 1.35 |
| BiS Balanced (default) | 1.15 | 0.07 | 0.63 | 0.66 | 0.27 | 0.68 | 0.49 | 0.28 | 0.79 | 0.12 | 0.5 | 0.95 | 0.2 | 0.22 | 0.08 | 1.32 |

**Rogue**, AP = 1 ([presets.ts](https://github.com/wowsims/forever/blob/master/ui/specs/rogue/dps/presets.ts)). Stamina is 0.01 in all presets.

| Preset | Agi | Str | Crit | Haste | Hit | Exp | ArP | Spell Pierce | Phys dmg | MH DPS | OH DPS |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Combat Sinister (default) | 1.96 | 1.1 | 1.7 | 1.72 | 2.42 | 2.55 | 0.41 | 0.19 | 7.97 | 10.57 | 2.93 |
| Combat Daggers | 1.95 | 1.1 | 1.68 | 1.7 | 2.35 | 2.21 | 0.43 | 0.21 | 9.9 | 10.18 | 2.97 |
| Subtlety | 1.93 | 1.1 | 1.63 | 1.43 | 2.12 | 2.42 | 0.33 | 0.16 | 6.83 | 10.47 | 2.27 |
| Assassination | 2.06 | 1.1 | 2.02 | 1.93 | 2.8 | 2.77 | 0.4 | 0.65 | 10.55 | 8.44 | 4.16 |

**Hunter**, Agi = 1 ([presets.ts](https://github.com/wowsims/forever/blob/master/ui/specs/hunter/dps/presets.ts)):

| Preset | Str | Int | Spi | AP | RAP | ArP | Hit | Crit | Haste | Exp | MP5 | Weapon DPS |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Weave (default) | 0.22 | 0.44 | 0.03 | 0.2 | 0.19 | 0.14 | 1.43 | 0.83 | 0.52 | 0.64 | 0.1 | Ranged 0.31 |
| Turret | — | 0.81 | 0.21 | — | 0.34 | 0.12 | 1.32 | 0.87 | 0.84 | — | 0.66 | Ranged 2.63 |
| Melee (Survival) | 0.38 | 0.69 | — | 0.34 | 0.14 | 0.15 | 2.32 | 1.13 | 1.14 | 1.84 | 0.22 | MH 2.28, OH 1.11 |

Weave also has weapon-speed and average-hit pseudo-stats. A "TurretNoPet" preset was not extracted.

**Retribution Paladin**, AP = 1 ([presets.ts](https://github.com/wowsims/forever/blob/master/ui/specs/paladin/retribution/presets.ts)). Spell Pierce is 0.17 in both.

| Preset | Str | Agi | Int | Spell Dmg / Holy | Hit | Crit | Haste | ArP | Exp | MP5 | MH DPS | MH weapon skill |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Unsealed Wrath (default) | 2.4 | 1.79 | 1.11 | 1.46 | 6.726 | 2.458 | 2.067 | 0.25 | 5.341 | 0.03 | 14.25 | 31.7 |
| Holy Shock | 2.4 | 1.64 | 0.97 | 1.76 | 5.958 | 2.457 | 1.603 | 0.24 | 4.614 | 0.3 | 14.36 | 27.8 |

**Enhancement Shaman Pre-Raid**, AP = 1 ([presets.ts](https://github.com/wowsims/forever/blob/master/ui/specs/shaman/enhancement/presets.ts)): Str 2.2, Agi 1.54, Int 2.21, Spi 0.28, Hit 7.7, Crit 2.91, Haste 2.52, Exp 5.02, ArP 0.39, Spell Dmg 1.38, Fire 0.69, Nature 0.69, Spell Pierce 3.09, MH DPS 14.44.

**Elemental Shaman**, Spell Dmg = 1 ([presets.ts](https://github.com/wowsims/forever/blob/master/ui/specs/shaman/elemental/presets.ts)): Int 0.19, Spi 0.02, Fire 0.31, Nature 0.69, Spell Pierce 1.81, Hit 1.18, Crit 0.61, Haste 1.23, MP5 0.04.

**Balance Druid**, Spell Dmg = 1 ([presets.ts](https://github.com/wowsims/forever/blob/master/ui/specs/druid/balance/presets.ts)): Int 0.23, Spi 0.02, Arcane 0.62, Nature 0.38, Hit 1.15, Crit 0.72, Haste 1, MP5 0.08.

**Feral Druid** (no stat is exactly 1):
- Cat ([feral_ep.ts](https://github.com/wowsims/forever/blob/master/ui/specs/druid/feral_ep.ts)): Str 0.598, Agi 0.677, Int 0.051, Spi 0.021, AP 0.245, Hit 0.575, Crit 0.530, Haste 0.207, ArP 0.083, Exp 0.550, MP5 0.072, Phys dmg 1.884, MH DPS 2.168, Feral combat skill 4.838.
- Bear ([feralbear/ep.ts](https://github.com/wowsims/forever/blob/master/ui/specs/druid/feralbear/ep.ts)): Str 0.459, Agi 0.440, Sta 1.111, AP 0.209, Hit 0.733, Crit 0.345, Haste 0.149, ArP 0.073, Exp 2.149, Def 1.871, Dodge 0.223, Armor 0.202, Health 0.052, HP5 0.052, MH DPS 2.923, Feral combat skill 6.772.
- Hybrid Bear ([feral_ep.ts](https://github.com/wowsims/forever/blob/master/ui/specs/druid/feral_ep.ts)): Sta 1.020, Str 0.422, Agi 0.342, AP 0.192, Hit 0.766, Crit 0.327, Haste 0.283, ArP 0.077, Exp 1.491, Def 0.445, Dodge 0, Armor 0.202.

**Priest DPS** ([presets.ts](https://github.com/wowsims/forever/blob/master/ui/specs/priest/dps/presets.ts)):
- Shadow (Spell Dmg = Shadow = 1): Int 0.26, Spell Pierce 2.49, Hit 1.2, Crit 0.99, Haste −0.09, MP5 0.01.
- Smite (Spell Dmg = 1): Int 0.58, Holy 0.81, Shadow 0.19, Spi 0.57, Hit 0.37, Crit 0.32, Haste 0.43, MP5 1.46.

**Priest healers**, Healing = 1 ([presets.ts](https://github.com/wowsims/forever/blob/master/ui/specs/priest/healer/presets.ts)):

| Preset | Crit | Haste | Int | Spi | MP5 |
|---|---|---|---|---|---|
| Disc single-target | 0.7 | 0.15 | 0.2 | 0.15 | 0.4 |
| Disc raid | 0.48 | 0.1 | 0.2 | 0.1 | 0.19 |
| Holy single-target | 0.3 | 0.5 | 0.35 | 0.3 | 0.6 |
| Holy raid | 0.23 | 0.48 | 0.3 | 0.25 | 0.6 |

**No presets** (`epWeights: new Stats()`): Mage, Warlock, Holy Paladin, Prot Paladin, Resto Shaman, Resto Druid. — e.g. [mage/dps/spec.ts](https://github.com/wowsims/forever/blob/master/ui/specs/mage/dps/spec.ts), [warlock/dps/spec.ts](https://github.com/wowsims/forever/blob/master/ui/specs/warlock/dps/spec.ts)

**B. Bisbeard** (updated 2026-12-26, client 1.60.1.71346, Phase 1, 28 specs). It says the weights come from "WoWSims Forever v1.0.56". The latest release is v1.0.156, so this is a typo or an older build. Units, normalization and gear baseline are not stated, and only each spec's top five weights were retrieved. — [Bisbeard](https://forever.bisbeard.com/guides/stat-caps-and-weights)

| Class | Spec | Top five weights |
|---|---|---|
| Warrior | Arms | Weapon DPS 16.89, Hit 5.49, Crit 2.6, Str 2.22, Agi 2.09 |
| Warrior | Fury | Weapon DPS 10.64, Hit 5.19, OH DPS 3.58, Crit 2.32, Exp 2.31 |
| Warrior | Prot | Exp 3.09, Weapon DPS 1.4, Sta 1.16, Hit 1.07, Block value 0.75 |
| Paladin | Holy | MP5 2.61, Int 1.79, Crit 1.69, SP 1, Healing 1 |
| Paladin | Prot | Exp 3.52, Weapon DPS 3.48, Haste 1.35, Def 1.35, SP 1.19 |
| Paladin | Ret | Weapon DPS 14.14, Hit 7.58, Exp 5.7, Crit 2.8, Haste 2.51 |
| Hunter | BM | Ranged DPS 3.09, Hit 1.34, Agi 1, Crit 0.94, Haste 0.59 |
| Hunter | MM | Ranged DPS 3.28, Hit 1.25, Agi 1, Crit 0.93, Haste 0.72 |
| Hunter | Survival | Weapon DPS 2.38, Ranged DPS 1.76, Hit 1.65, Agi 1, Crit 0.82 |
| Rogue | Assassination | Weapon DPS 7.34, Hit 3.48, OH DPS 2.79, Exp 2.6, Crit 1.98 |
| Rogue | Combat | Weapon DPS 9, Hit 3.74, OH DPS 3.37, Exp 2.26, Agi 1.78 |
| Rogue | Subtlety | Weapon DPS 8.9, Hit 3.82, Exp 1.95, Agi 1.89, OH DPS 1.75 |
| Priest | Disc | SP 1, Healing 1, Crit 0.48, Int 0.2, MP5 0.19 |
| Priest | Holy | SP 1, Healing 1, MP5 0.6, Haste 0.48, Int 0.3 |
| Priest | Shadow | Spell Pierce 2.53, Hit 1.02, SP 1, Spell Dmg 1, Shadow SP 1 |
| Shaman | Elemental | Spell Pierce 2.35, Hit 1.6, Haste 1.04, SP 1, Spell Dmg 1 |
| Shaman | Enhancement | Weapon DPS 14, Hit 8.04, Exp 4.81, Spell Pierce 4.48, Haste 3.71 |
| Shaman | Resto | MP5 2.68, Int 2.5, Crit 1.16, SP 1, Healing 1 |
| Mage | Arcane | Spell Pierce 2.66, Hit 1.87, Haste 1.08, SP 1, Spell Dmg 1 |
| Mage | Fire | Spell Pierce 2.39, Hit 1.74, SP 1, Spell Dmg 1, Crit 0.92 |
| Mage | Frost | Spell Pierce 2.25, Hit 1.77, Haste 1.03, SP 1, Spell Dmg 1 |
| Warlock | Affliction | SP 1, Spell Dmg 1, Shadow SP 1, Crit 0.75, Hit 0.59 |
| Warlock | Demonology | Hit 1.42, Spell Pierce 1.4, SP 1, Spell Dmg 1, Shadow SP 0.91 |
| Warlock | Destruction | Spell Pierce 1.43, Hit 1.1, SP 1, Spell Dmg 1, Haste 0.74 |
| Druid | Balance | Spell Pierce 1.94, Hit 1.1, SP 1, Spell Dmg 1, Haste 0.96 |
| Druid | Feral Cat | Weapon DPS 8.88, Agi 2.85, Str 2.44, Hit 2.27, Crit 2.25 |
| Druid | Feral Bear | Exp 3.08, Weapon DPS 2.92, Def 2.3, Sta 1.79, Hit 0.73 |
| Druid | Resto | MP5 1.81, Spi 1.5, Int 1.23, SP 1, Healing 1 |

**C. Swing Timer** (weights updated 2026-12-19, item DB build 1.60.1.71542).

Method:
- DPS and tanks: WoWSims Forever commit `53e2b3e`.
- Healers: "Forever Sims v0.39.0 (patched by Swing Timer for group healing)". Disc Priest used WoWSims' own healing sim.
- 20,000 fights per stat on each build's default level-60 preset (live-phase BiS, raid buffs), against a level-63 target for 120 s.
- **Crit, hit and haste are per 1%.** The full data is at `/data/answers/stat-weights.json`.
- Source: [Swing Timer](https://swingtimer.com/wow-forever/stat-weights/)

Melee weights (AP = 1):

| Build | Str | Agi | Crit 1% | Hit 1% | Haste 1% | DPS per AP |
|---|---|---|---|---|---|---|
| Arms Warrior | 2.16 | 2.05 | 37.2 | 0.0 (at cap) | 21.9 | 0.298 |
| Fury Warrior | 2.16 | 1.92 | 35.4 | 17.7 | 19.1 | 0.338 |
| Fury Warrior (2H) | 2.16 | 2.09 | 37.3 | 0.0 (cap) | 17.0 | 0.302 |
| Ret (Unsealed Wrath) | 2.40 | 1.92 | 35.1 | 0.0 (cap) | 47.4 | 0.196 |
| Shockadin | 2.46 | 1.81 | 32.2 | 0.0 (cap) | 29.0 | 0.173 |
| Survival Hunter (melee) | 1.12 | 2.83 | 43.7 | 0.0 (cap) | 18.2 | 0.176 |
| Assassination (Mutilate) | 1.08 | 2.06 | 24.3 | 14.9 | 13.1 | 0.312 |
| Combat (Sinister Strike) | 1.08 | 1.79 | 19.0 | 14.3 | 12.3 | 0.394 |
| Combat (Backstab) | 1.08 | 1.94 | 21.1 | 13.6 | 14.7 | 0.347 |
| Combat (Venom) | 1.08 | 1.76 | 18.3 | 14.4 | 13.1 | 0.381 |
| Subtlety (Death Mark) | 1.08 | 2.01 | 22.9 | 9.6 | 8.4 | 0.392 |
| Subtlety (Hemorrhage Seal Fate) | 1.08 | 1.85 | 20.6 | 11.8 | 11.5 | 0.390 |
| Enhancement Shaman | 2.24 | 1.62 | 28.7 | 0.0 (cap) | 36.7 | 0.214 |
| Feral Cat | 2.40 | 2.69 | 28.6 | 0.0 (cap) | 10.9 | 0.291 |

Other roles:
- **Hunters (RAP = 1):** BM and MM Agi 3.00, crit 40–41 per 1%, Int 1.10–1.12.
- **Casters (SP = 1):** spell crit 7.7–14.6 per 1%. Int 0.19–0.55 for most builds, 1.11 for Arcane, 1.22 for Arcane Fire. Spirit about 0.
- **Tanks (threat, AP = 1):** Prot Warrior 0.566 / 0.562 TPS per AP, Prot Paladin 0.236, Bear 0.834. **Defense is negative in threat terms** (−0.21 to −1.36).
- **Healers:** HPS per healing point: Holy Paladin 0.382, Holy Priest 0.330, Disc 0.248, Resto Shaman 0.366, Resto Druid 0.315. Int is worth 0.73–1.35 healing.

**D. Not fetched (leads only):**
- **WoW Handbook** per-class stat-priority pages, which have leveling weights below 60. The only number seen in a snippet: Arms Crit 27.8 per 1%. — [warrior](https://wowhandbook.com/classes/warrior/stat-priority/), [mage](https://wowhandbook.com/classes/mage/stat-priority/), [rogue](https://wowhandbook.com/classes/rogue/stat-priority/), [warlock](https://wowhandbook.com/classes/warlock/stat-priority/), [druid](https://wowhandbook.com/classes/druid/stat-priority/), [shaman](https://wowhandbook.com/classes/shaman/stat-priority/)
- **GitHub projects built on WoWSims Forever** (`gh search repos`, 2026-12-28):
  - `oppahansi/wowforeverguides` ("computed from the WoWSims Forever stat weights")
  - `JustinWhittecar/prepped-sim` (gear rankings for the "Prepped" Forever addon)
  - `JohnAndersson91/forever-gear-planner`
  - `Gevil/forever-codex`
  - `bsolca/druid-guide`
  - `ToxicKevinFerm/hunter-guide`
  - Independent sims: `gunba/wow-forever-sim`, `laurencestokes/foreversim`, `sortbek/forever-builds`
  - Source: [GitHub search](https://github.com/search?q=wowsims+forever&type=repositories)

### Inferences
- **Units.** WoWSims presets are per rating point; Swing Timer is per 1%. For example, WoWSims BiS Arms Crit 2.54/rating × 14 ≈ 35.6 AP per 1%, close to Swing Timer's 37.2. Bisbeard's scale matches WoWSims (per rating).
- **Best base for the addon:** WoWSims presets are the most defensible Forever-native per-point weights, because they come from the official sim, use rating units that match item lines, and are dated 2026-12-27. Pre-BiS presets suit AH buyers better, since BiS presets assume a hit-capped character.
- **Missing specs:** for specs with no WoWSims preset, only Bisbeard's top five and Swing Timer's per-1% ranges are available.

### Gaps
- Not retrieved: full Bisbeard tables, the Swing Timer JSON, and the WoW Handbook numbers.
- Not found: Forever Pawn strings, Icy Veins Forever guides, Warcraft Logs weights, or Reddit/Discord theorycraft posts with numbers.
- No numbered sub-60 Forever weights.

## 5. Forever stat conversions at level 60 (AP, crit, mana, armor, health)

### Takeaway
At level 60:

| Class | Str → AP | Agi → AP | Agi → RAP |
|---|---|---|---|
| Warrior, Paladin, Shaman, Druid | 2 | — | — |
| Rogue | 1 | 1 | — |
| Hunter | 1 | 1 | 2 |
| Priest, Mage, Warlock | 1 | — | — |

Universal conversions: Armor 2 per Agi, Mana 15 per Int, Health 15 per Stamina above 20 (the 2026-12-01 change). Dodge per Agi equals crit per Agi, doubled for Rogue and Hunter. Talents add more conversions (section 6).

### Cited Findings
- Crit per Agility at 60 (% per point), "from PlayerExpectedStat":

  | Warrior | Paladin | Hunter | Rogue | Priest | Shaman | Mage | Warlock | Druid |
  |---|---|---|---|---|---|---|---|---|
  | 0.0500 | 0.0506 | 0.0189 | 0.0345 | 0.0500 | 0.0508 | 0.0514 | 0.0500 | 0.0500 |

  Source: [base_stats_auto_gen.go](https://github.com/wowsims/forever/blob/master/sim/core/base_stats_auto_gen.go); [base_stats.go](https://github.com/wowsims/forever/blob/master/sim/core/base_stats.go)
- Spell crit per Intellect at 60 (% per point); Warrior and Rogue have 0:

  | Paladin | Hunter | Priest | Shaman | Mage | Warlock | Druid |
  |---|---|---|---|---|---|---|
  | 0.0167 | 0.0165 | 0.0168 | 0.0169 | 0.0168 | 0.0165 | 0.0167 |

  Source: [base_stats_auto_gen.go](https://github.com/wowsims/forever/blob/master/sim/core/base_stats_auto_gen.go)
- Dodge per Agility equals crit per Agility, "which rogues and hunters get twice over". — [base_stats.go](https://github.com/wowsims/forever/blob/master/sim/core/base_stats.go)
- AP sources in the class files:
  - Warrior, Paladin, Shaman, Druid: Str→AP 2. Bisbeard adds +1 AP per Agi in Cat Form.
  - Rogue: Str→AP 1, Agi→AP 1.
  - Hunter: Str→AP 1, Agi→AP 1, Agi→RAP 2.
  - Priest, Mage, Warlock: Str→AP 1.
  - Sources: [warrior.go](https://github.com/wowsims/forever/blob/master/sim/warrior/warrior.go), [paladin.go](https://github.com/wowsims/forever/blob/master/sim/paladin/paladin.go), [shaman.go](https://github.com/wowsims/forever/blob/master/sim/shaman/shaman.go), [druid.go](https://github.com/wowsims/forever/blob/master/sim/druid/druid.go), [rogue.go](https://github.com/wowsims/forever/blob/master/sim/rogue/rogue.go), [hunter.go](https://github.com/wowsims/forever/blob/master/sim/hunter/hunter.go), [priest.go](https://github.com/wowsims/forever/blob/master/sim/priest/priest.go), [mage.go](https://github.com/wowsims/forever/blob/master/sim/mage/mage.go), [warlock.go](https://github.com/wowsims/forever/blob/master/sim/warlock/warlock.go)
- Universal conversions:
  - Agi→Armor 2 and Stamina→Health 15 beyond 20. — [character.go](https://github.com/wowsims/forever/blob/master/sim/core/character.go)
  - Int→Mana 15. — [mana.go](https://github.com/wowsims/forever/blob/master/sim/core/mana.go)
  - 14 AP = 1 weapon DPS (`DefaultAttackPowerPerDPS`). — [constants.go](https://github.com/wowsims/forever/blob/master/sim/core/constants.go)
  - Block value = floor(Str/20). — [Bisbeard](https://forever.bisbeard.com/guides/stat-caps-and-weights)
- Boss armor: 3,731 at level 63 and 3,566 at level 60. — [base_stats_auto_gen.go](https://github.com/wowsims/forever/blob/master/sim/core/base_stats_auto_gen.go)

### Inferences
- Apart from 15 HP per Stamina, the base conversions look like vanilla level-60 values (e.g. Rogue 1/29 Agi, Hunter 1/53 Agi). Vanilla researchers should confirm.

### Gaps
- No primary Blizzard source lists the per-class conversions.
- Not extracted: per-class base mana and health.

## 6. Talents (added at coordinator request): Forever talent changes, stat-converting talents, and how an addon reads learned talents

### Takeaway
Forever **rebuilt the talent trees** as Trait trees: 468 nodes vs Classic Era's 432 talents, about 118 new, about 66–86 Classic talents gone, and a new 16-point milestone per tree. Several talents convert one stat into another or scale a stat by a percent. The user's example is the new **Hunter "Careful Aim"**: 5 ranks, +20% of Intellect as Attack Power per rank, 100% at 5/5, which the sim applies to both melee and ranged AP.

In the Forever client (game type `camelot`), talents are read with **`C_SpecializationInfo` + `C_Traits`**, not the old tab/index API:
1. Get the config ID: `C_SpecializationInfo.GetCombatConfigIDForSpecGroup(C_SpecializationInfo.GetActiveSpecGroup())`.
2. Walk `C_Traits.GetConfigInfo` → `GetTreeNodes` → `GetNodeInfo` (`activeRank`) → `GetEntryInfo` → `GetDefinitionInfo` (`spellID`).
3. Re-scan on `TRAIT_CONFIG_UPDATED`, `PLAYER_TALENT_UPDATE`, `ACTIVE_TALENT_GROUP_CHANGED` and `CHARACTER_POINTS_CHANGED`.

The legacy global `GetTalentInfo(tab, index)` exists only as a deprecated Lua wrapper. That wrapper's addon is not flagged to load for `camelot`, so it is probably unavailable.

### Cited Findings

**Talent tree changes**
- wowforeverguides (published 2026-11-08, updated 2026-12-24):
  - 468 talent nodes across 27 trees (build 1.60.1.70862) vs 432 Classic Era talents (build 1.15.9.70576).
  - 118 new nodes, 82 Classic talents with no node, 33 Classic spells reused under new names.
  - Data comes from Forever's client **Trait tables** (TraitNode, TraitCond and others via Wago Tools), Blizzard's 2026-11-02 beta notes and 2026-11-25 hotfixes.
  - The page "does not compare the numbers inside a talent".
  - Source: [wowforeverguides: talent changes](https://wowforeverguides.com/talents/changes)
- MetaBot (updated 2026-12-22) counts 118 new talents and 66 Classic talents removed; trees were "rebuilt". It keeps 3 trees and 51 points at 60. It compared the Forever and Classic Era clients. — [MetaBot class changes vs Classic](https://metabot.gg/en/wow-forever/guides/class-changes-vs-classic)
- Other counts (search summaries, not fetched; roughly 3–52 days old):
  - 122 new / 269 changed / 86 gone, and 119 new / 276 changed / 83 gone.
  - A new 16-point milestone talent in every tree, alongside the 11/21/31 ones.
  - Consecration and Blessing of Kings are now baseline.
  - New talents named: Spearing Strike (Warrior); Sniper Shot and Strider Kick (Hunter); Death Mark and Boot Knife (Rogue); Devouring Contagion and Early Demise (Shadow Priest).
  - Sources: [outputlag](https://outputlag.com/guides/wow-forever-talent-changes/), [wowforevertalents](https://wowforevertalents.com/talent-changes/), [talentsforever](https://talentsforever.com/talent-changes), [wowhandbook changes](https://wowhandbook.com/changes/classes-and-talents/)

**Stat-converting or stat-scaling talents in Forever**
These are registered as talents in the WoWSims Forever class protos (`proto/<class>.proto`). Spell IDs come from `sim/<class>/spell_data_auto_gen.go`. Rank text comes from the sim's tooltip DB [assets/database/tooltips.json](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json). A spell ID above 1,000,000 marks a Forever- or SoD-era spell.

Stat conversions:

| Class | Talent (spell ID, ranks) | Rank 1 effect | Max effect | Notes |
|---|---|---|---|---|
| Hunter | **Careful Aim** (1223984, 5) | +20% of Int as AP | +100% of Int | The sim applies it to AP and RAP (`AddStatDependency(Intellect, AttackPower/RangedAttackPower, …)`), which explains Int weights of 0.44–0.81 in hunter presets. Not a vanilla 1.12 talent; new spell ID. — [talents_marksmanship.go](https://github.com/wowsims/forever/blob/master/sim/hunter/talents_marksmanship.go) |
| Priest | **Spiritual Guidance** (14901, 5) | healing +5% of Spirit, spell damage +1% | healing +25% of Spirit, damage +8% | Sim converts Spirit → SpellDamage and HealingPower. The tooltip says 14901 "excludes Shadowform", unverified. — [talents_holy.go](https://github.com/wowsims/forever/blob/master/sim/priest/talents_holy.go) |
| Shaman | **Mental Dexterity** (415140, 3) | AP = 33% of Int | 100% of Int | Spell ID is SoD's rune ID; in Forever it is a talent. |
| Shaman | **Mental Quickness** (30812, 2) | spell damage and healing +15% of Int | +30% of Int | |
| Paladin | **Champion of the Light** (1311084, 5) | spell damage +12% of Int | +60% of Int | Also cuts Hammer of Wrath cast time. Tooltip summary says "100% of your Intellect" at max; conflict noted. |
| Druid | **Natural Instinct** (1223242, 2) | | spell healing +25% of Int | Also +20% melee crit damage at max. |
| Mage | **Arcane Resilience** (28574, 3) | Armor +25% of Int | +75% of Int | |

Percent stat scaling:

| Class | Talent (spell ID, ranks) | Effect at max | Notes |
|---|---|---|---|
| Druid | **Heart of the Wild** (17003, 5) | +10% Int; Bear/Dire Bear +20% Sta; Cat +10% Str | The sim attaches the Str/Sta parts to the form auras. — [talents_restoration.go](https://github.com/wowsims/forever/blob/master/sim/druid/talents_restoration.go) |
| Druid | **Living Spirit** (1309631, 3) | +15% Spirit | 5% per rank |
| Priest | **Mental Strength** (18551, 5) | +10% Int | 2% per rank. The tooltip summary says 15%; conflict noted. — [talents_discipline.go](https://github.com/wowsims/forever/blob/master/sim/priest/talents_discipline.go) |
| Paladin | **Divine Intellect** (20257, 5) | +10% Int | |
| Paladin | **Divine Strength** (20262, 5) | +10% Str | |
| Paladin | **Toughness** (20143, 5) | +10% armor from items | |
| Shaman | **Ancestral Knowledge** (17485, 5) | +10% Int | |
| Shaman | **Toughness** (16252, 5) | +10% Sta | |
| Mage | **Arcane Mind** (11232, 5) | +10% Int | Also +100% Arcane crit damage bonus |
| Hunter | **Lightning Reflexes** (19168, 5) | +15% Agi | |
| Rogue | **Lightning Reflexes** (13712, 5) | +5% dodge | |
| Warlock | **Demonic Embrace** (18697, 5) | +15% Sta | |

Expertise:
- **Rogue Weapon Expertise** (30919, 2 ranks): "Reduces the chance for your attacks to be Dodged or Parried by 1%/2%". The sim adds a flat ExpertisePercent. This is a TBC-era spell ID now in Forever. — [talents_combat.go](https://github.com/wowsims/forever/blob/master/sim/rogue/talents_combat.go)

**Reading talents in the Forever client** (wow-ui-source `forever` branch, "1.60.1 (71619)", 2026-12-22)
- **Forever's talent frame uses Trait configs.** The `Camelot` talent frame overrides the shared Trait-tree `ClassTalentsFrame`. It gets its config with `C_SpecializationInfo.GetCombatConfigIDForSpecGroup(self:GetActiveTab())`, where the tab is primary or secondary from `C_SpecializationInfo.GetActiveSpecGroup()`. It also calls `C_Traits.GetGroupDisplayInfoByTreeID`, `C_Traits.GetGroupCurrencyInfo` and `C_SpecializationInfo.SetActiveSpecGroup`. Dual spec is supported (`GetNumSpecGroups() > 1`). — [Camelot/ClassTalents/Blizzard_ClassTalentsFrame.lua](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_PlayerSpells/Camelot/ClassTalents/Blizzard_ClassTalentsFrame.lua); [Blizzard_PlayerSpells.toc](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_PlayerSpells/Blizzard_PlayerSpells.toc), which loads `[Game]/ClassTalents/...` with `[AllowLoadGameType camelot]`
- **Documented `C_Traits` functions** in the Forever build: `GetConfigInfo`, `GetTreeNodes`, `GetNodeInfo`, `GetEntryInfo`, `GetDefinitionInfo`, `GetConfigIDByTreeID`, `GetConfigIDBySystemID`, `GetTreeInfo`, `GetTreeCurrencyInfo`, `GetNodeCost`, `GetSubTreeInfo`, `GetTreeHash`, `GetGroupDisplayInfoByTreeID`. Return structures:
  - `TraitConfigInfo` = {ID, type, name, **treeIDs**, usesSharedActionBars}
  - `TraitNodeInfo` includes {ID, entryIDs, entryIDsWithCommittedRanks, **ranksPurchased**, **activeRank**, currentRank, **activeEntry** = {entryID, rank}, maxRanks, isAvailable, isVisible, type, groupIDs, subTreeID, …}
  - `TraitEntryInfo` = {**definitionID**, subTreeID, type, maxRanks, isAvailable, isDisplayError, conditionIDs}
  - `TraitDefinitionInfo` = {**spellID**, overrideName, overrideSubtext, overrideDescription, overrideIcon, overriddenSpellID, subType}
  - Source: [SharedTraitsDocumentation.lua](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_APIDocumentationGenerated/SharedTraitsDocumentation.lua)
- **`C_ClassTalents`** is documented, including `GetActiveConfigID()` → activeConfigID (nilable), `CanChangeTalents`, `CommitConfig`, `GetConfigIDsBySpecID` and hero-talent functions. — [ClassTalentsDocumentation.lua](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_APIDocumentationGenerated/ClassTalentsDocumentation.lua). The Camelot frame itself uses `C_SpecializationInfo.GetCombatConfigIDForSpecGroup` instead.
- **`C_SpecializationInfo`** documents `GetActiveSpecGroup(isInspect, isPet)` → groupIndex, `GetCombatConfigIDForSpecGroup(groupIndex)` → configID (nilable), `GetSpecialization`, `GetSpecializationInfo`, and **`GetTalentInfo(query)`**:
  - Query `TalentInfoQuery` = {specializationIndex, talentIndex, tier, column, groupIndex, isInspect, isPet, target}.
  - Result `TalentInfoResult` = {talentID, name, icon, tier, column, selected, available, spellID, known, grantedByAura, **rank**, **maxRank**, meetsPrereq, previewRank, …}.
  - Source: [SpecializationInfoDocumentation.lua](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua)
- **Legacy globals are only deprecated wrappers.** `GetTalentTabInfo`, `GetTalentInfo(tabIndex, talentIndex, isInspect, isPet, groupIndex)` ("Use C_SpecializationInfo.GetTalentInfo instead") and `GetActiveTalentGroup` are defined in `Blizzard_DeprecatedSpecialization/Deprecated_Specialization_Vanilla.lua`. That addon's TOC says `## AllowLoadGameType: classic, standard`, and `camelot` is not listed. Other TOCs list `standard, camelot` separately, so `standard` does not appear to include `camelot`. No `GetNumTalentTabs` definition was found in those wrappers. — [Deprecated_Specialization_Vanilla.lua](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization_Vanilla.lua); [Blizzard_DeprecatedSpecialization TOC](https://github.com/Gethe/wow-ui-source/tree/forever/Interface/AddOns/Blizzard_DeprecatedSpecialization)
- **Events documented in the Forever build:**

  | Event | Payload | Documented in |
  |---|---|---|
  | `PLAYER_TALENT_UPDATE` | none | SpecializationInfo |
  | `ACTIVE_TALENT_GROUP_CHANGED` | curr, prev | SpecializationInfo |
  | `TRAIT_CONFIG_UPDATED` | configID | SharedTraits |
  | `CHARACTER_POINTS_CHANGED` | change | PaperDollInfo |

  The shared talent frame also listens to `TRAIT_NODE_CHANGED`, `TRAIT_TREE_CURRENCY_INFO_UPDATED` and `ACTIVE_COMBAT_CONFIG_CHANGED`. — [SpecializationInfoDocumentation.lua](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua), [SharedTraitsDocumentation.lua](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_APIDocumentationGenerated/SharedTraitsDocumentation.lua), [PaperDollInfoDocumentation.lua](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_APIDocumentationGenerated/PaperDollInfoDocumentation.lua), [Blizzard_SharedTalentFrame.lua](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_SharedTalentUI/Blizzard_SharedTalentFrame.lua)

### Inferences
- **Suggested addon approach** (built from the documented APIs; not tested in game):
  ```lua
  local configID = C_SpecializationInfo.GetCombatConfigIDForSpecGroup(C_SpecializationInfo.GetActiveSpecGroup())
    or (C_ClassTalents and C_ClassTalents.GetActiveConfigID())
  for _, treeID in ipairs(C_Traits.GetConfigInfo(configID).treeIDs) do
    for _, nodeID in ipairs(C_Traits.GetTreeNodes(treeID)) do
      local n = C_Traits.GetNodeInfo(configID, nodeID)
      if n.activeRank > 0 and n.activeEntry then
        local e = C_Traits.GetEntryInfo(configID, n.activeEntry.entryID)
        local d = C_Traits.GetDefinitionInfo(e.definitionID)
        -- d.spellID identifies the talent; n.activeRank is its rank
      end
    end
  end
  ```
  Then map the spell ID or name to a stat modifier, e.g. Careful Aim → AP += 0.2 × rank × Int. Re-scan on the events above.
- **Fallbacks:** `C_SpecializationInfo.GetTalentInfo({specializationIndex = tab, talentIndex = i})` → rank, maxRank, spellID, if it works on `camelot`. Or check known talent spell IDs with `IsPlayerSpell` / `IsSpellKnown`. Talent ranks may map to the definition's spell rather than per-rank spell IDs, so match by name or definition spell ID plus `activeRank`.
- **Weights must be talent-conditional.** For example, a hunter without Careful Aim values Int near 0 for damage; WoWSims hunter presets assume talents that give Int about 0.44–0.81 of Agi. Likewise Spiritual Guidance raises Spirit for Holy Priests; Mental Dexterity and Mental Quickness make Int valuable for Enhancement Shaman (WoWSims Enh Int 2.21 vs Agi 1.54); and Champion of the Light, Natural Instinct and Arcane Resilience add Int-based conversions.

### Gaps
- Not tested in game: whether `GetTalentInfo` and `GetNumTalentTabs` exist as natives in the 1.60.1 client, and whether `C_SpecializationInfo.GetTalentInfo` returns data on `camelot`.
- Not checked: whether `C_Traits.GetNodeInfo` works without the talent UI loaded, and whether `GetConfigInfo` needs `IsInitialized()` first.
- The tooltip DB that supplied the rank values mixes Forever and SoD spell data. Two max-rank conflicts were seen (Mental Strength 10% vs 15%, Champion of the Light 60% vs 100%). Verify in game or via Wago Tools spell data for build 1.60.1.
- No complete list of every Forever talent that affects stats was produced. The list above covers the talents the sim registers whose text matched stat-conversion or percent-stat wording. Hit and crit percent talents (e.g. Surefooted, Precision, Devastation) were not enumerated.
- Baseline-ability changes (e.g. Consecration and Blessing of Kings now baseline) come from a search snippet only.
