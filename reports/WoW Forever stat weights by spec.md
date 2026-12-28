# Simulated Weights Replace Auction Squire's Guesses

Every WoW Forever class already has Forever-native, simulated stat weights, so Auction Squire's hand-made presets can be replaced with sourced numbers instead of vanilla carry-overs. The community WoWSims Forever simulator (release v1.0.156, 2026-12-27) ships measured presets for 18 of the 28 specs. Mages, Warlocks, Protection Paladins and the healers are covered by ForeverSim runs bundled in the installed DoesItDiePlus addon, by Bisbeard, Swing Timer and timesaver.gg. Underneath, Forever uses TBC-style **ratings**, with one shared rating per stat for melee, ranged and spells. At level 60, 1% costs 10 hit, 14 crit, 10 haste, 10 expertise, 12 dodge, 15 parry or 5 block rating. Item tooltips print the result as a one-decimal percent ("by 1.0%"), while `C_Item.GetItemStats` returns the raw rating. This report therefore gives hit, crit, haste, expertise, dodge, parry and block **per 1%** and every other stat per point, with the sim's per-rating numbers multiplied out. Below its cap, hit is the most valuable stat per 1% for nearly every spec: about 50–77 attack power for melee and 12–16 spell power for casters. Past the 8% melee/ranged cap or the 17% spell cap against level-63 bosses it is worth close to nothing, so a flat table only works if the addon tracks the character's current hit. Talents matter as much. Careful Aim supplies about 40% of a Marksmanship hunter's Intellect value and Mental Dexterity half of an Enhancement Shaman's. The addon can read both on Forever's "Camelot" client through `C_Traits`; the legacy `GetTalentInfo` wrapper is probably not loaded there. The current Core.lua already treats hit and crit as one shared stat and reads decimal percents. One defect remains, and it must be fixed before any per-1% weights work: `S.ReadItem` keeps the higher of the tooltip percent and the item-stat rating, which mixes units from item to item. Classic Era numbers are not needed as fallbacks, because Forever data covers every spec and Era mechanics differ.

## Forever stores ratings but prints percents, so weights go per 1%

WoW Forever is not a 1.12 recreation. It is a separate, permanent "Year 1" game, released 2026-11-04 with new zones, races and dungeons ([Wikipedia](https://en.wikipedia.org/wiki/World_of_Warcraft:_Forever)). Its items were reworked: **4,547 new and 1,559 reworked items**, with Classic "Equip:" percentages turned into stat lines ([MetaBot](https://metabot.gg/en/wow-forever/guides/item-changes-vs-classic)). Since a 2026-12-01 hotfix, **each point of Stamina above 20 gives 15 health instead of 10** ([Swing Timer](https://swingtimer.com/wow-forever/stat-weights/); [wowsims character.go](https://github.com/wowsims/forever/blob/master/sim/core/character.go)). The talent trees were rebuilt as Trait trees: 468 nodes against Classic Era's 432 talents, with 118 of them new ([wowforeverguides](https://wowforeverguides.com/talents/changes)). Each change alone would make vanilla weights unreliable.

Internally, combat stats are ratings. WoWSims generates its constants from the game's CombatRatings table at level 60. Its parser aborts if hit, crit or haste convert differently for melee, ranged and spells. That is the strongest evidence that each is now **one shared stat** ([base_stats_auto_gen.go](https://github.com/wowsims/forever/blob/master/sim/core/base_stats_auto_gen.go); [base_stats_parser.py](https://github.com/wowsims/forever/blob/master/tools/base_stats_parser.py)). Converted Classic items carry exactly one percent's worth: 557 of the 772 crit items in the sim's item database have exactly 14 crit rating ([db.json](https://github.com/wowsims/forever/blob/master/assets/database/db.json)). The level-60 conversions and the boss caps are:

| Stat | Rating per 1% at 60 | Typical item value | Cap vs a level-63 boss |
|---|---|---|---|
| Hit | 10 | 10 (264 items) | 8% melee/ranged specials (6% with 305 weapon skill); 17% spells and poisons; 27% dual-wield white swings |
| Crit | 14 | 14 (557 items) | none |
| Haste | 10 | 10–20 | none |
| Expertise | 10 | 9–12 (72 items) | 6.5% from behind; 14% for tanks in front (CheapUpgrades) |
| Dodge / Parry / Block | 12 / 15 / 5 | 12 / 15 / 5–15 | none |
| Defense | 1 rating = 1 skill point | 4–9 | 440 = uncrittable (gear needs 120 after Anticipation's +20) |

Sources for the caps: [Bisbeard](https://forever.bisbeard.com/guides/stat-caps-and-weights), [Icy Veins Forever Fire Mage](https://www.icy-veins.com/wow-forever/fire-mage-ranged-dps-pve-stat-priority), [timesaver Fury](https://timesaver.gg/guides/wow-forever/warrior/fury/stats) and [CheapUpgrades Scoring.lua L527-583](AddOns/CheapUpgrades/Scoring.lua). Addon paths here and below are relative to the Forever `_forever_/Interface/AddOns` folder. Forever removed vanilla's guaranteed 1% spell miss, which is why the spell cap is 17% and not 16%. Against same-level mobs the caps are 5% for melee and 4% for spells ([CheapUpgrades Scoring.lua](AddOns/CheapUpgrades/Scoring.lua)).

### What the tooltip and the item-stat API return

The tooltip shows a percent, not a rating. Wowhead's Forever tooltip API renders Devilsaur Gauntlets as "Improves your chance to get a critical strike by 1.0%" ([Wowhead tooltip API](https://nether.wowhead.com/forever/tooltip/item/15063)). GearQuestForever ships a Wowhead audit of **2,137 Forever tooltips**, which contains:

| Line type | Count |
|---|---|
| Unified crit lines | 659 |
| Unified hit lines | 325 |
| "Increases your attack speed and casting speed by N%" (haste) | 101 |
| "Reduces chance to be Dodged or Parried by N%" (expertise) | 67 |
| Lines containing "Rating" | 0 |
| "With spells" hit or crit lines, outside set bonuses | 0 |

Source: [Data.ForeverAudit.generated.lua](AddOns/GearQuestForever/_generated/Data.ForeverAudit.generated.lua).

The item-stat API is different. Two addons written for this client say `GetItemStats` still reports the rating. GearQuest: "14 crit rating is 1% crit … that rating is not a second bonus" ([GearQuest Compare.lua L774-818](AddOns/GearQuestForever/Compare.lua)). CheapUpgrades: "Forever's GetItemStats reports '+1% crit' as a rating of 14" ([CheapUpgrades Engine.lua L104-112](AddOns/CheapUpgrades/Engine.lua)). One guide's claim that items print "+14 Critical Strike" ([Aggroly](https://aggroly.com/wow/forever/guides/stat-ratings-explained/)) conflicts with the audit. It is outweighed by the audit and by two addons in active use.

**One question is unresolved: whether ratings scale with level.** CheapUpgrades says the table is "the same at every level". DoesItDiePlus says "the percentage it makes depends on the level" and converts live with `GetCombatRatingBonusForCombatRatingValue` ([StatsInfo.lua L640-655](AddOns/UsefulPlatesAndTooltips/Modules/StatsInfo/StatsInfo.lua)). MetaBot agrees that "at lower levels a rating can be worth more".

### The recommended unit is per 1%

Weights should be given **per 1% for hit, crit, haste, expertise, dodge, parry and block, and per point for everything else**, for four reasons:

1. That is the number the player sees on the tooltip.
2. It is the unit of Pawn on Forever, GearQuest, CheapUpgrades, timesaver and Swing Timer ([CheapUpgrades Scoring.lua L629-632](AddOns/CheapUpgrades/Scoring.lua)).
3. It reads naturally in the weight editor: "1% hit = 50 attack power".
4. If ratings do scale with level, the tooltip percent and the live conversion API already include the character's level, while fixed level-60 constants would not.

To convert a WoWSims or DoesItDiePlus weight, multiply the per-rating value by the rating per 1%: ×10 for hit, haste and expertise, ×14 for crit, ×12 dodge, ×15 parry and ×5 block. Defense needs no conversion.

Because one rating feeds every pool, **casters and healers must weight the unified HIT and CRIT keys**. Every audited hit and crit line is unified, and both DoesItDiePlus and StatLogic credit an item's hit and crit to the melee and spell pools alike ([Weights.lua L1-27](AddOns/UsefulPlatesAndTooltips/Modules/StatsInfo/Weights.lua); [StatLogic Camelot locale](AddOns/StatLogic/locales/enUS/Camelot.lua)). The current Core.lua already does this: its `CAST` and `HEALER` presets weight `HIT` and `CRIT`. Its fallback sentences already read decimal percents ("([%d%.]+)%%") and Forever's haste ("attack speed and casting speed by") and expertise ("Dodged or Parried by") lines ([Core.lua L146-147, L242-248](/home/p1r/kod/cheapUpgrades/auctionsquire-project/AuctionSquire/Core.lua)).

### The remaining item-reader defect

`S.ReadItem` keeps the higher of the tooltip value and the `C_Item.GetItemStats` value for each stat ([Core.lua L292-329](/home/p1r/kod/cheapUpgrades/auctionsquire-project/AuctionSquire/Core.lua)). On Forever the tooltip says 1.0 and the API says 14, so the maximum picks the rating. Items read through `C_TooltipInfo.GetItemKey` have no link, so no item stats, and stay in percent. **The same stat therefore lands in units 10–15 times apart depending on how the item was read.** No single weight table can be right for both.

The fix is to read the percent stats from the tooltip. When only the API has a stat, divide the rating by the rating per 1%, or convert it with `GetCombatRatingBonusForCombatRatingValue` in a `pcall`, which is DoesItDiePlus's approach. Never take the maximum across the two sources. GearQuest and CheapUpgrades both describe that double reading as a bug they fixed ([GearQuest Compare.lua L774-818](AddOns/GearQuestForever/Compare.lua); [CheapUpgrades Engine.lua L104-112](AddOns/CheapUpgrades/Engine.lua)). One more check needs the client. Forever's `ITEM_MOD_*` wording ("Increases your critical strike by %s.") differs from the audited line ("Improves your chance to get a critical strike by 1.0%"). Which of the two reads first, `GAME_RULES` or the fallback sentences, depends on what the live tooltip prints.

## WoWSims Forever measures 18 of 28 specs; guides fill the rest

**WoWSims Forever is the primary source.** It is an open simulator, updated almost daily. Its presets in `ui/specs/<class>/<spec>/presets.ts` give measured weights for every Warrior, Rogue and Hunter build, plus Retribution, Enhancement, Elemental, Balance, Cat, Bear, Shadow and both priest healing specs ([wowsims/forever ui/specs](https://github.com/wowsims/forever/tree/master/ui/specs)).

| Unit | Normalization |
|---|---|
| Per rating point | AP = 1 for melee, Spell Damage = 1 for casters, Healing = 1 for healers, Agility = 1 for hunters. Feral and Bear use raw DPS units |

**Ten specs have no preset** (`epWeights: new Stats()`): all three Mage specs, all three Warlock specs, Holy and Protection Paladin, and Restoration Shaman and Druid ([mage spec.ts](https://github.com/wowsims/forever/blob/master/ui/specs/mage/dps/spec.ts); [warlock spec.ts](https://github.com/wowsims/forever/blob/master/ui/specs/warlock/dps/spec.ts)). Many presets also have two versions, "Pre-BiS" and "BiS". The Pre-BiS sets are closer to what an auction-house buyer wears. Several presets lower hit to just under the cap, so that hit is measured at its below-cap value. Examples: Ret measures "1% under" the 8% and 6.5% caps, and hunters measure "with 20 hit rating taken off" ([ret presets](https://github.com/wowsims/forever/blob/master/ui/specs/paladin/retribution/presets.ts); [hunter presets](https://github.com/wowsims/forever/blob/master/ui/specs/hunter/dps/presets.ts)).

Four downstream sources cross-check the sim, and they agree well where they overlap:

| Source | What it is | Units | Overlap check |
|---|---|---|---|
| **DoesItDiePlus** (installed as UsefulPlatesAndTooltips) | Unrounded ForeverSim weights from wowsims v1.0.61 (2026-12-15), all 9 classes; healers are its own heuristic ([Weights.lua L1-27](AddOns/UsefulPlatesAndTooltips/Modules/StatsInfo/Weights.lua)) | Per rating | Affliction crit 0.74 and hit 0.59 per rating; Bisbeard has 0.75 and 0.59 |
| **Bisbeard** | Top five weights for 28 specs; credits "WoWSims Forever v1.0.56", likely a typo for an older build ([Bisbeard](https://forever.bisbeard.com/guides/stat-caps-and-weights)) | WoWSims' scale (Cat Str 2.44, weapon DPS 8.88) | Matches the sim's normalized Cat values exactly |
| **Swing Timer** | 20,000 fights per stat on WoWSims commit 53e2b3e; healers on a patched group-healing sim ([Swing Timer](https://swingtimer.com/wow-forever/stat-weights/)) | Per 1% | Arms crit 37.2 per 1%; WoWSims BiS Arms gives 2.54 × 14 = 35.6 |
| **Pawn Forever** | Combines GearQuest Forever's survival values with WoWSims combat values copied at commit 9d41fb0 (2026-12-08) ([sim_weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/tools/sim_weights.lua)) | Per 1% | Lags the sim: Hunter, Ret and Protection Warrior presets changed since (e.g. Turret haste 0.71 → 0.84 per rating) |

Three non-sim sources are useful only for gaps. **timesaver.gg** publishes rounded "Upgrade Finder" weights per 1% for every Forever spec, dated 2026-12-01 and re-verified after hotfixes. Its physical numbers look like a template: 1% hit = 47, 1% crit = 27 and 1 weapon DPS = 14 for Fury, Combat and Marksmanship alike ([timesaver Fury](https://timesaver.gg/guides/wow-forever/warrior/fury/stats); [timesaver Combat](https://timesaver.gg/guides/wow-forever/rogue/combat/stats); [timesaver MM](https://timesaver.gg/guides/wow-forever/hunter/marksmanship/stats)). It says itself that "Healers and tanks are not simulated" ([timesaver Holy Priest](https://timesaver.gg/guides/wow-forever/priest/holy/stats)). **GearQuestForever's** level-60 table is a spreadsheet with TBC lineage. It carries a known inconsistency (Protection hit "25 and crit 42" in the sheet, 25 and 7.5 shipped), so it is the weakest source ([Compare.lua L308-312](AddOns/GearQuestForever/Compare.lua)). **Icy Veins Forever** gives priorities only.

The sources split in three places, and the tables below take a side in each:

1. **Hit** depends on where each preset's gear sits relative to the cap. The sim's Fury Pre-BiS hit is 16.9 AP per 1%, against 51.9 from Bisbeard.
2. **Casters' mana stats.** The sims fight short, buffed encounters, so they price MP5 near zero (Elemental 0.04 spell power), while timesaver uses 1.0.
3. **Tank avoidance.** The sim values 1% dodge at 0.9–2.9 Stamina, and 0 for Bear. GearQuest values it at 7.8–8.7.

**Classic Era values are not used.** The only numeric Era weights are wowsims/classic caster EPs, per 1% with spell power = 1:

| Spec | 1% hit | 1% crit | Intellect |
|---|---|---|---|
| Mage | 18.59 | 13.91 | 0.49 |
| Warlock | 12.79 | 7.92 | 0.23 |
| Shadow Priest | 5.51 | 5.99 | 0.16 |
| Balance Druid | 11.75 | 7.5 | 0.16 |
| Elemental Shaman | 12.37 | 7.57 | 0.14 |

Source: [wowsims/classic mage sim.ts](https://github.com/wowsims/classic/blob/master/ui/mage/sim.ts). Some of these are contaminated by Season of Discovery: the Shadow crit carries a comment about the SoD rune Despair ([shadow_priest sim.ts](https://github.com/wowsims/classic/blob/master/ui/shadow_priest/sim.ts)). Its healer EPs are placeholders: Holy Paladin and Restoration Druid share identical numbers with MP5 at 0. No Era physical EPs were found. The mechanics have also moved:

| Mechanic | Classic Era | Forever |
|---|---|---|
| Spell hit cap vs bosses | 16%, with a 1% floor | 17%, no floor |
| Arcane Mind | +10% mana | +10% Intellect |
| Meditation (in-cast regen) | 15% | 50% |

Sources: [Icy Veins Classic Mage](https://www.icy-veins.com/wow-classic/mage-dps-pve-stat-priority); [timesaver Arcane](https://timesaver.gg/guides/wow-forever/mage/arcane/stats).

## Hit below its cap outprices every other physical stat

The physical presets come from WoWSims master (2026-12-27), converted to per 1%. They use AP = 1, except hunters, where Agility = 1 because the sim measures them "in Agility". Neither sim gives Stamina or armor for damage dealers (rogues get 0.01). The tables take **Stamina 0.25 AP and armor 0.01 AP** from timesaver's Fury and Combat pages, and **Stamina 0.10 Agility** for hunters from Pawn Forever ([Pawn Forever Weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/Pawn_Forever/Weights.lua)).

| Spec (preset) | STR | AGI | AP | HIT <cap | HIT past cap | CRIT | HASTE | EXP | ARP | MH DPS | OH DPS | Other |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Arms (Pre-BiS) | 2.2 | 1.76 | 1 | 50.3 | ~1 | 32.5 | 12.9 | 15.7 | 0.46 | 16.7 | – | – |
| Fury (Pre-BiS) | 2.2 | 1.7 | 1 | ~50 ¹ | ~17 to 27% | 31.6 | 17.6 | 23.5 | 0.39 | 12.6 | 2.7 | – |
| Retribution (Unsealed Wrath) | 2.4 | 1.79 | 1 | 67.3 | ~4 (Holy spells) | 34.4 | 20.7 | 53.4 | 0.25 | 14.25 | – | INT 1.11, SP and HOLY 1.46, MP5 0.03 |
| Enhancement (Pre-Raid) | 2.2 | 1.54 | 1 | 77 | ~28 | 40.7 | 25.2 | 50.2 | 0.39 | 14.4 | – | INT 2.21, SPI 0.28, SP 1.38, FIRE and NATURE 0.69, spell pen 3.09 |
| Combat Rogue (Sinister Strike) | 1.1 | 1.96 | 1 | 24.2 | unmeasured ² | 23.8 | 17.2 | 25.5 | 0.41 | 10.6 | 2.9 | – |
| Assassination | 1.1 | 2.06 | 1 | 28.0 | unmeasured | 28.3 | 19.3 | 27.7 | 0.40 | 8.4 | 4.2 | – |
| Subtlety | 1.1 | 1.93 | 1 | 21.2 | unmeasured | 22.8 | 14.3 | 24.2 | 0.33 | 10.5 | 2.3 | – |
| Feral Cat (CatEp ÷ 0.2448) | 2.44 | 2.77 | 1 (= FAP) | 23.5 | ~0 | 30.3 | 8.5 | 22.5 | 0.34 | 8.9 ³ | – | INT 0.21, MP5 0.29 |
| Hunter ranged (Turret, MM build) | – | 1 | RAP 0.34 | 13.2 | ~0 | 12.2 | 8.4 | – | 0.12 | RDPS 3.3 ⁴ | – | INT 0.81, SPI 0.21, MP5 0.66 |
| Hunter melee (Survival) | 0.38 | 1 | AP 0.34, RAP 0.14 | 23.2 | unmeasured | 15.8 | 11.4 | 18.4 | 0.15 | 2.28 | 1.11 | INT 0.69, MP5 0.22 |

Sources: [warrior](https://github.com/wowsims/forever/blob/master/ui/specs/warrior/dps/presets.ts), [ret](https://github.com/wowsims/forever/blob/master/ui/specs/paladin/retribution/presets.ts), [enh](https://github.com/wowsims/forever/blob/master/ui/specs/shaman/enhancement/presets.ts), [rogue](https://github.com/wowsims/forever/blob/master/ui/specs/rogue/dps/presets.ts), [feral](https://github.com/wowsims/forever/blob/master/ui/specs/druid/feral_ep.ts), [hunter](https://github.com/wowsims/forever/blob/master/ui/specs/hunter/dps/presets.ts).

Notes to the table:

1. The sim's Fury Pre-BiS hit is 16.9, but that set already sits near the cap. Bisbeard (5.19 per rating = 51.9), the sim's commented-out two-hand Fury Pre-BiS (51.7) and timesaver (47) all put below-cap hit near 50.
2. Rogues keep hit value past 8%: white swings miss until 27% and poisons until 17% ([timesaver Combat](https://timesaver.gg/guides/wow-forever/rogue/combat/stats)). No source measures how much.
3. Feral weapon DPS is priced by both the sim and Bisbeard (8.86 vs 8.88). Whether form damage really scales with the weapon is unverified. Auction Squire's current Cat and Bear `DPS = 0` contradicts both.
4. The sim splits a bow's value: 2.63 per weapon-DPS point, plus an "average hit" pseudo-stat (0.21 per point of a shot's average damage). The addon sees only the DPS line. An average shot is weapon DPS × weapon speed, so a 3.0-speed bow adds about 0.21 × 3 ≈ 0.6 Agility per DPS, giving roughly 3.3. That matches the sim's own 3.29 from before the split (via Pawn Forever) and DoesItDiePlus's 3.13–3.30. This reconciliation is my own arithmetic.

The weights hold up against Forever's conversions. Those are 2 AP per Strength for Warriors, Paladins, Shamans and Druids, 1 AP per Agility for Rogues, Hunters and Cats, 2 ranged AP per Agility for Hunters, and 1% crit per 20 Agility (29 for Rogues, 52.9 for Hunters) ([StatLogic CamelotLogic.lua L63-138](AddOns/StatLogic/CamelotLogic.lua); [Warcraft Tavern](https://www.warcrafttavern.com/forever/guides/stats/)). Three checks:

| Spec | Expected Agility weight | Sim |
|---|---|---|
| Rogue | 1 AP + 23.8 / 29 = 1.82 | 1.96 |
| Warrior | 31.6 / 20 = 1.58 | 1.7 |
| Cat Strength | 2 AP × 1.1 (Heart of the Wild) = 2.2 | 2.44 (the remaining 10% is probably a raid buff) |

**The hit column is the reason a flat table misleads.** The sim's two-hand Fury preset falls from 51.7 AP per 1% below the cap to 1.3 once capped ([warrior presets](https://github.com/wowsims/forever/blob/master/ui/specs/warrior/dps/presets.ts)). DoesItDiePlus keeps 34% of Fury's value past 8%, and Swing Timer's capped Fury figure (17.7) agrees with both ([Weights.lua L632](AddOns/UsefulPlatesAndTooltips/Modules/StatsInfo/Weights.lua); [Swing Timer](https://swingtimer.com/wow-forever/stat-weights/)). Most leveling and fresh-60 characters are well under 8%, so the below-cap column is the right default.

The addon can do better by summing worn hit plus talent hit (DoesItDiePlus reads `GetHitModifier` and `GetSpellHitModifier`). It should then apply the full value up to the cap and the past-cap value beyond it ([Effects.lua L94-105](AddOns/UsefulPlatesAndTooltips/Modules/StatsInfo/Effects.lua)). Below 60, timesaver scales hit and crit weights by level ÷ 60 in five-level brackets, and CheapUpgrades by max(0.3, level ÷ 60). Those are the only sourced leveling adjustments ([timesaver Shadow](https://timesaver.gg/guides/wow-forever/priest/shadow/stats); [CheapUpgrades Scoring.lua L474-480](AddOns/CheapUpgrades/Scoring.lua)).

Two smaller points. Weapon skill is worth 31.7 AP per point to Ret, but only 21 items carry it ([db.json](https://github.com/wowsims/forever/blob/master/assets/database/db.json)). Off-hand weapon DPS is worth **21–49% of main-hand DPS** in the sims (Fury 2.66 vs 12.59, Combat 2.93 vs 10.57, Assassination 4.16 vs 8.44). Auction Squire's `S.Score` halves `DPS` for off-hands ([Core.lua L350](/home/p1r/kod/cheapUpgrades/auctionsquire-project/AuctionSquire/Core.lua)), which overvalues them for Fury and Combat. A separate `ODPS` key fixes that.

### Tanks

Tanks are where the sources diverge most. WoWSims blends threat with TMI ("ranked on DPS against TMI on Onyxia"), while GearQuest's survival model prices avoidance three to four times higher ([prot warrior presets](https://github.com/wowsims/forever/blob/master/ui/specs/warrior/protection/presets.ts)). The table normalizes everything to Stamina = 1 and offers both models for Protection Warriors:

| Stat (Sta = 1) | Prot Warrior, threat/TMI (WoWSims BiS Balanced, default) | Prot Warrior, survival (Pawn Forever) | Prot Paladin (timesaver ÷ 2) | Bear (WoWSims feralbear ÷ 1.111) |
|---|---|---|---|---|
| STR / AGI | 0.548 / 0.574 | 0.548 / 0.504 | 0.20 / 0.25 | 0.413 / 0.396 |
| AP (FAP) | 0.235 | 0.235 | – | 0.188 |
| HIT % (below cap) | 5.91 | 5.23 | 10.5 | 6.60 |
| CRIT % | 5.97 | 5.23 | 6 | 4.35 |
| HASTE % | 2.43 | 2.26 | – | 1.34 |
| EXP % | 6.87 | 17.9 | – | 19.3 |
| DEF per point | 0.435 | 0.944 | 0.75 | 1.68 |
| DODGE % / PARRY % | 2.09 / 2.87 | 8.67 / 10.0 | 7.5 / 7.5 | 2.41 / – |
| BLOCK % / BLOCKV | 0 / 0.826 | 0.667 / 0.778 | 4 / 0.15 | – |
| ARMOR | 0.070 | 0.067 | 0.025 | 0.182 |
| Weapon DPS | 1.15 | 1.2 | 1.5 | 2.63 |
| SP / HOLY / INT | – | – | 0.5 / 0.5 / 0.05 | – |

Sources: [Pawn Forever](https://github.com/turlockmike/pawn-forever/blob/HEAD/Pawn_Forever/Weights.lua); [timesaver Prot Paladin](https://timesaver.gg/guides/wow-forever/paladin/protection/stats); [feralbear ep.ts](https://github.com/wowsims/forever/blob/master/ui/specs/druid/feralbear/ep.ts).

Expertise and hit swing hard with the gear set. Across the sim's four Protection Warrior presets, expertise runs from **6.9 to 30.9 Stamina per 1%**. Hit is 5.91 only because the default set "sits at 7.3% hit, under the 8% cap". The sim gives block chance 0 in every Protection Warrior preset, and Swing Timer finds Defense *negative* in threat terms ([Swing Timer](https://swingtimer.com/wow-forever/stat-weights/)); neither explains why.

Protection Paladin has no sim preset, so it falls back to timesaver. CheapUpgrades' own tank sim lands between the two models: dodge 5.5, parry 5.8, block 2.4 ([PureSimData.lua](AddOns/CheapUpgrades/PureSimData.lua)). Forever's extra **Enhancement Tank** build has only a GearQuest-derived scale (Stamina 1, dodge 7.8, parry 8.25, defense 0.85, crit 4.9, hit 3.75, weapon DPS 4) ([Pawn Forever Weights.lua](https://github.com/turlockmike/pawn-forever/blob/HEAD/Pawn_Forever/Weights.lua)).

## Casters agree on hit and crit but split on mana

For damage casters the sims agree closely on throughput. With spell power = 1, 1% hit runs **11.5–16.3** for every spec except Affliction (5.9), and 1% crit runs **8.5–14**. Swing Timer's independent range is 7.7–14.6 for crit ([Swing Timer](https://swingtimer.com/wow-forever/stat-weights/)). The table takes throughput from WoWSims where a preset exists (Shadow, Elemental, Balance) and from DoesItDiePlus's ForeverSim rows for Mages and Warlocks, converted per 1%. Spell penetration comes from the sim, or from Bisbeard where the sim is silent. Spell penetration ranks among the top weights for most casters because bosses resist; one point is about 0.185% damage against an unresisted target at 60 ([Icy Veins Forever Shadow](https://www.icy-veins.com/wow-forever/shadow-priest-ranged-dps-pve-stat-priority)).

| Spec | Source | HIT % | CRIT % | HASTE % | School keys | Spell pen | Sim INT / SPI / MP5 | Sustain used (INT / SPI / MP5 / STA) | Wand DPS |
|---|---|---|---|---|---|---|---|---|---|
| Shadow Priest | WoWSims | 12.0 | 13.9 | ~0 | SHADOW 1 | 2.49 | 0.26 / – / 0.01 | 0.45 / 0.40 / 1 / 0.25 | 3 |
| Elemental | WoWSims | 11.8 | 8.5 | 12.3 | NATURE 0.69, FIRE 0.31 | 1.81 | 0.19 / 0.02 / 0.04 | 0.40 / 0.25 / 1 / 0.25 | – |
| Balance | WoWSims | 11.5 | 10.1 | 10.0 | ARCANE 0.62, NATURE 0.38 | 1.94 (Bisbeard) | 0.23 / 0.02 / 0.08 | 0.40 / 0.25 / 1 / 0.25 | – |
| Arcane Mage | ForeverSim | 15.5 | 9.7 | 7.3 | ARCANE 0.89, FIRE 0.11 | 2.66 (Bisbeard) | 0.90 / 0.19 / 0.16 | 0.90 / 0.25 / 1 / 0.25 | 2 |
| Fire Mage | ForeverSim | 14.9 | 14.0 | 8.4 | FIRE 0.88, ARCANE 0.12 | 2.39 (Bisbeard) | 0.72 / 0.43 / 0.69 | 0.72 / 0.43 / 1 / 0.25 | 2 |
| Frost Mage | ForeverSim | 16.3 | 10.2 | 9.7 | FROST 1 | 2.25 (Bisbeard) | 0.26 / 0.15 / 0.19 | 0.40 / 0.25 / 1 / 0.25 | 2 |
| Affliction | ForeverSim | 5.9 | 10.4 | 4.2 | SHADOW 1 | – | 0.30 / – / 0.32 | 0.40 / 0.30 / 1 / 0.30 | 2 |
| Demonology | ForeverSim | 13.3 | 9.8 | 8.7 | SHADOW 0.91, FIRE 0.09 | 1.40 (Bisbeard) | 0.38 / 0.18 / 0.35 | 0.40 / 0.30 / 1 / 0.35 | 2 |
| Destruction | ForeverSim | 10.7 | 9.8 | 7.9 | FIRE 0.65, SHADOW 0.35 | 1.43 (Bisbeard) | 0.29 / 0.11 / 0.26 | 0.40 / 0.30 / 1 / 0.25 | 2 |

Sources: [shadow](https://github.com/wowsims/forever/blob/master/ui/specs/priest/dps/presets.ts), [elemental](https://github.com/wowsims/forever/blob/master/ui/specs/shaman/elemental/presets.ts), [balance](https://github.com/wowsims/forever/blob/master/ui/specs/druid/balance/presets.ts), [ForeverSim rows in DoesItDiePlus Weights.lua L187-564](AddOns/UsefulPlatesAndTooltips/Modules/StatsInfo/Weights.lua), [Bisbeard](https://forever.bisbeard.com/guides/stat-caps-and-weights).

The two sources disagree on mana. The sims run short, raid-buffed boss fights, so they price **MP5 at 0.01–0.69 and Spirit near zero**. timesaver's leveling-minded tables use MP5 1.0, Spirit 0.25–0.40 and Stamina 0.25–0.35 ([timesaver Fire](https://timesaver.gg/guides/wow-forever/mage/fire/stats); [timesaver Affliction](https://timesaver.gg/guides/wow-forever/warlock/affliction/stats)). Auction Squire's users are mostly leveling and drinking between pulls. The "sustain used" column therefore takes, for each of Intellect, Spirit, MP5 and Stamina, **the higher of the sim value and timesaver's**. That is a synthesis rule, not a measured value.

The rule keeps the sims' high Arcane and Fire Intellect. Arcane Blast turns 12% of Intellect into spell damage per stack, so Intellect is worth more to Arcane, as Swing Timer's 1.11 also shows ([timesaver Arcane](https://timesaver.gg/guides/wow-forever/mage/arcane/stats)). Fire's 0.72 is an outlier against Swing Timer's 0.19–0.55 for most builds and should be treated as low-confidence. One input to Intellect's value is also disputed. The sim and StatLogic agree on about **59–61 Intellect per 1% spell crit** at 60 ([StatLogic CamelotLogic.lua L156-216](AddOns/StatLogic/CamelotLogic.lua)), but Icy Veins says 54 for Mages and Paladins ([Icy Veins Forever Fire](https://www.icy-veins.com/wow-forever/fire-mage-ranged-dps-pve-stat-priority)).

The presets also assume each spec's hit talents, which set how much hit gear must supply against a boss ([timesaver Frost](https://timesaver.gg/guides/wow-forever/mage/frost/stats); [Icy Veins Forever Balance](https://www.icy-veins.com/wow-forever/balance-druid-ranged-dps-pve-stat-priority)):

| Spec and hit talent | Hit needed from gear |
|---|---|
| Frost and Arcane, Precision 3/3 | 11% |
| Fire, Precision 2/3 | 13% |
| Shadow, Shadow Focus 5/5 | 12% |
| Warlocks, Suppression 5/5 | 12% |
| Balance, Nature's Reach 2/2 | 13% |
| Elemental, Tidal Focus 5/5 | 12% |

Against same-level mobs, "5/5 Suppression already caps you". For solo play below 60, caster hit is worth far less than the table says ([timesaver Affliction](https://timesaver.gg/guides/wow-forever/warlock/affliction/stats)).

### Healers

Healers have no reliable sim. Only the two priest specs have WoWSims presets. Holy (raid) gives crit 3.2 per 1%, haste 4.8, Intellect 0.30, Spirit 0.25 and MP5 0.60. Discipline (raid) gives crit 6.7, haste 1.0, Intellect 0.20 and MP5 0.19 ([priest healer presets](https://github.com/wowsims/forever/blob/master/ui/specs/priest/healer/presets.ts)). The other healers rely on models, and the models disagree mostly on what mana is worth:

| Source | Intellect value, in healing points | MP5 |
|---|---|---|
| timesaver | 0.40–0.60 | – |
| Swing Timer's patched group-healing sim | 0.73–1.35 | – |
| CheapUpgrades' healer model | capped at 2.0 | 1.96–3.78 |
| Bisbeard | 1.23–2.5 | 1.81–2.68 (units unstated) |

Sources: [Swing Timer](https://swingtimer.com/wow-forever/stat-weights/); [CheapUpgrades Scoring.lua L159-231](AddOns/CheapUpgrades/Scoring.lua); [Bisbeard](https://forever.bisbeard.com/guides/stat-caps-and-weights). DoesItDiePlus uses one heuristic row for all four non-Discipline healers, so it adds no information.

For a consistent method across all five healers, the table uses timesaver, with Healing = 1. Healing-plus-damage items count fully, through the addon's existing `SPELL_POWER → {SP, HEAL}` mapping, and damage-only power counts zero.

| Spec | 1% crit | INT | SPI | MP5 | STA | HASTE | Note |
|---|---|---|---|---|---|---|---|
| Holy Priest | 6 | 0.60 | 0.40 | 1.2 | 0.25 | 4.8 (WoWSims) | Spirit includes Spiritual Guidance |
| Discipline Priest | 7 | 0.60 | 0.50 | 1.0 | 0.25 | 1.0 (WoWSims) | Divine Aegis raises crit |
| Holy Paladin | 8 | 0.60 | 0.30 | 1.0 | 0.25 | unscored | Icy Veins ranks Int > Crit > Healing |
| Restoration Shaman | 10 | 0.50 | 0.30 | 0.80 | 0.25 | unscored | Water Shield turns crits into mana |
| Restoration Druid | 10 | 0.40 | **1.00** | 0.80 | 0.25 | unscored | Bloom heals for 100% of Spirit; 0.40 without it |

Sources: [timesaver Holy Priest](https://timesaver.gg/guides/wow-forever/priest/holy/stats), [Discipline](https://timesaver.gg/guides/wow-forever/priest/discipline/stats), [Holy Paladin](https://timesaver.gg/guides/wow-forever/paladin/holy/stats), [Restoration Shaman](https://timesaver.gg/guides/wow-forever/shaman/restoration/stats), [Restoration Druid](https://timesaver.gg/guides/wow-forever/druid/restoration/stats); [Icy Veins Forever Holy Paladin](https://www.icy-veins.com/wow-forever/holy-paladin-healer-pve-stat-priority).

Every simulated or modelled source rates Intellect and MP5 higher than timesaver. A healer who runs out of mana before the boss dies should raise Intellect toward 1.0 and MP5 toward 2, which is inside Swing Timer's simulated range. timesaver itself says throughput stats win when "fights are short and you finish with mana left", and mana stats when you "run dry before the boss dies" ([timesaver Holy Priest](https://timesaver.gg/guides/wow-forever/priest/holy/stats)).

## Talents carry up to half of a stat's value

Every preset above assumes a specific talent build. Forever's rebuilt trees contain talents that convert one stat into another, so a player missing one can see a stat's worth cut by half or more. Hunters have the clearest example, **Careful Aim** (Marksmanship, 5 ranks): "+20% / 40% / 60% / 80% / 100% of your Intellect" as attack power. It is not a vanilla talent; its spell ID is new. The sim applies it to both melee and ranged attack power, and StatLogic models it the same way, although the tooltip says only "Attack Power" ([talents_marksmanship.go](https://github.com/wowsims/forever/blob/master/sim/hunter/talents_marksmanship.go); [StatLogic CamelotLogic.lua L399-408](AddOns/StatLogic/CamelotLogic.lua)). The IDs below come from CheapUpgrades (trait definition IDs), StatLogic (trait node IDs) and WoWSims (spell IDs) ([TalentData.lua L13-36](AddOns/CheapUpgrades/TalentData.lua); [CamelotLogic.lua L218-948](AddOns/StatLogic/CamelotLogic.lua); [tooltips.json](https://github.com/wowsims/forever/blob/master/assets/database/tooltips.json)).

| Talent (class, ranks) | Effect per rank | Definition ID | Node ID | In the presets? | Weight with vs without |
|---|---|---|---|---|---|
| Careful Aim (Hunter, 5) | 20% of Int → AP and RAP | 134473 | 105008 | 5/5 in all hunter builds | Ranged INT 0.81 → **0.47** without; Melee 0.69 → 0.21 |
| Mental Dexterity (Shaman, 3) | 33% of Int → AP | 134216 | 104755 | 3/3 | Enhancement INT 2.21 → **1.11** without |
| Mental Quickness (Shaman, 2) | 15% of Int → spell damage and healing | 134205 | 104744 | 2/2 | Also without it: → 0.65 |
| Champion of the Light (Paladin, 5) | 12% of Int → spell damage | 142634 | 110882 | 5/5 | Ret INT 1.11 → **0.15** without |
| Spiritual Guidance (Priest, 5) | Spirit → healing 5% per rank (25% at 5/5); damage up to 8% | 135383 | 105853 | timesaver Holy | Holy SPI 0.40 → ~0.15 without |
| Natural Instinct (Druid, 2) | 12% / 25% of Int → healing | 134411 | 104950 | Cat and Bear builds | Adds 0.25 × HEAL to Int |
| Heart of the Wild (Druid, 5) | Int +2%; Cat Str +2%; Bear Sta +4% | 134419 | 104958 | 5/5 Cat and Bear | Cat STR 2.44 → 2.22 without; Bear: every non-Sta weight × 1/1.2 |
| Divine Strength (Paladin, 5) | Str +2% | 145961 | 113630 | 5/5 Ret | Ret STR 2.4 → 2.18 without |
| Divine Intellect, Ancestral Knowledge, Arcane Mind, Mental Strength (5 each) | Int +2% | 134827, 134217, 135330, 135367 | 105332, 104756, 105800, 105837 | varies | INT × (1 + 0.02 × rank) |
| Lightning Reflexes (Hunter, 5) | Agi +3% | 142605 | 110859 | only the Weave build | AGI × 1.15 when taken |
| Living Spirit (Druid, 3) / Toughness (Shaman, 5) / Demonic Embrace (Warlock, 5) | Spi +5% / Sta +2% / Sta +3% | 134372 / 134207 / 135438 | 104911 / 104746 / 105907 | varies | Multiply that stat's weight |

The "without" values are my arithmetic. Each removes the talent's contribution, weighted by the target stat's weight in the same preset. Two examples:

| Spec | Starting INT | Removed contribution | INT without the talent |
|---|---|---|---|
| Ranged hunter (Careful Aim) | 0.81 | 1.0 × RAP 0.34 (the turret preset prices melee AP at 0) | 0.47 |
| Ret (Champion of the Light) | 1.11 | 0.6 × spell damage 1.46 × 1.1 Divine Intellect | 0.15 |

Two max-rank conflicts surfaced. Both CheapUpgrades and StatLogic list 10% for Mental Strength and 60% for Champion of the Light, against 15% and 100% in one tooltip summary. Spiritual Guidance's damage share is 8% at 5/5 per timesaver's Forever data and CheapUpgrades, while StatLogic's 25% looks wrong ([timesaver Holy Priest](https://timesaver.gg/guides/wow-forever/priest/holy/stats); [CamelotLogic.lua L645-662](AddOns/StatLogic/CamelotLogic.lua)).

Hit talents move the cap instead of the weight. Each lowers the hit gear must supply:

| Hit talent | Hit per rank | Definition ID |
|---|---|---|
| Rogue Precision | 1% | 135267 |
| Paladin Precision | 1% | 135163 |
| Surefooted | 1% | 134452 |
| Mage Precision (spells only) | 2% | 135308 |
| Suppression | 1% | 135456 |
| Tidal Focus | 1% | 134190 |
| Nature's Reach | 2% | 134390 |
| Maelstrom Weapon (spells) | 9% at 5/5 | – |
| Furious Precision (off-hand only) | 10% at 3/3 | – |

Source: [TalentData.lua](AddOns/CheapUpgrades/TalentData.lua). Forever's Rogue Precision tops out at 3%, against Classic's 5%, so a Forever rogue needs 5% hit from gear.

The talents decoded from each sim build ([mm.siml](https://github.com/wowsims/forever/blob/master/ui/specs/hunter/dps/builds/mm.siml); [unsealed_wrath.siml](https://github.com/wowsims/forever/blob/master/ui/specs/paladin/retribution/builds/unsealed_wrath.siml); [enhancement defaults.siml](https://github.com/wowsims/forever/blob/master/ui/specs/shaman/enhancement/defaults.siml); [feralcat presets](https://github.com/wowsims/forever/blob/master/ui/specs/druid/feralcat/presets.ts)):

| Preset | Talents assumed |
|---|---|
| Hunter Turret | Careful Aim 5/5, Lethal Attacks 5/5; no Surefooted or Lightning Reflexes |
| Hunter Survival melee | Careful Aim, Surefooted 3/3, Savage Strikes 2/2 |
| Enhancement | Ancestral Knowledge 5/5, Mental Dexterity 3/3, Mental Quickness 2/2, Maelstrom Weapon 5/5 |
| Ret | Divine Strength, Divine Intellect and Champion of the Light at 5/5, Precision 3/3, Conviction 3/3 |
| Cat | Heart of the Wild 5/5, Nature's Reach 1/2, no Thick Hide |
| Bear | The Cat talents plus Thick Hide 3/3 |
| Rogues | Malice 5/5, Precision 3/3 in most builds |
| Warriors | Not decoded |

CheapUpgrades shows a working way to retarget weights. First remove the reference build's talents: `own = w / refMult − Σ refConv × weight(target)`. Then apply the player's: `new = yourMult × (own + Σ yourConv × weight(target))`. It does this only when the spec's tree is the player's main tree ([Scoring.lua L770-870](AddOns/CheapUpgrades/Scoring.lua)).

### Reading talents in the Forever client

Forever's own talent frame (Camelot) uses Trait configs. It gets its config from `C_SpecializationInfo.GetCombatConfigIDForSpecGroup(C_SpecializationInfo.GetActiveSpecGroup())`, and dual spec is supported ([Camelot ClassTalentsFrame](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_PlayerSpells/Camelot/ClassTalents/Blizzard_ClassTalentsFrame.lua)). The documented `C_Traits` chain works like this ([SharedTraitsDocumentation.lua](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_APIDocumentationGenerated/SharedTraitsDocumentation.lua)):

1. `GetConfigInfo(configID)` returns `treeIDs`.
2. `GetTreeNodes(treeID)` lists the tree's nodes.
3. `GetNodeInfo(configID, nodeID)` gives `activeRank`, `ranksPurchased` and `activeEntry.entryID`.
4. `GetEntryInfo(configID, entryID)` gives `definitionID`.
5. `GetDefinitionInfo(definitionID)` gives `spellID`.

The legacy global `GetTalentInfo(tab, index)` exists only as a deprecated Lua wrapper. That wrapper's TOC allows the `classic` and `standard` game types but not `camelot`, so it is probably unavailable ([Deprecated_Specialization_Vanilla.lua](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization_Vanilla.lua)). CheapUpgrades, StatLogic and DoesItDiePlus all use the trait API. DoesItDiePlus warns that "on Forever those two configs can disagree across sessions/reloads": the combat config and `C_ClassTalents.GetActiveConfigID()`. It reads both and keeps the higher rank ([CastPrediction/Talents.lua L126-139](AddOns/UsefulPlatesAndTooltips/Modules/CastPrediction/Talents.lua)). A sketch that follows those addons (untested in game):

```lua
local function ReadTalentRanks()            -- returns { [definitionID] = rank }
    local ranks = {}
    local group = C_SpecializationInfo.GetActiveSpecGroup()
    local configs = { C_SpecializationInfo.GetCombatConfigIDForSpecGroup(group),
                      C_ClassTalents and C_ClassTalents.GetActiveConfigID() }
    for _, configID in pairs(configs) do
        local config = C_Traits.GetConfigInfo(configID)
        for _, treeID in ipairs(config and config.treeIDs or {}) do
            for _, nodeID in ipairs(C_Traits.GetTreeNodes(treeID) or {}) do
                local n = C_Traits.GetNodeInfo(configID, nodeID)
                local rank = n and math.max(n.ranksPurchased or 0, n.activeRank or 0) or 0
                local entryID = n and ((n.activeEntry and n.activeEntry.entryID) or (n.entryIDs and n.entryIDs[1]))
                local entry = rank > 0 and entryID and C_Traits.GetEntryInfo(configID, entryID)
                if entry and entry.definitionID then
                    ranks[entry.definitionID] = math.max(ranks[entry.definitionID] or 0, rank)
                end
            end
        end
    end
    return ranks
end
```

Re-read the talents after a short debounce on these events, which are the ones CheapUpgrades and StatLogic use: `PLAYER_ENTERING_WORLD`, `TRAIT_CONFIG_UPDATED`, `TRAIT_NODE_CHANGED`, `PLAYER_TALENT_UPDATE`, `CHARACTER_POINTS_CHANGED`, `ACTIVE_TALENT_GROUP_CHANGED` and `PLAYER_LEVEL_UP` ([Talents.lua L155-172](AddOns/CheapUpgrades/Talents.lua); [StatLogic.lua L1395-1426](AddOns/StatLogic/StatLogic.lua)). The same data removes Auction Squire's hand-picked spec. `C_SpecializationInfo.GetSpecializationInfo(i)` returns points spent as its 7th value. The tab IDs include Hunter 361 BM, 363 MM, 362 SV; Warrior 161 Arms, 164 Fury, 163 Prot; Druid 283 Balance, 281 Feral, 282 Restoration ([StatsInfo.lua L918-990](AddOns/UsefulPlatesAndTooltips/Modules/StatsInfo/StatsInfo.lua)). RatingBuster instead picks the tree with the most points spent through `C_Traits.GetGroupCurrencyInfo` ([RatingBuster.lua L60-108](AddOns/RatingBuster/RatingBuster.lua)).

## Drop-in presets for Core.lua, with their assumed talents

The table below rewrites `S.SPECS` in Auction Squire's own keys and in the units above. It assumes the `S.ReadItem` fix (percent stats in percent) and adds two keys: `ODPS` (off-hand weapon DPS, replacing the halving in `S.Score`) and `SPEN` (spell penetration). It also splits Warrior Damage into Arms and Fury, and Rogue Damage into three specs. `db.weights` is keyed by spec index ([Core.lua L337, L491](/home/p1r/kod/cheapUpgrades/auctionsquire-project/AuctionSquire/Core.lua)), so changing the list needs a one-time reset of saved weights.

```lua
-- Units: HIT CRIT HASTE EXP DODGE PARRY BLOCK per 1% (sim rating weights x 10/14/10/10/12/15/5).
-- DEF per defense point; DPS/ODPS/RDPS per weapon DPS; all else per point.
-- Reference = 1: AP (melee), AGI (hunters), STA (tanks), SP (casters), HEAL (healers).
-- HIT is the below-cap value. Talents in [brackets] are assumed; see the talent section.
S.SPECS = {
  WARRIOR = {
    { "Arms", { STR=2.2, AGI=1.76, STA=0.25, AP=1, HIT=50, CRIT=32.5, HASTE=12.9, EXP=15.7, ARP=0.46, DPS=16.7, ARMOR=0.01 } }, -- WoWSims Pre-BiS; past 8%: HIT ~1
    { "Fury", { STR=2.2, AGI=1.7, STA=0.25, AP=1, HIT=50, CRIT=31.6, HASTE=17.6, EXP=23.5, ARP=0.39, DPS=12.6, ODPS=2.7, ARMOR=0.01 } }, -- past 8%: HIT ~17 to 27%
    { "Protection", { STA=1, STR=0.55, AGI=0.57, AP=0.235, HIT=5.9, CRIT=6.0, HASTE=2.4, EXP=6.9, ARP=0.10, DEF=0.44, DODGE=2.1, PARRY=2.9, BLOCK=0, BLOCKV=0.83, ARMOR=0.07, DPS=1.15 } },
    -- survival alternative (Pawn Forever): DEF=0.94, DODGE=8.7, PARRY=10, BLOCK=0.67, BLOCKV=0.78, EXP=17.9, HIT=5.2, CRIT=5.2
  },
  PALADIN = {
    { "Retribution", { STR=2.4, AGI=1.79, INT=1.11, STA=0.25, AP=1, SP=1.46, HOLY=1.46, HIT=67, CRIT=34.4, HASTE=20.7, EXP=53, ARP=0.25, MP5=0.03, DPS=14.25, ARMOR=0.01 } }, -- [Divine Str 5, Div Int 5, Champion of the Light 5, Precision 3]
    { "Protection", { STA=1, STR=0.20, AGI=0.25, INT=0.05, SP=0.5, HOLY=0.5, HIT=10.5, CRIT=6, DEF=0.75, DODGE=7.5, PARRY=7.5, BLOCK=4, BLOCKV=0.15, ARMOR=0.025, DPS=1.5 } }, -- timesaver, not simulated
    { "Holy", { HEAL=1, INT=0.60, SPI=0.30, MP5=1.0, CRIT=8, STA=0.25 } }, -- timesaver
  },
  HUNTER = {
    { "Ranged", { AGI=1, INT=0.81, SPI=0.21, STA=0.10, RAP=0.34, HIT=13.2, CRIT=12.2, HASTE=8.4, ARP=0.12, MP5=0.66, RDPS=3.3, ARMOR=0.003 } }, -- WoWSims Turret [Careful Aim 5: INT 0.47 without]
    { "Melee", { AGI=1, STR=0.38, INT=0.69, STA=0.10, AP=0.34, RAP=0.14, HIT=23.2, CRIT=15.8, HASTE=11.4, EXP=18.4, ARP=0.15, MP5=0.22, DPS=2.28, ODPS=1.11, RDPS=0.06, ARMOR=0.003 } }, -- [Careful Aim 5, Surefooted 3]
  },
  ROGUE = {
    { "Combat", { AGI=1.96, STR=1.1, STA=0.25, AP=1, HIT=24.2, CRIT=23.8, HASTE=17.2, EXP=25.5, ARP=0.41, DPS=10.6, ODPS=2.9, ARMOR=0.01 } },
    { "Assassination", { AGI=2.06, STR=1.1, STA=0.25, AP=1, HIT=28, CRIT=28.3, HASTE=19.3, EXP=27.7, ARP=0.40, DPS=8.4, ODPS=4.2, ARMOR=0.01 } },
    { "Subtlety", { AGI=1.93, STR=1.1, STA=0.25, AP=1, HIT=21.2, CRIT=22.8, HASTE=14.3, EXP=24.2, ARP=0.33, DPS=10.5, ODPS=2.3, ARMOR=0.01 } },
  },
  SHAMAN = {
    { "Enhancement", { STR=2.2, AGI=1.54, INT=2.21, SPI=0.28, STA=0.25, AP=1, SP=1.38, FIRE=0.69, NATURE=0.69, HIT=77, CRIT=40.7, HASTE=25.2, EXP=50.2, ARP=0.39, SPEN=3.09, DPS=14.4, ARMOR=0.01 } }, -- [Mental Dexterity 3, Mental Quickness 2, Anc. Knowledge 5]
    { "Elemental", { SP=1, NATURE=0.69, FIRE=0.31, HIT=11.8, CRIT=8.5, HASTE=12.3, SPEN=1.81, INT=0.40, SPI=0.25, MP5=1, STA=0.25, ARMOR=0.002 } },
    { "Restoration", { HEAL=1, INT=0.50, SPI=0.30, MP5=0.80, CRIT=10, STA=0.25 } },
  },
  DRUID = {
    { "Cat", { STR=2.44, AGI=2.77, INT=0.21, SPI=0.09, STA=0.25, AP=1, FAP=1, HIT=23.5, CRIT=30.3, HASTE=8.5, EXP=22.5, ARP=0.34, MP5=0.29, DPS=8.9, ARMOR=0.01 } }, -- [Heart of the Wild 5]
    { "Bear", { STA=1, STR=0.41, AGI=0.40, AP=0.19, FAP=0.19, HIT=6.6, CRIT=4.35, HASTE=1.34, EXP=19.3, ARP=0.07, DEF=1.68, DODGE=2.41, ARMOR=0.18, DPS=2.63 } }, -- [HotW 5, Thick Hide 3]
    { "Balance", { SP=1, ARCANE=0.62, NATURE=0.38, HIT=11.5, CRIT=10.1, HASTE=10, SPEN=1.94, INT=0.40, SPI=0.25, MP5=1, STA=0.25, ARMOR=0.002 } },
    { "Restoration", { HEAL=1, INT=0.40, SPI=1.00, MP5=0.80, CRIT=10, STA=0.25 } }, -- SPI 0.40 without Bloom
  },
  MAGE = {
    { "Frost", { SP=1, FROST=1, HIT=16.3, CRIT=10.2, HASTE=9.7, SPEN=2.25, INT=0.40, SPI=0.25, MP5=1, STA=0.25, RDPS=2, ARMOR=0.002 } },
    { "Fire", { SP=1, FIRE=0.88, ARCANE=0.12, HIT=14.9, CRIT=14.0, HASTE=8.4, SPEN=2.39, INT=0.72, SPI=0.43, MP5=1, STA=0.25, RDPS=2, ARMOR=0.002 } },
    { "Arcane", { SP=1, ARCANE=0.89, FIRE=0.11, HIT=15.5, CRIT=9.7, HASTE=7.3, SPEN=2.66, INT=0.90, SPI=0.25, MP5=1, STA=0.25, RDPS=2, ARMOR=0.002 } },
  },
  PRIEST = {
    { "Shadow", { SP=1, SHADOW=1, HIT=12, CRIT=13.9, HASTE=0, SPEN=2.49, INT=0.45, SPI=0.40, MP5=1, STA=0.25, RDPS=3, ARMOR=0.002 } },
    { "Holy", { HEAL=1, INT=0.60, SPI=0.40, MP5=1.2, CRIT=6, HASTE=4.8, STA=0.25, RDPS=1 } }, -- [Spiritual Guidance 5]
    { "Discipline", { HEAL=1, INT=0.60, SPI=0.50, MP5=1.0, CRIT=7, HASTE=1.0, STA=0.25, RDPS=2 } },
  },
  WARLOCK = {
    { "Affliction", { SP=1, SHADOW=1, HIT=5.9, CRIT=10.4, HASTE=4.2, INT=0.40, SPI=0.30, MP5=1, STA=0.30, RDPS=2, ARMOR=0.002 } },
    { "Demonology", { SP=1, SHADOW=0.91, FIRE=0.09, HIT=13.3, CRIT=9.8, HASTE=8.7, SPEN=1.40, INT=0.40, SPI=0.30, MP5=1, STA=0.35, RDPS=2, ARMOR=0.002 } },
    { "Destruction", { SP=1, FIRE=0.65, SHADOW=0.35, HIT=10.7, CRIT=9.8, HASTE=7.9, SPEN=1.43, INT=0.40, SPI=0.30, MP5=1, STA=0.25, RDPS=2, ARMOR=0.002 } },
  },
}
```

Healers carry `SP = 0` on purpose. Auction Squire already adds "damage and healing" items to both `SP` and `HEAL`, so a non-zero `SP` would count them twice. The same applies in reverse to damage casters, which carry `HEAL = 0`. For the same reason the Protection Paladin row leaves out timesaver's 0.15 healing weight.

## Conclusion

The weights are the smaller problem. The larger ones are units and caps: an item reader that silently mixes 1.0% and 14 for the same stat, and flat hit weights that are right only below the cap. Fixing the reader first, then adding a two-tier hit value, then adjusting for talents will move Auction Squire's rankings further than any refinement of the numbers. The sources also show that "Forever-native" does not mean "settled". WoWSims changed its Hunter, Ret and Protection Warrior presets within three weeks, and Pawn Forever already lags it. The presets should record which sim commit they came from, so they can be refreshed as the sim moves.

The deeper mismatch is audience. Every simulated number assumes a level-60 character in raid buffs facing a level-63 boss. Auction Squire's buyers are mostly leveling against same-level mobs, where caster hit is close to free from talents, melee needs 5% rather than 8%, and running out of mana matters more than the sims allow. timesaver's level ÷ 60 scaling and its higher mana-stat weights are the only sourced bridge to that use. A "leveling" toggle that applies them, together with live talent and current-hit detection, would make the presets fit the people actually shopping.
