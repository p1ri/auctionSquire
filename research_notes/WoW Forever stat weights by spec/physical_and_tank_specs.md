# WoW Forever stat weights: physical DPS and tank specs (level 60)

Scope: Warrior (Arms, Fury, Protection), Rogue (Assassination, Combat, Subtlety), Hunter (BM, MM, Survival, melee/weave), Enhancement Shaman (plus Forever's "Enhancement Tank"), Retribution Paladin, Protection Paladin, Feral Druid (Cat, Bear). Section 6 covers talents that change what a stat is worth.

**Version labels:**
- **[Forever 1.60.1]** marks a WoW Forever-specific source, given with the date of its data.
- **[Classic Era]** marks Wowhead Classic tooltip data.
- Forever-specific sim data exists for every spec in scope, so no Season of Discovery numbers are used.

**Units in the "normalized" columns:**
- Physical DPS: **1 AP = 1.0** (Hunters: **1 RAP = 1.0**). Hit, crit, haste and expertise are **per 1%**.
- Tanks: **1 Stamina = 1.0**. Hit, crit, dodge, parry, block chance and expertise are **per 1%**. Defense is per point of defense skill.

**Ratings versus percentages.** WoWSims Forever stores weights **per point of internal rating**. Its conversions to 1% are: 10 hit, 14 crit, 10 haste, 10 expertise, 12 dodge, 15 parry and 5 block rating. Defense is 1 rating per defense point ([wowsims/forever base_stats_auto_gen.go](https://github.com/wowsims/forever/blob/master/sim/core/base_stats_auto_gen.go)).

Forever gear shows hit, crit, dodge and block as **percentages**, not ratings ([Warcraft Tavern Forever stats guide](https://www.warcrafttavern.com/forever/guides/stats/)). Pawn on Forever reads them per 1% ([pawn-forever generate_weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/tools/generate_weights.lua)).

**An addon that reads "+1% hit" from a tooltip must use the per-1% value.** That is the sim's raw value × 10 for hit, haste and expertise, × 14 for crit, × 12 for dodge, × 15 for parry, and × 5 for block.

---

## 1. Per-spec stat weights (sourced, raw and normalized)

### Takeaway
The best source for every spec here is the **WoWSims Forever simulator** (github.com/wowsims/forever, master @3081201, 2026-12-27). It has measured EP presets for all of them except Protection Paladin and Enhancement Tank. For those two, the only numbers come from GearQuest Forever (through the Pawn Forever addon) and from Timesaver.gg. Timesaver.gg's level-60 tables are a second, simpler Forever source, but its hit, crit and weapon-DPS values are **identical across specs** (47 / 27 / 14 AP), which suggests a template rather than per-spec sims.

### Cited Findings

#### Sources and their provenance
- WoWSims Forever describes itself as "World of Warcraft Forever simulations". Its last push was 2026-12-27, and the commit read here is 3081201 (committed 2026-12-27T20:36Z). The EP presets live in `ui/specs/<class>/<spec>/presets.ts` and `ui/specs/druid/feral_ep.ts` — [wowsims/forever](https://github.com/wowsims/forever)
- **Pawn Forever** is "Pawn Companion (Forever Weights)", v1.4.2, game version 1.60.1, Dec 9 2026, MIT. Its scales come from **GearQuest Forever by Henrik8210**, with WoWSims Forever combat stats laid on top. Tanks keep GearQuest's survival stats (Stamina, armor, defense, dodge, parry, block). Only their threat stats come from the sim — [CurseForge project 1792442](https://www.curseforge.com/projects/1792442); [pawn-forever generate_weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/tools/generate_weights.lua)
- Pawn Forever copied its sim values from wowsims/forever **commit 9d41fb0 (2026-12-08)**. The sim has since changed the Hunter Turret, Retribution and Protection Warrior presets (details below). The Pawn Forever changelog for 1.4.0 (2026-11-30) says: "Weights are now tuned for raiding." — [pawn-forever tools/sim_weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/tools/sim_weights.lua); [pawn-forever CHANGELOG.md](https://github.com/turlockmike/pawn-forever/blob/HEAD/CHANGELOG.md)
- Timesaver.gg's Forever "stats" pages give level-60 weights in AP, RAP or Spell Power equivalents. The weights are "dated 2026-12-01" for patch 1.60.1, and the pages were "verified after hotfixes" on 5–17 Dec 2026. The page says the "Displayed weights are rounded" and that "Generic weights assume an average gear set". It calls the level-60 priority provisional because "the beta stopped at level 30" — [Timesaver Fury stats](https://timesaver.gg/guides/wow-forever/warrior/fury/stats)
- Blizzard has not published per-stat formulas for Forever, so guides take them from Classic — [Destructoid (search snippet)](https://www.destructoid.com/how-to-tell-if-your-wow-forever-gear-is-an-upgrade/)
- Icy Veins' Forever pages give stat **priorities**, not numeric weights. The Fury page calls its priority "a starting point rather than a set of fixed stat weights" — [Icy Veins Forever Fury (search snippet)](https://www.icy-veins.com/wow-forever/fury-warrior-melee-dps-pve-stat-priority)
- Conquest Capped says "community stat weights" put 1 weapon DPS at about 8 Strength (≈16 AP) for Arms. It gives no further detail — [Conquest Capped (search snippet)](https://conquestcapped.com/guides/wow-forever/wow-forever-arms-warrior-stat-priority/)

#### Warrior - Arms [Forever 1.60.1, wowsims master 2026-12-27]
Source: [wowsims/forever ui/specs/warrior/dps/presets.ts](https://github.com/wowsims/forever/blob/master/ui/specs/warrior/dps/presets.ts). Raw values are already in AP units (AP = 1).

| Stat | Pre-BiS raw (per rating pt) | Pre-BiS normalized (AP=1, per 1%) | BiS raw | BiS normalized |
|---|---|---|---|---|
| Strength | 2.2 | 2.2 | 2.2 | 2.2 |
| Agility | 1.76 | 1.76 | 1.92 | 1.92 |
| Attack Power | 1 | 1 | 1 | 1 |
| Hit | 5.03 | **50.3 per 1%** (value below the 8% cap) | 4.88 | 48.8 |
| Crit | 2.32 | **32.5 per 1%** | 2.54 | 35.6 |
| Haste | 1.29 | 12.9 per 1% | 1.32 | 13.2 |
| Expertise | 1.57 | 15.7 per 1% | 1.78 | 17.8 |
| Armor penetration | 0.46 | 0.46 | 0.5 | 0.5 |
| Main-hand weapon DPS | 16.71 | 16.7 | 17.24 | 17.2 |

- Pawn Forever marks the Arms sim's hit as `capped = "below"`, meaning hit was measured below the 8% cap — [pawn-forever sim_weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/tools/sim_weights.lua)
- Pawn Forever Arms, in Pawn units (Strength = 1): Agility 0.8, Ap 0.4545, Hit 11.43 per 1%, Crit 14.76 per 1%, Expertise 7.14, Haste 5.86, ArmorPen 0.209, MeleeDps 7.60, Stamina 0.25, Armor 0.02, Dodge 0.72 per 1%, Parry 0.9 per 1%, Defense 0.05. Its hit converts to 25.2 AP per 1%, half the sim's 50.3 — [pawn-forever Weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/Pawn_Forever/Weights.lua)
- Timesaver's Arms page lists the same 47 / 27 values as Fury (hit up to the 8% cap / crit), and calls the priority provisional, "worked out from level 30 testing" — [Timesaver Arms stats (search snippet)](https://timesaver.gg/guides/wow-forever/warrior/arms/stats)

#### Warrior - Fury (dual wield) [Forever 1.60.1]
Sources:
- [wowsims/forever warrior/dps/presets.ts](https://github.com/wowsims/forever/blob/master/ui/specs/warrior/dps/presets.ts): "Measured on Pre-BiS Fury gear with Gauntlets of Heroism, Titanic Leggings and Hand of Justice"
- [Timesaver Fury stats](https://timesaver.gg/guides/wow-forever/warrior/fury/stats): AP equivalents dated 2026-12-01

| Stat | Sim Pre-BiS raw | Sim Pre-BiS normalized | Sim BiS raw | Sim BiS normalized | Timesaver (AP-eq.) |
|---|---|---|---|---|---|
| Strength | 2.2 | 2.2 | 2.2 | 2.2 | 2 |
| Agility | 1.7 | 1.7 | 1.49 | 1.49 | 1.3 |
| Attack Power | 1 | 1 | 1 | 1 | 1 |
| Hit | 1.69 | **16.9 per 1%** | 2.41 | 24.1 per 1% | **47** (up to the 8% cap) |
| Crit | 2.26 | **31.6 per 1%** | 1.98 | 27.7 per 1% | 27 |
| Haste | 1.76 | 17.6 per 1% | 2.11 | 21.1 per 1% | - |
| Expertise | 2.35 | 23.5 per 1% | 2.62 | 26.2 per 1% | - |
| Armor penetration | 0.39 | 0.39 | 0.44 | 0.44 | - |
| MH weapon DPS | 12.59 | 12.6 | 10.52 | 10.5 | 14 |
| OH weapon DPS | 2.66 | 2.66 | 4.2 | 4.2 | 8.8 |
| Stamina | - | - | - | - | 0.25 |
| Armor | - | - | - | - | 0.01 |

- The Fury preset has no `capped` flag in Pawn Forever, unlike Arms, Enhancement, Ret and the hunters. So its hit weight is the value at the set's own hit level, not a below-cap value — [pawn-forever sim_weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/tools/sim_weights.lua)
- A commented-out **Fury 2H** preset reads, pre-BiS / BiS: Str 2.2, Agi 1.94 / 1.87, Hit 5.17 / 0.13, Crit 2.55 / 2.51, Haste 2.06 / 2.09, Expertise 2.26 / 1.65, ArP 0.46 / 0.47, MH DPS 13.89 / 14.05 — [wowsims/forever warrior/dps/presets.ts](https://github.com/wowsims/forever/blob/master/ui/specs/warrior/dps/presets.ts)
- Pawn Forever Fury (Strength = 1): Agi 0.7727, Ap 0.4545, Hit 7.68 per 1%, Crit 14.38, Expertise 10.68, Haste 8, MeleeDps 3.47 (average of MH and OH), Stamina 0.25 — [pawn-forever Weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/Pawn_Forever/Weights.lua)

#### Warrior - Protection [Forever 1.60.1]
Source: [wowsims/forever warrior/protection/presets.ts](https://github.com/wowsims/forever/blob/master/ui/specs/warrior/protection/presets.ts). Values are in the sim's threat/TMI-blended units; its BiS sets are "ranked on DPS against TMI on Onyxia". Normalized to Stamina = 1 (raw ÷ 1.15):

| Stat | Pre-BiS Balanced raw | → Sta=1 | Pre-BiS Offensive raw | → Sta=1 | BiS Balanced raw | → Sta=1 | BiS Offensive raw | → Sta=1 |
|---|---|---|---|---|---|---|---|---|
| Stamina | 1.15 | 1 | 1.15 | 1 | 1.15 | 1 | 1.15 | 1 |
| Strength | 0.62 | 0.539 | 0.62 | 0.539 | 0.63 | 0.548 | 0.64 | 0.557 |
| Agility | 0.56 | 0.487 | 0.6 | 0.522 | 0.66 | 0.574 | 0.74 | 0.643 |
| Attack Power | 0.27 | 0.235 | 0.27 | 0.235 | 0.27 | 0.235 | 0.27 | 0.235 |
| Hit | 0.04 | 0.35 per 1% | 0.07 | 0.61 | 0.68 | 5.91 | 0.02 | 0.17 |
| Crit | 0.44 | 5.36 per 1% | 0.44 | 5.36 | 0.49 | 5.97 | 0.47 | 5.72 |
| Haste | 0.27 | 2.35 per 1% | 0.27 | 2.35 | 0.28 | 2.43 | 0.33 | 2.87 |
| Expertise | 2.16 | 18.8 per 1% | 3.55 | 30.9 | 0.79 | 6.87 | 0.95 | 8.26 |
| Defense (per point) | 0.32 | 0.278 | 0.54 | 0.47 | 0.5 | 0.435 | 0.61 | 0.53 |
| Block chance | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Block value | 0.74 | 0.643 | 0.78 | 0.678 | 0.95 | 0.826 | 1.1 | 0.957 |
| Dodge | 0.09 | 0.94 per 1% | 0.11 | 1.15 | 0.2 | 2.09 | 0.28 | 2.92 |
| Parry | 0.11 | 1.43 per 1% | 0.17 | 2.22 | 0.22 | 2.87 | 0.27 | 3.52 |
| Armor | 0.07 | 0.061 | 0.09 | 0.078 | 0.08 | 0.070 | 0.1 | 0.087 |
| HP5 | 0.07 | 0.061 | - | - | 0.07 | 0.061 | 0.07 | 0.061 |
| Armor pen. | 0.11 | 0.096 | 0.11 | 0.096 | 0.12 | 0.104 | 0.12 | 0.104 |
| MH weapon DPS | 1.39 | 1.21 | 1.41 | 1.23 | 1.32 | 1.15 | 1.35 | 1.17 |

- The sim notes: "The Balanced set sits at 7.3% hit, under the 8% cap. Hit is its value below it." That is why the BiS Balanced hit (0.68) is far above the other sets' (0.02–0.07) — [wowsims/forever warrior/protection/presets.ts](https://github.com/wowsims/forever/blob/master/ui/specs/warrior/protection/presets.ts)
- Pawn Forever Prot Warrior (GearQuest survival plus sim threat), raw / Sta = 1 (÷ 0.9):
  - Core and threat stats: Stamina 0.9 / 1; Strength 0.493 / 0.548; Agility 0.4539 / 0.504; Ap 0.2113 / 0.235; Crit 4.71 / 5.23; Hit 4.71 / 5.23; Expertise 16.12 / 17.9; Haste 2.03 / 2.26; MeleeDps 1.08 / 1.2.
  - Survival stats: Armor 0.06 / 0.067; BlockRating (per 1%) 0.6 / 0.667; BlockValue 0.7 / 0.778; Defense 0.85 / 0.944; Dodge 7.8 / 8.67 per 1%; Parry 9 / 10.0 per 1%.
  - [pawn-forever Weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/Pawn_Forever/Weights.lua)
- Pawn Forever sets "Hit equals crit for Protection Warriors" because the sim measured hit past the cap. It dropped GearQuest 1.4.4's Prot crit (42) and hit (25) weights as "about 10x the sim's" — [pawn-forever CHANGELOG.md](https://github.com/turlockmike/pawn-forever/blob/HEAD/CHANGELOG.md)
- **The sources disagree sharply on avoidance.** The sim's TMI/threat EP rates 1% dodge at about 0.9–2.9 Stamina, and block chance at 0. GearQuest rates 1% dodge at 8.7 Stamina and 1% parry at 10 Stamina — same two sources as above.

#### Rogue - Assassination, Combat, Subtlety [Forever 1.60.1]
Source: [wowsims/forever rogue/dps/presets.ts](https://github.com/wowsims/forever/blob/master/ui/specs/rogue/dps/presets.ts). Raw values are in AP units, and each preset also lists Stamina 0.01.

| Stat | Assassination raw → per 1% | Combat (Sinister Strike) | Combat (Daggers) | Subtlety |
|---|---|---|---|---|
| Agility | 2.06 | 1.96 | 1.95 | 1.93 |
| Strength | 1.1 | 1.1 | 1.1 | 1.1 |
| Attack Power | 1 | 1 | 1 | 1 |
| Hit | 2.8 → **28.0** | 2.42 → **24.2** | 2.35 → 23.5 | 2.12 → 21.2 |
| Crit | 2.02 → **28.3** | 1.7 → **23.8** | 1.68 → 23.5 | 1.63 → 22.8 |
| Haste | 1.93 → 19.3 | 1.72 → 17.2 | 1.7 → 17.0 | 1.43 → 14.3 |
| Expertise | 2.77 → 27.7 | 2.55 → 25.5 | 2.21 → 22.1 | 2.42 → 24.2 |
| Armor pen. | 0.4 | 0.41 | 0.43 | 0.33 |
| Spell penetration (poisons) | 0.65 | 0.19 | 0.21 | 0.16 |
| "Physical damage" stat | 10.55 | 7.97 | 9.9 | 6.83 |
| MH weapon DPS | 8.44 | 10.57 | 10.18 | 10.47 |
| OH weapon DPS | 4.16 | 2.93 | 2.97 | 2.27 |

- Timesaver Combat Rogue (AP-eq., 2026-12-01): 1% hit (up to the 8% cap) 47; 1% crit 27; MH DPS 14; OH DPS 7; Agility 1.9; Strength 1; AP 1; Stamina 0.25; Armor 0.01 — [Timesaver Combat stats](https://timesaver.gg/guides/wow-forever/rogue/combat/stats)
- Pawn Forever, in Agility = 1 units:
  - Combat: Ap 0.5102, Str 0.5612, Hit 12.35 per 1%, Crit 12.14, Expertise 13.01, Haste 8.78, MeleeDps 3.44, ArmorPen 0.209, Stamina 0.1, Dodge 1.2.
  - Assassination: Hit 13.59, Crit 13.73, MeleeDps 3.06.
  - Subtlety: Hit 10.98, Crit 11.82, MeleeDps 3.30.
  - [pawn-forever Weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/Pawn_Forever/Weights.lua)

#### Hunter - BM / MM ("Turret"), Survival, melee and weave [Forever 1.60.1]
Source: [wowsims/forever hunter/dps/presets.ts](https://github.com/wowsims/forever/blob/master/ui/specs/hunter/dps/presets.ts). The sim measures hunters **in Agility (Agi = 1)**: "Measured in Agility on each playstyle's Pre-BiS set and build (MM for the turret)". The table re-normalizes to RAP = 1 for Turret and AP = 1 for Melee.

| Stat | Turret raw (Agi=1) | Turret → RAP=1, per 1% | SV Melee raw | SV Melee → AP=1, per 1% | SV Weave raw (Agi=1) |
|---|---|---|---|---|---|
| Agility | 1 | 2.94 | 1 | 2.94 | 1 |
| Strength | - | - | 0.38 | 1.12 | 0.22 |
| Intellect | 0.81 | 2.38 | 0.69 | 2.03 | 0.44 |
| Spirit | 0.21 | 0.62 | - | - | 0.03 |
| Ranged AP | 0.34 | 1 | 0.14 | 0.41 | 0.19 |
| Melee AP | - | - | 0.34 | 1 | 0.2 |
| Hit | 1.32 | **38.8** | 2.32 | **68.2** | 1.43 |
| Crit | 0.87 | **35.8** | 1.13 | 46.5 | 0.83 |
| Haste | 0.84 | 24.7 | 1.14 | 33.5 | 0.52 |
| Expertise | - | - | 1.84 | 54.1 | 0.64 |
| Armor pen. | 0.12 | 0.35 | 0.15 | 0.44 | 0.14 |
| Ranged weapon DPS | 2.63 | 7.74 | 0.06 | 0.18 | 0.31 |
| Ranged average hit (pseudo) | 0.21 | 0.62 | 0.1 | 0.29 | 0.5 |
| Ranged attacks/sec (pseudo) | 120.86 | 355 | 113.12 | 333 | -264.77 |
| MH weapon DPS | - | - | 2.28 | 6.71 | - |
| MH average hit / MH speed (pseudo) | - | - | 0.72 / 22.43 | 2.12 / 66 | 0.61 / 60.9 |
| OH weapon DPS / OH speed (pseudo) | - | - | 1.11 / -60.4 | 3.26 / -178 | - |

- A "Turret (No Pet)" preset, used for SV, is the Turret preset with haste set to 0.68: "The SV build has no pet to take the haste rating" — [wowsims/forever hunter/dps/presets.ts](https://github.com/wowsims/forever/blob/master/ui/specs/hunter/dps/presets.ts)
- **Version drift:** Pawn Forever, at commit 9d41fb0 (2026-12-08), lists Turret haste 0.71 and rangedDps 3.29. Current master has haste 0.84 and RangedDps 2.63 — [pawn-forever sim_weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/tools/sim_weights.lua) vs [wowsims/forever master](https://github.com/wowsims/forever/blob/master/ui/specs/hunter/dps/presets.ts)
- Timesaver MM ("Worth in Ranged Attack Power", 2026-12-01): 1% hit (up to the 8% cap) 47; 1% crit 27; 1 ranged weapon DPS 14; Agility 2.5; Intellect 1.1; RAP 1; 1 melee weapon DPS 0.50; Stamina 0.30; Strength 0.20; melee AP 0.10; Spirit 0.10; Armor 0.01. The page calls the weapon DPS value "a scoring comparison, not a DPS prediction" — [Timesaver MM stats](https://timesaver.gg/guides/wow-forever/hunter/marksmanship/stats)
- Pawn Forever, in Agility = 1 units:
  - BM and MM: Rap 0.34, Ap 0.34, Hit 11.0 (BM) / 11.75 (MM) per 1%, Crit 12.18, Haste 7.1, RangedDps 3.29, Int 0.81, Mp5 0.66, Stamina 0.1, MeleeDps 0.05.
  - Survival: Str 0.38, Ap 0.34, Rap 0.14, Hit 11.6, Crit 15.82, Expertise 18.4, Haste 8.3, MeleeDps 2.79, RangedDps 0.23.
  - [pawn-forever Weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/Pawn_Forever/Weights.lua)

#### Shaman - Enhancement [Forever 1.60.1]
Source: [wowsims/forever shaman/enhancement/presets.ts](https://github.com/wowsims/forever/blob/master/ui/specs/shaman/enhancement/presets.ts) (pre-raid preset, AP units). The preset was "Measured over a three minute fight on a pre-raid set at the 8% melee hit cap, where more hit adds only spell hit, so hit is measured with 40 hit rating taken off, for its value below the cap."

| Stat | Raw | Normalized (AP=1, per 1%) |
|---|---|---|
| Strength | 2.2 | 2.2 |
| Agility | 1.54 | 1.54 |
| Intellect | 2.21 | 2.21 |
| Spirit | 0.28 | 0.28 |
| Attack Power | 1 | 1 |
| Hit | 7.7 | **77.0 per 1%** (below cap) |
| Crit | 2.91 | **40.7 per 1%** |
| Haste | 2.52 | 25.2 per 1% |
| Expertise | 5.02 | 50.2 per 1% |
| Armor pen. | 0.39 | 0.39 |
| Spell damage / Fire / Nature | 1.38 / 0.69 / 0.69 | same |
| Spell penetration | 3.09 | 3.09 |
| MH weapon DPS | 14.44 | 14.4 |

- Pawn Forever Enhancement (Strength 1.1, Agility 0.77): Ap 0.5, Hit 19.25 per 1% (the sim's value, halved), Crit 20.37, Expertise 25.1, Haste 12.6, MeleeDps 7.22, Int 1.105, SpellDamage 0.69, Stamina 0.15 — [pawn-forever Weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/Pawn_Forever/Weights.lua)
- **Enhancement Tank** is an extra Forever spec with no sim preset. Pawn Forever's GearQuest-based scale (Stamina = 1):
  - Stats: Str 0.45, Agi 0.5, Ap 0.22, Crit 4.9, Hit 3.75, Expertise 5.625, MeleeDps 4.
  - Survival: Armor 0.2, Block 0.75 per 1%, BlockValue 0.5, Defense 0.85, Dodge 7.8 per 1%, Parry 8.25 per 1%.
  - Caster: SpellDamage 0.45, Int 0.4, Mp5 0.35.
  - [pawn-forever Weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/Pawn_Forever/Weights.lua)

#### Paladin - Retribution [Forever 1.60.1]
Source: [wowsims/forever paladin/retribution/presets.ts](https://github.com/wowsims/forever/blob/master/ui/specs/paladin/retribution/presets.ts). Both presets were "simmed... on the P1 BiS gear set, with melee hit and expertise lowered to 1% under their 8% and 6.5% caps".

| Stat | Unsealed Wrath raw | → AP=1, per 1% | Holy Shock raw | → per 1% |
|---|---|---|---|---|
| Strength | 2.4 | 2.4 | 2.4 | 2.4 |
| Agility | 1.79 | 1.79 | 1.64 | 1.64 |
| Intellect | 1.11 | 1.11 | 0.97 | 0.97 |
| Spell damage / Holy damage | 1.46 / 1.46 | same | 1.76 / 1.76 | same |
| Spell penetration | 0.17 | 0.17 | 0.17 | 0.17 |
| Attack Power | 1 | 1 | 1 | 1 |
| Hit | 6.726 | **67.3** (below cap) | 5.958 | 59.6 |
| Crit | 2.458 | **34.4** | 2.457 | 34.4 |
| Haste | 2.067 | 20.7 | 1.603 | 16.0 |
| Expertise | 5.341 | 53.4 (below 6.5% cap) | 4.614 | 46.1 |
| Armor pen. | 0.25 | 0.25 | 0.24 | 0.24 |
| MH weapon DPS | 14.25 | 14.25 | 14.36 | 14.36 |
| MH weapon skill (per point) | 31.7 | 31.7 | 27.8 | 27.8 |
| Holy spell hit (per 1%) | 0.393 × 10 | 3.93 | 1.017 × 10 | 10.17 |
| Ranged hit (per 1%) | 0.189 × 10 | 1.89 | 0.131 × 10 | 1.31 |

- **Version drift:** Pawn Forever (9d41fb0, 2026-12-08) has older Unsealed Wrath values: Agi 1.91, Hit 7.76, Crit 2.74, Haste 3.53, Exp 5.45, SP 1.95, Int 1.48, MH DPS 14.14 — [pawn-forever sim_weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/tools/sim_weights.lua)

#### Paladin - Protection [Forever 1.60.1]
- **There is no sim EP.** The sim's protection paladin `presets.ts` defines gear, talents, an APL and encounters, but no EP weights. Pawn Forever lists Prot Paladin among specs with "no usable sim preset" — [wowsims/forever paladin/protection/presets.ts](https://github.com/wowsims/forever/blob/master/ui/specs/paladin/protection/presets.ts); [pawn-forever sim_weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/tools/sim_weights.lua)
- Timesaver Prot Paladin ("Worth in Spell Power", 2026-12-01, re-verified 17 Dec 2026), raw / normalized to Stamina = 1 (÷ 2):
  - Hit and crit: 1% melee hit (up to the 8% cap) 21 / 10.5; 1% crit 12 / 6.
  - Avoidance and block: 1% dodge 15 / 7.5; 1% parry 15 / 7.5; 1% block chance 8 / 4; Block Value 0.30 / 0.15.
  - Core stats: Stamina 2 / 1; Defense 1.5 / 0.75; Agility 0.50 / 0.25; Strength 0.40 / 0.20; Armor 0.05 / 0.025.
  - Weapon and caster stats: 1 weapon DPS 3 / 1.5; Spell Power 1 / 0.5; Healing 0.30 / 0.15; Intellect 0.10 / 0.05.
  - [Timesaver Prot Paladin stats](https://timesaver.gg/guides/wow-forever/paladin/protection/stats)
- Pawn Forever Prot Paladin (GearQuest-based, already Stamina = 1):
  - Core stats: Strength 0.3, Agility 0.4, Health 0.06.
  - Survival: Armor 0.2, Block 0.8 per 1%, BlockValue 0.45, Defense 0.85, Dodge 7.8 per 1%, Parry 9 per 1%.
  - Threat: Crit 4.9, Hit 3.25, Expertise 4.875, Haste 2.5, MeleeDps 0.5.
  - Caster: SpellDamage 0.85, HolySpellDamage 0.85, Intellect 0.2, Mp5 0.2.
  - [pawn-forever Weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/Pawn_Forever/Weights.lua)

#### Druid - Feral Cat [Forever 1.60.1]
Source: [wowsims/forever ui/specs/druid/feral_ep.ts](https://github.com/wowsims/forever/blob/master/ui/specs/druid/feral_ep.ts). The CatEp note reads: "Four races, 180s ±5s... Hit uses 7–8% and expertise uses 5.5–6.5%. Rating weights are per point." Raw values are in sim DPS units, normalized here to AP = 1 (÷ 0.24484).

| Stat | Raw | Normalized (AP=1, per 1%) |
|---|---|---|
| Strength | 0.59774 | 2.44 |
| Agility | 0.67740 | 2.77 |
| Attack Power (and feral AP) | 0.24484 | 1 |
| Hit | 0.57507 | **23.5 per 1%** (measured at 7–8%) |
| Crit | 0.53029 | **30.3 per 1%** |
| Haste | 0.20705 | 8.46 per 1% |
| Expertise | 0.54984 | 22.5 per 1% |
| Armor pen. | 0.08257 | 0.34 |
| Intellect / Spirit / MP5 | 0.0512 / 0.0214 / 0.0717 | 0.21 / 0.087 / 0.29 |
| "Physical damage" | 1.884 | 7.69 |
| MH weapon DPS | 2.16845 | 8.86 |
| Feral combat skill (per point) | 4.83818 | 19.8 |

- Pawn Forever sets "FeralAp now matches Ap" (Cat 0.3614, Bear 0.1354 in its units). Its Cat scale (Agility = 1): Str 0.8824, Ap/FeralAp 0.3614, Hit 8.49 per 1%, Crit 10.96, Expertise 8.12, Haste 3.06, MeleeDps 3.20, Stamina 0.12 — [pawn-forever CHANGELOG.md](https://github.com/turlockmike/pawn-forever/blob/HEAD/CHANGELOG.md); [Weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/Pawn_Forever/Weights.lua)

#### Druid - Bear [Forever 1.60.1]
Source: [wowsims/forever feral_ep.ts](https://github.com/wowsims/forever/blob/master/ui/specs/druid/feral_ep.ts). The HybridBearEp note reads: "Bear adds 0.6809523132780807 times TMI reduction and 0.021943136856483227 times physical EHP in DPS-equivalent units". The sim column is normalized to Stamina = 1 (÷ 1.01955).

| Stat | Sim raw | Sim → Sta=1 | Pawn Forever (GearQuest survival + sim threat) raw | → Sta=1 (÷0.72) |
|---|---|---|---|---|
| Stamina | 1.01955 | 1 | 0.72 | 1 |
| Strength | 0.42181 | 0.414 | 0.2979 | 0.414 |
| Agility | 0.34215 | 0.336 | 0.2416 | 0.336 |
| AP / Feral AP | 0.19175 | 0.188 | 0.1354 | 0.188 |
| Hit | 0.76596 | 7.51 per 1% | 5.4092 per 1% | 7.51 |
| Crit | 0.32687 | 4.49 per 1% | 3.2317 | 4.49 |
| Haste | 0.28299 | 2.78 per 1% | 1.9985 | 2.78 |
| Expertise | 1.49088 | 14.6 per 1% | 10.5285 | 14.6 |
| Defense (per pt) | 0.44510 | 0.437 | 0.85 | 1.18 |
| Dodge | **0** | **0** | 8.4 per 1% | **11.67** |
| Armor (bonus armor) | 0.20223 | 0.198 | 0.1 | 0.139 |
| Armor (no mods) | 0.04390 | 0.043 | - | - |
| Health | 0.07852 | 0.077 | 0.05 | 0.069 |
| MH weapon DPS | 2.68446 | 2.63 | 1.8957 | 2.63 |
| Feral combat skill | 2.17999 | 2.14 | - | - |

- The Pawn Forever columns are from [pawn-forever Weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/Pawn_Forever/Weights.lua). The sim also defines a "Hybrid" preset, equal to CatEp × 0.5 + HybridBearEp × 0.5 — [wowsims/forever feral_ep.ts](https://github.com/wowsims/forever/blob/master/ui/specs/druid/feral_ep.ts)

### Inferences
- **The weights pass sanity checks against the class conversions in section 4.**
  - Warrior Agi ≈ (1/20) × crit value. Fury: 31.6 / 20 = 1.58, against the sim's 1.7. Timesaver's Fury Agi 1.3 ≈ 27 / 20.
  - Rogue Agi ≈ 1 AP + (1/29) × 23.8 ≈ 1.82, against the sim's 1.96.
  - Cat Str 2.44 ≈ 2 AP × 1.1 (Heart of the Wild 5/5, which the preset takes; see section 6) × ~1.1 (probably Blessing of Kings, not verified).
  - Hunter Agi ≈ 2 RAP + (1/53) × 35.8 ≈ 2.68 RAP, against the Turret's 2.94.
  - Warrior and Enhancement Str = 2.2 ≈ 2 AP × 1.1, which is consistent with a 10% all-stats raid buff in the sim. That reading is inferred; the presets do not state the buffs.
- **Timesaver's numbers look like a generic template.** It uses 47 / 27 / 14 for Fury, Combat and MM alike. Use it as a rough cross-check only, and the sim as the primary source.
- **Tank avoidance is the weakest area.** The sim's tank EP blends threat with TMI, and for Bear it values dodge at 0. GearQuest's survival model values dodge and parry highly. For a "survival / effective health" preset the GearQuest-based Pawn Forever tank columns fit better; for a "threat" preset the sim columns fit better.
- **Suggested starting presets for the addon** (synthesis, per 1%). Physical specs use AP = 1, hunters RAP = 1, tanks Sta = 1. Each list is the sim's latest pre-BiS preset with below-cap hit, and assumes the talents in section 6.
  - Arms: Str 2.2, Agi 1.76, AP 1, hit 50, crit 32.5, expertise 15.7, haste 12.9, MH DPS 16.7.
  - Fury: Str 2.2, Agi 1.7, AP 1, hit 17–47 (see section 2), crit 31.6, expertise 23.5, haste 17.6, MH DPS 12.6, OH DPS 2.7.
  - Combat Rogue: Agi 1.96, Str 1.1, AP 1, hit 24, crit 24, expertise 25.5, haste 17, MH 10.6, OH 2.9.
  - BM/MM Hunter: Agi 2.94, Int 2.38, RAP 1, hit 39, crit 36, haste 25, ranged DPS ~7.7 (Timesaver uses 14).
  - Enhancement: Str 2.2, Agi 1.54, Int 2.21, AP 1, hit 77, crit 41, expertise 50, haste 25, MH DPS 14.4.
  - Ret: Str 2.4, Agi 1.79, Int 1.11, SP 1.46, AP 1, hit 67, crit 34, expertise 53, haste 21, MH DPS 14.25.
  - Cat: Str 2.44, Agi 2.77, AP / feral AP 1, hit 23.5, crit 30.3, expertise 22.5, haste 8.5.
  - Bear, Prot Warrior and Prot Paladin: use the Sta = 1 columns above. Pick the sim (threat) or GearQuest (survival) column to match the preset's goal.

### Gaps
- **No sourced Classic Era (1.15.x), Hardcore/Anniversary or vanilla 1.12 EP numbers were retrieved.** Searches returned only stat priorities.
  - Icy Veins Classic: 9% hit is the PvE cap for rogues and hunters ([Icy Veins Classic Rogue (snippet)](https://www.icy-veins.com/wow-classic/rogue-dps-pve-stat-priority); [Icy Veins Classic Hunter (snippet)](https://www.icy-veins.com/wow-classic/hunter-dps-pve-stat-priority)).
  - AskMrRobot: it had no Classic Pawn weights, and hit caps make them hard to compute ([AMR forum (snippet)](https://forums.askmrrobot.com/t/pawn-scales-in-classic/10323)).
  - sixtyupgrades.com EP pages were not reached.
  - Forever-specific sim data exists for every spec, so this cross-check was given low priority.
- `wowsims/classic` is a **Season of Discovery** sim ("World of Warcraft Classic Season of Discovery simulations"), so it was not used — [wowsims/classic](https://github.com/wowsims/classic)
- Feral weapons are unresolved. The sim has no separate "feral attack power" stat, and Pawn Forever maps FeralAp = Ap. It was not verified whether Forever druid weapons carry "+X Attack Power in Cat, Bear..." lines, or whether weapon DPS affects form damage. In original 1.12 form damage did not scale with weapon DPS (background knowledge, not a fetched source). The sim does give MH DPS weights to Cat (2.17) and Bear (2.68), which suggests Forever may differ.
- The sim's Protection Warrior block **chance** weight is 0 in every preset, and its Bear dodge weight is 0. No source explains why.
- GearQuest Forever's raw tables (`ScoringWeights.generated.lua`) were not read directly, only through Pawn Forever's converted output.
- Timesaver pages for Assassination, Subtlety, BM, Survival, Arms, Prot Warrior, Enhancement, Ret and Feral were not fetched individually.

---

## 2. Hit weights near the cap (and weapon skill / expertise)

### Takeaway
- **Caps:** Forever's melee and ranged special-attack hit cap against a raid boss is **8%**. Weapon skill 305 lowers it to **6%**. Expertise has its own cap of about **6.5%**. Dual-wield white swings still miss past the cap (27% base miss against a boss).
- **Below the cap,** hit is the biggest per-1% stat for most specs, worth about 40–77 AP.
- **Past the cap,** it falls to almost 0 for 2H and ranged specs. Dual wielders keep a white-swing residual; the sim puts Fury's at 17–24 AP.
- **Hit talents** (Precision, Surefooted, Furious Precision, Maelstrom Weapon) lower how much hit gear needs to supply; see section 6.

### Cited Findings
- **Fury** — [Timesaver Fury stats](https://timesaver.gg/guides/wow-forever/warrior/fury/stats):
  - Timesaver's numbers: "1% melee hit (up to the 8% cap)" = 47 AP. "Weapon Skill 305 lowers the ability hit requirement from 8% to 6%". Each weapon-skill point gives "0.04% less chance for the target to dodge". "Dual-wield auto attack miss chance against a boss: 27%". Furious Precision gives "+10% hit, off-hand attacks only".
  - For dual wield, Timesaver's working target is 9%. It calls this "provisional" and says it is "above the Finder's cap and still helps auto attacks slightly". Its Upgrade Finder weights "do not score hit above" 8%.
- **Rogue:** "Melee abilities need 8% hit to stop missing a raid boss. Dual-wield auto attacks can still miss." "Poisons need 17% hit against a raid boss." Base weapon skill is 300, and 308 is "the soft cap", past which the glancing penalty stops shrinking — [Timesaver Combat stats](https://timesaver.gg/guides/wow-forever/rogue/combat/stats)
- **Hunter:** 8% against a boss, all from gear in the MM build: "The build takes no hit talent" — [Timesaver MM stats](https://timesaver.gg/guides/wow-forever/hunter/marksmanship/stats)
- **Sources contradict each other on base miss.**
  - Warcraft Tavern's Forever guide says melee misses are "5% vs. equal-level targets and 9% vs. raid bosses", and spell misses are "3%... 16% vs. raid bosses" — [Warcraft Tavern Forever stats](https://www.warcrafttavern.com/forever/guides/stats/).
  - The sim and Timesaver use an **8%** melee cap, and Timesaver gives 17% for poisons — [wowsims/forever Ret presets](https://github.com/wowsims/forever/blob/master/ui/specs/paladin/retribution/presets.ts); [Timesaver Combat](https://timesaver.gg/guides/wow-forever/rogue/combat/stats).
  - The Elemental sim preset is labeled "hit below the 17% spell cap" — [pawn-forever sim_weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/tools/sim_weights.lua)
- **How each sim preset measured hit:**
  - Hunters: "The sets sit at the 8% hit cap, so hit is measured with 20 hit rating taken off" (2% under) — [wowsims hunter presets](https://github.com/wowsims/forever/blob/master/ui/specs/hunter/dps/presets.ts)
  - Enhancement: "40 hit rating taken off" (4% under). Past the cap, "more hit adds only spell hit" — [wowsims enh presets](https://github.com/wowsims/forever/blob/master/ui/specs/shaman/enhancement/presets.ts)
  - Ret: hit and expertise "lowered to 1% under their 8% and 6.5% caps" — [wowsims ret presets](https://github.com/wowsims/forever/blob/master/ui/specs/paladin/retribution/presets.ts)
  - Feral: "Hit uses 7–8% and expertise uses 5.5–6.5%" — [wowsims feral_ep.ts](https://github.com/wowsims/forever/blob/master/ui/specs/druid/feral_ep.ts)
  - Prot Warrior BiS Balanced: "sits at 7.3% hit, under the 8% cap" — [wowsims prot warrior presets](https://github.com/wowsims/forever/blob/master/ui/specs/warrior/protection/presets.ts)
- **Capped values in the sim:**
  - Fury 2H BiS (commented out): hit 0.13 per rating = 1.3 AP per 1%, against 51.7 AP per 1% on the pre-BiS 2H set — [wowsims warrior dps presets](https://github.com/wowsims/forever/blob/master/ui/specs/warrior/dps/presets.ts)
  - Prot Warrior BiS Offensive: 0.02 per rating (0.17 Sta per 1%), against 5.91 on the under-cap BiS Balanced set — [wowsims prot warrior presets](https://github.com/wowsims/forever/blob/master/ui/specs/warrior/protection/presets.ts)
- **How Pawn Forever handles the cap** — [pawn-forever generate_weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/tools/generate_weights.lua):
  - Its rule: "Hit the sim measured below the 8% cap is worth that much only until the cap, and Pawn has no cap. Raiders reach the cap early, so those specs get half the below-cap value (never less than GearQuest's own hit weight)" (`BELOW_CAP_HIT_SHARE = 0.5`).
  - Where hit was measured past the cap, "Below the cap hit is threat like crit", so it sets hit equal to crit.
- **Below 60,** Timesaver's "hit and crit weights scale by level ÷ 60 before rounding, in brackets that advance every five levels, with a minimum of 5" — [Timesaver Fury stats](https://timesaver.gg/guides/wow-forever/warrior/fury/stats)
- **Defense cap:** 440 defense makes tanks uncrittable by raid bosses — [Warcraft Tavern](https://www.warcrafttavern.com/forever/guides/stats/); [Timesaver Prot Paladin](https://timesaver.gg/guides/wow-forever/paladin/protection/stats). The sim's comment talks of "the 140 that makes a level 63 boss unable to crit" — [wowsims prot warrior presets](https://github.com/wowsims/forever/blob/master/ui/specs/warrior/protection/presets.ts)
- **Weapon skill:** Ret MH weapon skill is worth 31.7 AP per point (Unsealed Wrath) and 27.8 (Holy Shock). Cat feral combat skill normalizes to 19.8 AP per point — [wowsims ret presets](https://github.com/wowsims/forever/blob/master/ui/specs/paladin/retribution/presets.ts); [feral_ep.ts](https://github.com/wowsims/forever/blob/master/ui/specs/druid/feral_ep.ts)

### Inferences
- **Typical hit values for a leveling or fresh-60 character.** Such characters are usually well below 8%, so the full below-cap value applies. Per 1%:

| Spec | Typical (below cap) | Capped |
|---|---|---|
| Arms | ~50 AP | ~1 |
| Fury | ~47 AP (Timesaver; the sim's 2H pre-BiS is 51.7) | ~17–24 (sim, dual wield) |
| Rogue | ~24–28 AP (sim) or 47 (Timesaver) | small, white swings only (not measured) |
| BM/MM | ~39 RAP | ~0 |
| SV melee | ~68 AP | not measured |
| Enhancement | ~77 AP | spell hit only (not measured) |
| Ret | ~67 AP | not measured |
| Cat | ~23.5 AP | not measured |
| Bear | ~7.5 Sta | not measured |
| Prot Warrior | ~5.2–5.9 Sta | ~0.2–0.6 |

- **If the addon can't track current hit,** it has two options. Pawn Forever's "half of below-cap" compromise gives about 25 AP per 1% for Arms. The better option: apply the full value up to the effective cap (8% minus talent hit) and the capped value above it.
- **Why Fury's pre-BiS hit is low:** the sim's 16.9 against Arms' 50.3 probably means that set already covers most of the yellow cap. This is inferred from the missing "below" flag and the set comment; the sim does not say so.

### Gaps
- No source gives a measured past-cap residual for dual-wield rogues or Enhancement. The rogue preset comments don't say where the gear's hit sits.
- Weapon-skill effects beyond 305 and 308 in Forever were only partly covered. Timesaver says weapon skill "is rare on gear".

---

## 3. What the major sims and calculators use

### Takeaway
For Forever there is one real simulator, **WoWSims Forever**, whose EP presets are measured per spec, per gear set and per rating point. Pawn Forever (GearQuest + WoWSims) and Timesaver.gg's Upgrade Finder are downstream or independent scoring tools. No Classic-era Pawn scale, sixtyupgrades EP or community spreadsheet values were retrieved.

### Cited Findings
- **WoWSims Forever** — [wowsims/forever](https://github.com/wowsims/forever):
  - EP presets are built with `PresetUtils.makePresetEpWeights` over `Stats.fromMap`. Pseudo-stats cover weapon DPS, average hit, weapon speed, attacks per second and weapon skill.
  - Most physical specs are in AP = 1. Hunters are measured "in Agility". Feral and Bear are in raw DPS-equivalent units.
  - Ratings are weighted "per point" — [feral_ep.ts](https://github.com/wowsims/forever/blob/master/ui/specs/druid/feral_ep.ts)
  - Tank EP mixes threat with TMI and EHP — [feral_ep.ts](https://github.com/wowsims/forever/blob/master/ui/specs/druid/feral_ep.ts); [prot warrior presets](https://github.com/wowsims/forever/blob/master/ui/specs/warrior/protection/presets.ts)
- **Pawn Forever** — [pawn-forever generate_weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/tools/generate_weights.lua):
  - It rescales sim values with `value = sim[stat] / sim[main] * GQ[main]`, where the main stat is Strength, Agility, spell damage, or Stamina for tanks.
  - It converts rating to per 1% at 10 / 14 / 10 / 10, and for dual wield uses MeleeDps = (MH + OH) / 2 × scale.
  - Each spec gets a "leveling" scale (below 60) and a "max" scale (60). The leveling multipliers are Sta ×3, Health ×3, Hp5 ×3, Armor ×2, Int ×2, Spi ×2, Mp5 ×2 and Mana ×2.
  - Its item-budget check: "fitted over the 144 item level 98 set pieces, 1% expertise costs about the same item budget as 1% crit (10.1 vs 10.8 Strength-equivalents) and more than 1% hit (6.5)".
- **Timesaver.gg Upgrade Finder:** rounded AP-equivalent weights dated 2026-12-01, with no hit scored above 8% — [Timesaver Fury stats](https://timesaver.gg/guides/wow-forever/warrior/fury/stats)
- **Wowhead's Forever stat-weighting tool** saves custom scales and applies to armor, weapons, gems and consumables — [Wowhead Forever help (snippet)](https://www.wowhead.com/forever/help=stat-weighting)
- **Pawn Sniper** (Classic): hit is "a weird stat in classic, you need exact amounts of it, so I have weighted it high". Its scale values were not retrieved — [Pawn Sniper (snippet)](https://github.com/ps-wow/Pawn_Sniper)

### Inferences
- WoWSims Forever master presets are the most authoritative Forever numbers. Pawn Forever is useful mainly for its GearQuest tank survival values and its leveling multipliers, but it lags the sim: the Hunter, Ret and Prot Warrior presets changed between 2026-12-08 and 2026-12-27.

### Gaps
- sixtyupgrades.com, Classic Era Pawn strings, the class Discord spreadsheets and magey's warrior sim were not retrieved.
- GearQuest Forever's methodology is undocumented in the sources read.

---

## 4. Base conversions at level 60 (Forever)

### Takeaway
Forever keeps vanilla's conversions:
- 2 AP per Strength for Warrior, Paladin, Shaman and Druid.
- 2 RAP per Agility for Hunters. Rogues, Hunters and Cat-form Druids get 1 melee AP per Agility.
- Crit per Agility: about 1/20 for Warrior, Paladin, Shaman and Druid; 1/29 for Rogue; 1/53 for Hunter.
- 2 armor per Agility for every class.

Talents in section 6 multiply or add to these conversions.

### Cited Findings
- **Warcraft Tavern's Forever guide** — [Warcraft Tavern](https://www.warcrafttavern.com/forever/guides/stats/):
  - AP per Strength: Warrior, Paladin, Shaman, Druid 2; others 1.
  - RAP per Agility: Hunter 2; Rogue and Warrior 1.
  - Melee AP per Agility: Hunter, Rogue, Cat-form Druid 1.
  - Crit per Agility: Rogue 1/29; Hunter 1/53; Warrior, Paladin, Shaman, Druid 1/20.
  - Dodge per Agility: Rogue 1/14.5; Hunter 1/26; others 1/20.
  - Armor: 2 per Agility.
  - Block value: 1 per 20 Strength (Warrior, Paladin, Shaman).
  - Crit is merged into one "Critical Strike Chance". Parry grants "Parry Haste".
- **WoWSims Forever `CritPerAgiMaxLevel`:** Warrior 0.05, Paladin 0.0506, Hunter 0.0189, Rogue 0.0345, Shaman 0.0508, Druid 0.05 (% crit per Agility). `CritPerIntMaxLevel`: Paladin 0.0167, Hunter 0.0165, Shaman 0.0169, Druid 0.0167, Warrior and Rogue 0. Base physical crit: Paladin 0.7%, Shaman 1.7%, Warrior, Rogue and Hunter 0% — [wowsims base_stats_auto_gen.go](https://github.com/wowsims/forever/blob/master/sim/core/base_stats_auto_gen.go)
- **Rating per 1% in the sim:** Hit 10, Crit 14, Haste 10, Expertise 10, Dodge 12, Parry 15, Block 5, Defense 1 per point. Creature armor is 3566 at level 60 and 3731 at level 63 — [wowsims base_stats_auto_gen.go](https://github.com/wowsims/forever/blob/master/sim/core/base_stats_auto_gen.go)
- **Stamina:** "15 health per point above the first 20" — [Timesaver Fury stats](https://timesaver.gg/guides/wow-forever/warrior/fury/stats)

### Inferences
- **Deriving weights from conversions.** Str EP ≈ AP-per-Str × (stat multipliers) × AP EP. Agi EP ≈ AP-per-Agi × multipliers + crit-per-Agi × crit EP. The addon could derive Str and Agi from the AP and crit weights, the class conversions and the user's talent multipliers (section 6). That keeps them consistent if a user edits AP or crit. This is a design suggestion, not sourced.
- **Int to crit is uncertain.** The sim's `CritPerIntMaxLevel` might give hunters and paladins some physical crit from Intellect, because Forever merges crit. The sources don't say whether this applies to melee and ranged attacks.

### Gaps
- Bear-form AP per Strength and Agility, and the bear-form armor multiplier, were not confirmed from a fetched number.
- The sim's Paladin and Shaman crit-per-Agility (0.0506 / 0.0508) differ slightly from Warcraft Tavern's flat 1/20; this was not checked.

---

## 5. Weapon speed and other things a flat weight table can't capture

### Takeaway
The sim splits weapon value into DPS, average hit, speed and attacks per second, which a flat "weapon DPS" weight can't represent. Main-hand speed, off-hand speed and a weaving hunter's ranged speed matter in different directions.

### Cited Findings
- **Hunter speed pseudo-stats** — [wowsims hunter presets](https://github.com/wowsims/forever/blob/master/ui/specs/hunter/dps/presets.ts):
  - Melee (SV): MH speed **+22.43** per second, so slower is better. OH speed **−60.4**, so faster is better.
  - Weave: MH speed **+60.9**, and ranged attacks per second **−264.77**, so a slower bow is better. The sim explains: "the melee swing resets Auto Shot, so each weave lasts as long as the slower of the two swings, and a slow two-hander only pays with a slow bow".
  - Turret: ranged attacks per second **+120.86**, so a faster bow is better.
- **Main hand vs off hand.** In the sim, MH DPS is worth roughly 3–5 times OH DPS: Fury 12.59 vs 2.66 (pre-BiS) and 10.52 vs 4.2 (BiS); Combat 10.57 vs 2.93; Assassination 8.44 vs 4.16 — [wowsims warrior dps presets](https://github.com/wowsims/forever/blob/master/ui/specs/warrior/dps/presets.ts); [wowsims rogue presets](https://github.com/wowsims/forever/blob/master/ui/specs/rogue/dps/presets.ts). Timesaver gives Fury 14 vs 8.8 and Combat 14 vs 7 — [Timesaver Fury](https://timesaver.gg/guides/wow-forever/warrior/fury/stats); [Timesaver Combat](https://timesaver.gg/guides/wow-forever/rogue/combat/stats)
- **Leveling advice from Timesaver.** Rogue: "a slow, hard-hitting main hand is your biggest upgrade" — [Timesaver Combat](https://timesaver.gg/guides/wow-forever/rogue/combat/stats). Hunter: "slower weapons hit harder" — [Timesaver MM](https://timesaver.gg/guides/wow-forever/hunter/marksmanship/stats)
- **Pawn Forever merges the two hands** into one MeleeDps = (MH + OH) / 2 — [pawn-forever generate_weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/tools/generate_weights.lua)
- **Weapon-type talents.** Weaponmaster (Warrior Arms) and Hack and Slash (Rogue Combat) give different bonuses by weapon type in Forever, so the same stats on an axe, a mace and a sword are not worth the same (section 6) — [wowsims/forever tooltips.json](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json)

### Inferences
- **The addon should weight MH and OH DPS separately for dual wielders** (Fury, Rogue, SV melee). A hunter's ranged-speed preference flips between turret (faster is better) and weave (slower is better). A single speed weight would be wrong for one of them.
- **Hunter ranged weapon DPS** in the sim (2.63 Agi, or 7.74 RAP) is only part of a ranged weapon's value. The rest sits in the average-hit and attacks-per-second pseudo-stats. Timesaver's flat 14 RAP may be the better single number.

### Gaps
- No source gives a single "speed-adjusted weapon DPS" weight for Fury or Rogue. Normalized-damage ability speeds in Forever were not researched.

---

## 6. Talent-dependent weights

### Takeaway
Forever's talent trees are **substantially reworked** compared with Classic Era, and several talents change what a stat is worth:
- **Intellect** becomes attack power for Hunters (**Careful Aim**, Marksmanship, 5 ranks, Int → AP 20% per rank up to 100%; Classic has no such talent). It does the same for Enhancement Shamans (**Mental Dexterity**, Enhancement, 3 ranks, Int → AP up to 100%). Ret paladins (**Champion of the Light**) and Enhancement (**Mental Quickness**) turn Intellect into spell damage.
- **Stats are multiplied** by Heart of the Wild (Forever: Int +10%, Cat Str +10%, Bear Sta +20%; Classic: 20% / 20% / 20%), Lightning Reflexes (Agi +15%), Divine Strength (Str +10%), Divine Intellect and Ancestral Knowledge (Int +10% in Forever; Classic Ancestral Knowledge is +5% max mana), and Shaman Toughness (Forever: Stamina +10%; Classic: item armor +10%).
- **Some Classic talents don't exist in Forever's trees:** Rogue **Deadliness** (+10% AP) and Warrior **Toughness**.
- **Hit talents lower the gear hit needed:** Rogue Precision (Forever 3% vs Classic 5%), Surefooted 3%, Paladin Precision 3%, Furious Precision (OH only), and Maelstrom Weapon (+9% spell hit).

The sim's presets already assume their build's talents (decoded below). The addon must scale each weight up or down when the player's talents differ.

### Cited Findings

**Sources.** Forever talent data: WoWSims Forever's talent tooltips (`assets/database/tooltips.json`, with per-rank text) and trees (`proto/<class>.proto`, `ui/sim/talents/trees/<class>.json`). The talents section of those files is marked "GENERATED", meaning it is built from the game's data. The talent implementations are in `sim/<class>/talents_*.go` — [wowsims/forever tooltips.json](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json); [proto/hunter.proto](https://github.com/wowsims/forever/blob/master/proto/hunter.proto). Classic Era values are Wowhead Classic tooltips, cited per spell.

#### Hunter
- **Careful Aim** (Marksmanship, 5 ranks) [Forever]: "Increases your Attack Power by 20% / 40% / 60% / 80% / 100% of your Intellect." The sim code adds Int to **both** melee AP (effect 1) and ranged AP (effect 2): `hunter.AddStatDependency(stats.Intellect, stats.AttackPower, ...)` and `...stats.RangedAttackPower...` — [tooltips.json spell 1223984](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json); [sim/hunter/talents_marksmanship.go](https://github.com/wowsims/forever/blob/master/sim/hunter/talents_marksmanship.go)
  - [Classic Era] Wowhead Classic has no Careful Aim; a lookup of spell 34484 returned nothing. In TBC, Careful Aim was "Increases your ranged attack power by an amount equal to 15% / ... 45% of your total Intellect" (3 ranks) — [Wowhead TBC spell 34482](https://www.wowhead.com/tbc/spell=34482); [Wowhead TBC spell 34484](https://www.wowhead.com/tbc/spell=34484)
- **Lightning Reflexes** (Survival, 5 ranks) [Forever]: "Increases your Agility by 3%" per rank, up to 15% — [tooltips.json spell 19168](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json). [Classic Era]: same, "Increases your Agility by 15%" at rank 5 — [Wowhead Classic spell 24297](https://www.wowhead.com/classic/spell=24297)
- **Surefooted** (Survival, 3 ranks) [Forever]: hit +1% per rank, up to 3% — [tooltips.json spell 19290](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json). [Classic Era]: "Increases hit chance by 3%" — [Wowhead Classic spell 24283](https://www.wowhead.com/classic/spell=24283)
- **Lethal Attacks** (Marksmanship, 5 ranks) [Forever]: crit +1% per rank, "with all attacks", up to 5% — [tooltips.json spell 19426](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json). [Classic Era] Lethal Shots: "critical strike chance with ranged weapons by 5%" — [Wowhead Classic spell 19431](https://www.wowhead.com/classic/spell=19431)
- **Savage Strikes** (Survival, 2 ranks) [Forever]: crit of all melee abilities +2% per rank, up to 4% — [tooltips.json spell 19159](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json). [Classic Era]: "critical strike chance of Raptor Strike and Mongoose Bite by 20%" — [Wowhead Classic spell 19160](https://www.wowhead.com/classic/spell=19160)
- **Other Forever Hunter talents:**
  - Survivalist (Survival, 5): total Health +2% per rank, up to 10%.
  - Deflection (Survival, 5): parry +1% per rank, up to 5%.
  - Trueshot Aura (Marksmanship, 1): "Ranged Attack Power of party or raid members... by 15" (flat).
  - Predator's Edge (Survival, 5): melee crit damage up to +30% and OH weapon damage up to +50%.
  - [tooltips.json](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json)
- **Builds behind the sim presets:**
  - BM and MM: Careful Aim 5/5 and Lethal Attacks 5/5, with no Lightning Reflexes or Surefooted.
  - SV Melee: Careful Aim 5/5, Savage Strikes 2/2, Surefooted 3/3, Survivalist 3/5.
  - SV Weave: Lightning Reflexes 5/5 on top of those.
  - Decoded from the build talent strings, mapped through the sim's tree order — [builds/mm.siml](https://github.com/wowsims/forever/blob/master/ui/specs/hunter/dps/builds/mm.siml); [builds/bm.siml](https://github.com/wowsims/forever/blob/master/ui/specs/hunter/dps/builds/bm.siml); [builds/sv_melee.siml](https://github.com/wowsims/forever/blob/master/ui/specs/hunter/dps/builds/sv_melee.siml); [builds/sv_weave.siml](https://github.com/wowsims/forever/blob/master/ui/specs/hunter/dps/builds/sv_weave.siml)

#### Warrior
- **Anticipation** (Protection, 5 ranks) [Forever]: Defense +4 per rank, up to **+20** — [tooltips.json spell 12297](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json). [Classic Era]: "Increases your Defense skill by 10" at rank 5 — [Wowhead Classic spell 12753](https://www.wowhead.com/classic/spell=12753)
- **Shield Specialization** (Protection, 5 ranks) [Forever]: block +1% per rank, up to 5%, plus a chance to gain 5 rage on block — [tooltips.json spell 12298](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json). [Classic Era]: block +5% and "1 rage when a block occurs" — [Wowhead Classic spell 12727](https://www.wowhead.com/classic/spell=12727)
- **Toughness** [Classic Era only]: "Increases your armor value from items by 10%" — [Wowhead Classic spell 12764](https://www.wowhead.com/classic/spell=12764). It is **absent** from the Forever warrior tree, whose talent list has no Toughness — [proto/warrior.proto](https://github.com/wowsims/forever/blob/master/proto/warrior.proto)
- **Cruelty** (Fury, 5 ranks): melee crit +1% per rank, up to 5%, in Forever — [tooltips.json spell 12320](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json) — and in Classic — [Wowhead Classic spell 12856](https://www.wowhead.com/classic/spell=12856)
- **Furious Precision** (Fury, 3 ranks) [Forever-only]: "Increases your chance to hit with off-hand attacks by" 4% at rank 1, up to 10% at rank 3 — [tooltips.json spell 1323963](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json)
- **Other Forever Warrior talents** — [tooltips.json](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json):
  - Weaponmaster (Arms, 5) [Forever-only]: Axe/Polearm crit up to +5%; Mace/Staff ignore up to 15% armor; Sword up to 5% chance of an extra attack.
  - Dual Wield Specialization (Fury, 5): OH damage up to +25%.
  - Two-Handed Weapon Specialization (Arms, 3): 2H damage up to +6%.
  - Deflection (Arms, 5): parry up to +5%.
  - Bastion (Protection, 5): Physical damage up to +10% with a shield.

#### Rogue
- **Precision** (Combat, 3 ranks) [Forever]: hit +1% per rank, **up to 3%** — [tooltips.json spell 13705](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json). [Classic Era] (5 ranks): "chance to hit with melee weapons by 5%" — [Wowhead Classic spell 13845](https://www.wowhead.com/classic/spell=13845)
- **Deadliness** [Classic Era only]: "Increases your Attack Power by 10%" — [Wowhead Classic spell 30906](https://www.wowhead.com/classic/spell=30906). It is **absent** from the Forever rogue tree — [proto/rogue.proto](https://github.com/wowsims/forever/blob/master/proto/rogue.proto)
- **Weapon Expertise** (Combat, 2 ranks) [Forever]: "Reduces the chance for your attacks to be Dodged or Parried by" 1% per rank, up to 2% — [tooltips.json spell 30919](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json)
- **Malice** (Assassination, 5 ranks): crit +1% per rank, up to 5%, in Forever — [tooltips.json spell 14138](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json) — and in Classic — [Wowhead Classic spell 14142](https://www.wowhead.com/classic/spell=14142)
- **Other Forever Rogue talents** — [tooltips.json](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json):
  - Hack and Slash (Combat, 5): Axe/Sword up to 5% chance of an extra attack; Dagger/Fist crit up to +5%; Mace ignore up to 15% armor.
  - Dual Wield Specialization (Combat, 2): OH damage +50% per rank, up to +100%.
  - Serrated Blades (Subtlety, 3): ignore up to 9% armor.
  - Lightning Reflexes (Combat, 5): dodge up to +5%.
  - Deflection (Combat, 3): parry up to +6%.
- **Builds behind the sim presets:** every one takes Malice 5/5. Precision is 3/3 in most and 2/3 in one. The Combat builds also take Weapon Expertise 2/2 and Dual Wield Specialization 2/2 — decoded from [rogue/dps/presets.ts](https://github.com/wowsims/forever/blob/master/ui/specs/rogue/dps/presets.ts)

#### Shaman (Enhancement and Enhancement Tank)
- **Mental Dexterity** (Enhancement, 3 ranks) [Forever]: "Increases your Attack Power by an amount equal to 33% of your Intellect" at rank 1, up to 100% at rank 3 — [tooltips.json spell 415140](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json)
- **Ancestral Knowledge** (Enhancement, 5 ranks) [Forever]: "Increases your Intellect by" 2% per rank, up to 10% — [tooltips.json spell 17485](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json). [Classic Era]: "Increases your maximum Mana by 5%" — [Wowhead Classic spell 17489](https://www.wowhead.com/classic/spell=17489)
- **Mental Quickness** (Enhancement, 2 ranks) [Forever]: "spell damage and healing by up to 15% / 30% of your Intellect" — [tooltips.json spell 30812](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json)
- **Toughness** (Enhancement, 5 ranks) [Forever]: "Increases your Stamina by" 2% per rank, up to 10% — [tooltips.json spell 16252](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json). [Classic Era]: "Increases your armor value from items by 10%" — [Wowhead Classic spell 16309](https://www.wowhead.com/classic/spell=16309)
- **Thundering Strikes** (Enhancement, 5 ranks) [Forever]: crit "with all spells and attacks" up to 5% — [tooltips.json spell 16255](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json). [Classic Era]: "critical strike with your weapon attacks by 5%" — [Wowhead Classic spell 16305](https://www.wowhead.com/classic/spell=16305)
- **Other Forever Enhancement talents** — [tooltips.json](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json):
  - Anticipation (3): dodge +2% per rank, up to 6%.
  - Maelstrom Weapon (5): "chance to hit with spells by 9%" at rank 5.
  - Spirit Weapons (1): enables parry, and gives +30% threat with Rockbiter.
  - Flurry (5): attack speed up to +30% for 3 swings after a crit.
- **Classic Era Shield Specialization** (Shaman): "chance to block... by 5% and increases the amount blocked by 25%" — [Wowhead Classic spell 16301](https://www.wowhead.com/classic/spell=16301). No shield/block talent appeared in the Forever Enhancement tree output.
- **The sim's Enhancement build** takes Ancestral Knowledge 5/5, Mental Dexterity 3/3, Mental Quickness 2/2, Thundering Strikes 5/5, Maelstrom Weapon 5/5, Flurry 5/5 and Spirit Weapons, but not Toughness or Anticipation — decoded from [shaman/enhancement/defaults.siml](https://github.com/wowsims/forever/blob/master/ui/specs/shaman/enhancement/defaults.siml)

#### Paladin (Retribution and Protection)
- **Divine Strength** (Holy, 5 ranks) [Forever]: "Increases your Strength by" 2% per rank, up to 10% — [tooltips.json spell 20262](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json). [Classic Era]: same 10% — [Wowhead Classic spell 20266](https://www.wowhead.com/classic/spell=20266)
- **Divine Intellect** (Protection tree in Forever, 5 ranks) [Forever]: "Increases your total Intellect by" 2% per rank, up to 10% — [tooltips.json spell 20257](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json). [Classic Era]: 10% — [Wowhead Classic spell 20261](https://www.wowhead.com/classic/spell=20261)
- **Champion of the Light** (Retribution, 5 ranks) [Forever]: "Increases your spell damage by up to 12%" of Intellect per rank, up to 60%, and shortens Hammer of Wrath's cast — [tooltips.json spell 1311084](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json)
- **Conviction** (Retribution, 3 ranks) [Forever]: crit "with all spells and attacks" +2% per rank, up to 6% — [tooltips.json spell 20117](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json). [Classic Era]: "critical strike with melee weapons by 5%" — [Wowhead Classic spell 20121](https://www.wowhead.com/classic/spell=20121)
- **Precision** (Protection, 3 ranks): hit +1% per rank, up to 3%, in Forever — [tooltips.json spell 20189](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json) — and in Classic — [Wowhead Classic spell 20193](https://www.wowhead.com/classic/spell=20193)
- **Toughness** (Protection, 5 ranks): "armor value from items" +2% per rank, up to 10%, in Forever — [tooltips.json spell 20143](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json) — and in Classic — [Wowhead Classic spell 20147](https://www.wowhead.com/classic/spell=20147)
- **Anticipation** (Protection, 5 ranks) [Forever]: Defense +4 per rank, up to **+20** — [tooltips.json spell 20096](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json). [Classic Era]: "+10" — [Wowhead Classic spell 20100](https://www.wowhead.com/classic/spell=20100)
- **Shield Specialization** (Protection, 2 ranks) [Forever]: "amount of damage absorbed by your shield by" 15% per rank, up to 30%, and blocks restore 4% mana — [tooltips.json spell 20150](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json). [Classic Era]: "by 30%" — [Wowhead Classic spell 20150](https://www.wowhead.com/classic/spell=20150)
- **Other Forever Paladin talents** — [tooltips.json](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json):
  - Redoubt (Protection, 5): 10% chance on being hit to gain up to +30% block.
  - Holy Shield (1): block +30%.
  - Deflection (Retribution, 5): parry up to +5%.
  - Two-Handed Weapon Specialization (Retribution, 3): Physical and Holy damage up to +6%, threat −20%.
- **Builds behind the sim presets:**
  - Ret (Unsealed Wrath): Divine Strength 5/5, Divine Intellect 5/5, Precision 3/3, Conviction 3/3, Two-Handed Weapon Specialization 3/3, Champion of the Light 5/5 — decoded from [paladin/retribution/builds/unsealed_wrath.siml](https://github.com/wowsims/forever/blob/master/ui/specs/paladin/retribution/builds/unsealed_wrath.siml)
  - Prot Paladin (default): Redoubt 5/5, Precision 3/3, Shield Specialization 2/2, Toughness 3/5, Anticipation 5/5, Holy Shield, Deflection 5/5, Conviction 3/3, with no Divine Strength or Divine Intellect — decoded from [paladin/protection/defaults.siml](https://github.com/wowsims/forever/blob/master/ui/specs/paladin/protection/defaults.siml)

#### Druid (Cat and Bear)
- **Heart of the Wild** (Restoration, 5 ranks) [Forever]: at rank 5, "Increases your Intellect by 10%. In addition, while in Bear Form or Dire Bear Form your Stamina is increased by 20% and while in Cat Form your Strength is increased by 10%." Per rank: Int +2%, Bear Sta +4%, Cat Str +2%. The sim applies the Cat Str multiplier only in Cat Form and the Sta multiplier only in the bear forms — [tooltips.json spell 17003](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json); [sim/druid/talents_restoration.go](https://github.com/wowsims/forever/blob/master/sim/druid/talents_restoration.go). [Classic Era]: "Intellect by 20%... Stamina is increased by 20% and while in Cat Form your Strength is increased by 20%" — [Wowhead Classic spell 24894](https://www.wowhead.com/classic/spell=24894)
- **Predatory Strikes** (Feral, 3 ranks): melee AP in Cat, Bear and Dire Bear forms +50% of level per rank, up to 150% of level. This is the same in Forever — [tooltips.json spell 16972](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json) — and in Classic — [Wowhead Classic spell 16975](https://www.wowhead.com/classic/spell=16975)
- **Thick Hide** (Feral, **3 ranks**) [Forever, reworked]:
  - Text: "While in Bear Form, Cat Form, Dire Bear Form, or Moonkin Form, you gain 178 / 179 / 180 additional base Armor per level and another 1.00 / 2.00 / 3.00 base Armor for each point of defense skill beyond five times your level. This amount can be further increased by multipliers from those forms."
  - The sim computes the flat part as `level × EffectN(2).BaseValue()`. It adds `EffectN(1)/100` base armor per defense rating, scaled by the form's armor multiplier.
  - [tooltips.json spell 16929](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json); [sim/druid/talents_feral_combat.go](https://github.com/wowsims/forever/blob/master/sim/druid/talents_feral_combat.go)
  - [Classic Era] (5 ranks): "Increases your Armor contribution from items by 10%" — [Wowhead Classic spell 16933](https://www.wowhead.com/classic/spell=16933)
- **Sharpened Claws** (Feral, 2 ranks) [Forever]: crit in forms +3% per rank, up to 6% — [tooltips.json spell 16942](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json). [Classic Era]: crit in forms "by 6%" — [Wowhead Classic spell 16944](https://www.wowhead.com/classic/spell=16944)
- **Other Forever Druid talents** — [tooltips.json](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json):
  - Feral Swiftness (Feral, 2): Cat movement speed, plus "chance to Dodge by 4%" (the tooltip doesn't limit the dodge to Cat Form). [Classic Era] Feline Swiftness: dodge +4% "while in Cat Form" — [Wowhead Classic spell 24866](https://www.wowhead.com/classic/spell=24866)
  - Natural Reaction (Feral, 5): dodge +2% per rank, up to +10%, and rage on dodge.
  - Natural Instinct (Feral, 2): melee crit damage up to +20%, and spell healing up to 25% of Int.
  - Leader of the Pack (1): raid crit +3%.
  - Nature's Majesty (Balance, 2): crit with spells and melee up to +4%.
  - Nature's Reach (Balance, 2): range, plus "improves your chance to hit by 4%" at rank 2.
- **Builds behind the sim presets:**
  - Cat: Heart of the Wild 5/5, Predatory Strikes 3/3, Sharpened Claws 2/2, Feral Swiftness 2/2, Leader of the Pack, Natural Instinct 2/2, Nature's Majesty 2/2, Nature's Reach 1/2, with no Thick Hide.
  - Bear: also Thick Hide 3/3 and Natural Reaction 5/5.
  - Decoded from [druid/feralcat/presets.ts](https://github.com/wowsims/forever/blob/master/ui/specs/druid/feralcat/presets.ts); [druid/feralbear/presets.ts](https://github.com/wowsims/forever/blob/master/ui/specs/druid/feralbear/presets.ts)

### Inferences
These are my calculations from the cited talent effects and section 1's sim weights. Normalization is as in section 1. "With" means the talents the sim build takes.

**Hunter, Intellect (Careful Aim):**
- BM/MM turret: the sim measured Int = **2.38 RAP** with Careful Aim 5/5. Careful Aim gives 1 RAP (and 1 melee AP) per Int, so **without it, Int ≈ 1.4 RAP** (mana value, plus crit if Int gives physical crit in Forever).
- SV melee: Int = 2.03 AP with Careful Aim, ≈ **1.0 AP** without.
- Partial ranks add 0.2 AP / RAP per Int per rank.
- In Classic Era, with no Careful Aim, a hunter's Int converts to no AP. Its weight is mana only, much lower than either Forever figure, and no sourced number was found.
- Timesaver's MM Int of 1.1 RAP is close to the "without Careful Aim" estimate. Timesaver doesn't say which talents it assumes.

**Hunter, Agility (Lightning Reflexes 5/5):** every gear Agility point is worth ×1.15. The turret's 2.94 RAP becomes about **3.38 RAP**. The sim's BM/MM builds don't take Lightning Reflexes, so their Agi weight is the "without" value. The SV Weave build takes it.

**Hunter, hit (Surefooted 3/3):** gear needs only 5% hit to reach the 8% cap, so the full below-cap hit value stops at 5% gear hit. The sim's SV Melee build takes Surefooted; BM and MM don't.

**Enhancement, Intellect:**
- The sim's Int = **2.21 AP** includes Mental Dexterity 3/3 (+1 AP per Int), Ancestral Knowledge 5/5 (×1.1 Int) and Mental Quickness 2/2 (+0.3 SP per Int, ≈ 0.41 AP at the 1.38 SP weight).
- Without Mental Dexterity: ≈ 2.21 − 1.1 ≈ **1.1 AP**.
- Without Mental Dexterity and Mental Quickness: ≈ **0.65 AP**.
- Without Ancestral Knowledge as well: ÷ 1.1 ≈ **0.6 AP**.
- In Classic Era, Ancestral Knowledge is +5% mana and these Int-conversion talents weren't found, so Int is mana and spell crit only.

**Enhancement Tank and Enhancement, Stamina:** Forever's Toughness 5/5 multiplies Stamina's worth by ×1.1. In Classic Era, Toughness instead multiplies item-armor weight by ×1.1.

**Retribution, Strength:** the sim's Str = **2.4 AP** includes Divine Strength 5/5 (×1.1). Without it, ≈ **2.18 AP**, about the same as a warrior's 2.2.

**Retribution, Intellect:** the sim's Int = **1.11 AP** includes Champion of the Light 5/5 (0.6 SD per Int × 1.46 SD weight × 1.1 Divine Intellect ≈ 0.96 AP). Without Champion of the Light, Int ≈ **0.15 AP** (mana and other effects). Without Divine Intellect, divide by 1.1.

**Ret and Prot Paladin, hit:** Precision 3/3 means gear needs only 5% hit.

**Rogue, hit and expertise:** Forever's Precision gives at most 3%, so gear must supply **5%** to reach the 8% cap. In Classic Era, Precision gives 5% toward a 9% cap, so gear supplies 4%. Weapon Expertise 2/2 cuts the gear expertise needed from 6.5% to about 4.5%.

**Rogue, Attack Power (Classic Era only):** Deadliness 5/5 multiplies AP's worth by ×1.1, and with it Strength and the AP part of Agility. There is no Forever equivalent, so Forever weights need no Deadliness adjustment.

**Rogue and Fury, off-hand weapon:** Dual Wield Specialization (Rogue +100% OH damage at 2/2; Warrior +25% at 5/5) raises the OH DPS weight roughly in proportion. The sim's Combat rogue builds take 2/2.

**Fury, hit (Furious Precision):** +10% OH hit lowers the OH white-swing miss chance from 27%. That should lower the past-cap residual hit value for Fury. Whether the sim's Fury build takes Furious Precision wasn't decoded; no warrior talent string was found in the presets.

**Weapon-type talents (Forever):** Weaponmaster (Warrior) and Hack and Slash (Rogue) add crit (Axe/Polearm for warriors, Dagger/Fist for rogues), armor ignore (Mace) or extra attacks (Sword). For a player with these talents, a weapon of the matching type is worth more than its stats alone. The addon could add a weapon-type bonus when the talent is taken.

**Cat, Strength (Heart of the Wild):** the sim's Str = **2.44 AP** includes Heart of the Wild 5/5 (×1.1). Without it, ≈ **2.22 AP**. In Classic Era, Heart of the Wild 5/5 gives ×1.2, so 2 × 1.2 = 2.4 before raid buffs.

**Bear, Stamina (Heart of the Wild):** in Bear form, Heart of the Wild 5/5 is ×1.2 Stamina in both Forever and Classic. Without it, Stamina is worth 1/1.2 ≈ **0.83×** the sim's value relative to other stats. Equivalently, on a Sta = 1 basis every other stat is ×1.2.

**Bear, Defense and Armor (Thick Hide):**
- Forever: Thick Hide 3/3 adds 3 base armor per defense point beyond 300, multiplied by the bear-form armor multiplier. Defense is therefore worth more to a Bear with the talent. The sim's Bear Defense weight (0.437 Sta per point) assumes 3/3.
- Classic Era: Thick Hide multiplies item armor by ×1.1, which raises the armor weight instead.

**Predatory Strikes:** flat AP (+90 at level 60), so it changes no weight. The same is true of Trueshot Aura's flat +15 RAP.

**Prot Paladin and Warrior, Defense (Anticipation):** Forever's +20 defense means gear must supply **120** defense to reach the 440 crit-immunity cap, against 130 in Classic Era (+10). Past the cap, Defense loses its crit-immunity value.

**Prot Paladin and Warrior, Block value and Armor:**
- Paladin Shield Specialization 2/2: block value worth ×1.3.
- Paladin Toughness: item armor worth ×1.02 per rank (×1.06 at the sim's 3/5, ×1.10 at 5/5).
- Classic Warrior Toughness: item armor ×1.1. There is no Forever equivalent.

**Implementation idea for the addon:** keep the sim's "with talents" weights as the defaults. Offer per-talent toggles that apply multipliers (Agi ×1.15 for Lightning Reflexes; Str ×1.1 for Divine Strength and Cat Heart of the Wild; Sta ×1.2 for Bear Heart of the Wild; Sta ×1.1 for Shaman Toughness). Offer additive conversions (Int += rank × 0.2 × RAP weight for Careful Aim; Int += rank × 0.333 × AP weight for Mental Dexterity). Offer cap shifts for the hit talents. Or read the player's talents in game and apply these automatically.

### Gaps
- **Thick Hide's numbers are unclear.** The Forever tooltip gives "178/179/180 additional base Armor per level", which may already be multiplied by level, and the effect was not checked in game.
- **Careful Aim's ranged AP is unconfirmed.** The tooltip names only "Attack Power", while the sim adds both melee and ranged AP. Whether Forever really grants ranged AP should be checked in game.
- **Int-to-crit is unknown.** Whether Intellect gives physical crit for hunters and paladins in Forever (merged crit) is not documented.
- **Talent sources are thin.** Forever's talent data came only from the sim's datamined tooltips. No Blizzard patch notes or Wowhead Forever talent pages were checked. Mental Dexterity's spell ID (415140) falls in the Season of Discovery rune ID range, which suggests a port from SoD (inferred).
- **Some Classic trees and ranks are unconfirmed.** For example, whether Divine Intellect was in Holy or Protection in Classic, and the max rank of Shaman Anticipation, since Wowhead spell 16271 shows "+2%" and is probably not the top rank.
- The Fury, Arms and Prot Warrior sim builds' talents were not decoded, because no talent string was found in their presets files.
