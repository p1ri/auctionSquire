# Stat weights shipped inside the installed WoW Forever addons

Scope: read-only review of the addons installed for WoW Forever (client 1.60.1, interface 16001). `AddOns/` in every source link below stands for
`/home/p1r/.local/share/Steam/steamapps/compatdata/2491739297/pfx/drive_c/Program Files (x86)/World of Warcraft/_forever_/Interface/AddOns`.
Line numbers are from the files as installed on 2026-12-28. The tables were generated straight from the addon files with a parser, not typed by hand. The WTF folder exists, but I did not read it (as the task asked). No addon code was run.

Addons with real per-spec stat weights: **GearQuestForever** (two sets), **CheapUpgrades** (three sets plus levelling rows), and **UsefulPlatesAndTooltips** (title "DoesItDiePlus", ForeverSim weights). **StatLogic/RatingBuster** hold no weights. They hold Forever's stat conversions and talent modifiers. **Gearscore_Forever** scores only item level, quality and slot. ForeverDungeonPrep, ForeverDungeonJournal and TradeSkillMaster have no gear stat weights: the keyword hits were "spawn", "scale" in item names, and TSM's crafting-quality solver.

## Which installed addons define stat weights per class and spec, and what are the exact numbers?

### Takeaway
Three addons ship per-spec weight tables for all 9 classes. GearQuestForever's `ScoringWeights60` is a hand-set or sheet-made table, and its comments tie its lineage to TBC. CheapUpgrades' tables are its own wowsims/forever simulations, normalised to the main stat and given per 1%. UsefulPlatesAndTooltips' tables are ForeverSim (wowsims/forever v1.0.61) runs given per rating point. All three agree on the broad order (main stat = 1). They differ a lot on hit, haste and expertise. That gap comes from different sim set-ups and caps, and from GearQuest's non-sim source.

### Cited Findings

#### A. GearQuestForever 1.6.0: `GQ.ScoringWeights60` (level 60) and `GQ.ScoringWeights` (levels 1-59)
- Header: "Source: pipeline/data/weights.json for levels 1-59, weights_60.json at 60. The sheet number is the score. GQ.ScoringLeveling is identity." Revision `a12efc49b6`. — [ScoringWeights.generated.lua L1-20](AddOns/GearQuestForever/_generated/ScoringWeights.generated.lua)
- These rows win over the older per-class table for every stat they cover. A stat a row leaves out is worth 0 for that spec. Hit, crit and haste rows are unified (spellHit→hit, spellCrit→crit, spellHaste→haste). — [Compare.lua L286-326](AddOns/GearQuestForever/Compare.lua)
- Units: hit/crit/haste/expertise/dodge/parry/block are scored per 1%. The tooltip percent is multiplied by the weight. Item rows store crit as a percent, e.g. `[867]={ap=10,...,crit=1,...}`. — [Compare.lua L711-800](AddOns/GearQuestForever/Compare.lua); [Data.ItemStats.generated.lua](AddOns/GearQuestForever_ItemStats/Data.ItemStats.generated.lua)
- Level-60 table (core stats). `dpsW` / `dpsWRanged` are weights per point of weapon DPS. Line = start of the spec block:

| Spec | dpsW | dpsWRanged | Str | Agi | Sta | Int | Spi | AP | RAP | FeralAP | SP | Heal | Hit% | Crit% | Haste% | Exp% | MP5 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Druid balance (Balance) L1254 | - | - | - | 0.05 | 0.1 | 0.4 | 0.1 | - | - | - | 1 | - | 6 | 9.8 | 6 | - | 0.3 |
| Druid bear (Guardian (Bear)) L1282 | 4.9 | - | 0.35 | 0.55 | 0.72 | 0.05 | 0.02 | 0.18 | - | 0.18 | - | - | 4.4 | 8.12 | 1 | 1.2 | 0.05 |
| Druid feral (Feral (Cat)) L1312 | 4.9 | - | 0.7 | 1 | 0.12 | 0.03 | 0.01 | 0.35 | - | 0.35 | - | - | 6.5 | 11.9 | 6 | 1.3 | 0.02 |
| Druid levelling_1_9 (Levels 1-9) L1341 | 2 | - | 0.25 | 0.35 | 0.4 | 0.55 | 0.2 | 0.12 | - | 0.12 | 0.6 | - | 2 | 3.5 | 0.5 | 0.4 | 0.3 |
| Druid restoration (Restoration) L1371 | - | - | - | 0.05 | 0.6 | 1.5 | 2.6 | - | - | - | 0.3 | 1 | - | 9.2 | 4 | - | 2.6 |
| Hunter beast_mastery (Beast Mastery) L1399 | 0.05 | 14 | - | 1 | 0.1 | 0.15 | 0.02 | 0.4 | 0.4 | - | - | - | 11 | 10.92 | 6.5 | 0.4 | 0.05 |
| Hunter levelling_1_9 (Levels 1-9) L1428 | 6 | 8 | 0.3 | 1 | 0.35 | 0.15 | 0.02 | 0.45 | 0.45 | - | - | - | 6 | 7 | 6.5 | 0.6 | 0.05 |
| Hunter marksmanship (Marksmanship) L1458 | 0.05 | 14 | - | 1 | 0.1 | 0.4 | 0.02 | 0.38 | 0.38 | - | - | - | 11.75 | 11.9 | 6.5 | 0.4 | 0.05 |
| Hunter survival (Survival) L1487 | 10 | 6 | 0.2 | 1 | 0.1 | 0.15 | 0.02 | 0.34 | 0.34 | - | - | - | 11 | 11.2 | 6.5 | 1.2 | 0.05 |
| Mage arcane (Arcane) L1519 | - | 7 | - | 0.008 | 0.1 | 0.5 | 0.1 | - | - | - | 1 | - | 6.25 | 9.8 | 5.5 | - | 0.3 |
| Mage battlemage_arcane (Battle Mage (Arcane)) L1549 | 0.35 | 7 | - | 0.008 | 0.15 | 0.5 | 0.1 | - | - | - | 1 | - | 6.25 | 9.8 | 5.5 | - | 0.3 |
| Mage battlemage_fire (Battle Mage (Fire)) L1580 | 0.35 | 7 | - | 0.008 | 0.15 | 0.45 | 0.1 | - | - | - | 1 | - | 6.25 | 11.9 | 5.5 | - | 0.3 |
| Mage battlemage_frost (Battle Mage (Frost)) L1611 | 0.35 | 7 | - | 0.008 | 0.15 | 0.45 | 0.1 | - | - | - | 1 | - | 6.25 | 9.1 | 5.5 | - | 0.3 |
| Mage fire (Fire) L1642 | - | 7 | - | 0.008 | 0.1 | 0.45 | 0.1 | - | - | - | 1 | - | 6.25 | 11.9 | 5.5 | - | 0.3 |
| Mage frost (Frost) L1671 | - | 7 | - | 0.008 | 0.1 | 0.45 | 0.1 | - | - | - | 1 | - | 6.25 | 9.1 | 5.5 | - | 0.3 |
| Mage levelling_1_9 (Levels 1–9) L1700 | - | 7 | - | 0.012 | 0.15 | 0.5 | 0.3 | - | - | - | 0.6 | - | 2 | 4.2 | - | - | 0.6 |
| Paladin holy (Holy - healing) L1730 | 0.086 | - | - | 0.02 | 0.3 | 0.85 | 0.3 | - | - | - | 1 | 1.3 | 0.25 | 11.2 | 5 | - | 1.1 |
| Paladin levelling_1_9 (Levels 1-9 (no talents yet - shared by all three specs)) L1762 | 4.31 | - | 1 | 0.35 | 0.3 | 0.15 | 0.05 | 0.5 | - | - | 0.25 | - | 3.5 | 9.1 | 5.3 | 0.6 | 0.3 |
| Paladin protection (Protection - one-hand + shield tanking) L1795 | 0.5 | - | 0.3 | 0.4 | 1 | 0.2 | 0.05 | 0.15 | - | - | 0.85 | - | 3.25 | 4.9 | 2.5 | 1 | 0.2 |
| Paladin retribution (Retribution - two-hand melee damage) L1829 | 4.31 | - | 1 | 0.35 | 0.25 | 0.35 | 0.05 | 0.5 | - | - | 0.45 | - | 6.85 | 7.98 | 4.7 | 1.4 | 0.35 |
| Paladin shockadin (Shockadin - spell damage in melee) L1862 | 0.4 | - | 0.2 | 0.05 | 0.15 | 0.4 | 0.1 | 0.1 | - | - | 1 | - | 2 | 7.7 | 3 | 0.6 | 0.2 |
| Priest discipline (Discipline) L1898 | - | 7 | - | - | 0.08 | 0.58 | 0.55 | - | - | - | 0.3 | 1 | - | 4.9 | 4 | - | 2.35 |
| Priest holy (Holy) L1924 | - | 0.1 | - | - | 0.45 | 0.55 | 0.73 | - | - | - | 0.3 | 0.85 | - | 5.6 | 4 | - | 2.2 |
| Priest levelling_1_9 (Levels 1–9) L1950 | - | 7 | - | - | 0.15 | 0.45 | 0.4 | - | - | - | 0.6 | - | 2 | 4.2 | - | - | 0.6 |
| Priest shadow (Shadow) L1976 | - | 7 | - | - | 0.1 | 0.4 | 0.2 | - | - | - | 1 | - | 6.25 | 9.8 | 6 | - | 0.3 |
| Rogue assassination (Assassination) L2006 | 15 | - | 0.35 | 1 | 0.1 | - | - | 0.4 | - | - | - | - | 9.25 | 12.6 | 8.5 | 1.9 | - |
| Rogue combat (Combat) L2031 | 15 | - | 0.35 | 1 | 0.1 | - | - | 0.35 | - | - | - | - | 10 | 11.9 | 6.5 | 1.6 | - |
| Rogue levelling_1_9 (Levels 1-9) L2056 | 8 | 1 | 0.35 | 1 | 0.35 | - | - | 0.35 | - | - | - | - | 6 | 7 | 3 | 1 | - |
| Rogue subtlety (Subtlety) L2082 | 15 | - | 0.35 | 1 | 0.1 | - | - | 0.35 | - | - | - | - | 9.25 | 14 | 6 | 1.6 | - |
| Shaman elemental (Elemental) L2109 | - | - | - | - | 0.1 | 0.45 | 0.1 | - | - | - | 1 | - | 6.25 | 10.5 | 6 | - | 0.35 |
| Shaman enhancement (Enhancement) L2138 | 18 | - | 1.1 | 0.6 | 0.15 | 0.75 | - | 0.55 | - | - | 0.2 | - | 7 | 11.9 | 5.5 | 1.4 | 0.05 |
| Shaman enhancement_tank (Enhancement Tank) L2167 | 4 | - | 0.45 | 0.5 | 1 | 0.4 | 0.12 | 0.22 | - | - | 0.45 | - | 3.75 | 4.9 | 2 | 1.2 | 0.35 |
| Shaman levelling_1_9 (Levels 1-9) L2200 | 4 | - | 1 | 0.35 | 0.4 | 0.45 | 0.2 | 0.15 | - | - | 0.55 | - | 2 | 7 | - | 0.4 | 0.3 |
| Shaman restoration (Restoration) L2229 | - | - | - | - | 0.1 | 0.55 | 0.35 | - | - | - | 0.3 | 1 | - | 4.9 | 4 | - | 2.1 |
| Warlock affliction (Affliction) L2257 | - | 7 | - | - | 0.18 | 0.4 | 0.28 | - | - | - | 1 | - | 6.25 | 9.8 | 5 | - | 0.3 |
| Warlock demonology (Demonology) L2285 | - | 7 | - | - | 0.2 | 0.4 | 0.15 | - | - | - | 1 | - | 6.25 | 9.1 | 5 | - | 0.3 |
| Warlock destruction (Destruction) L2313 | - | 7 | - | - | 0.18 | 0.4 | 0.15 | - | - | - | 1 | - | 6.25 | 13.3 | 5 | - | 0.3 |
| Warlock levelling_1_9 (Levels 1–9) L2341 | - | 7 | - | - | 0.2 | 0.45 | 0.35 | - | - | - | 0.6 | - | 2 | 4.2 | - | - | 0.6 |
| Warrior arms (Arms) L2368 | 7 | - | 1 | 0.35 | 0.25 | - | - | 0.5 | - | - | - | - | 6.75 | 8.4 | 4 | 4.5 | - |
| Warrior fury (Fury) L2395 | 3.41 | - | 1 | 0.4 | 0.25 | - | - | 0.55 | - | - | - | - | 7.25 | 9.1 | 4.5 | 5 | - |
| Warrior levelling_1_9 (Levels 1-9 (pre-talents)) L2422 | 7 | 1 | 1 | 0.35 | 0.35 | - | - | 0.5 | - | - | 0.02 | - | 3.1 | 7.98 | 3.7 | 0.8 | - |
| Warrior protection (Protection) L2452 | 1.75 | - | 1 | 0.6 | 0.9 | - | - | 0.48 | - | - | - | - | 25 | 7.5 | 1.7 | 3 | - |

- Level-60 table (defensive and minor stats; "school SP" = per point of single-school spell damage; Resist = per point of each resistance):

| Spec | speedW | feralCombat | sp_from_heal | school SP | Def | Dodge% | Parry% | Block% | BlockVal | Armor | Health | HP5 | Mana | SpellPen | Resist (each) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Druid balance (Balance) L1254 | - | - | - | Nature 0.5, Arcane 0.45 | 0.02 | 0.6 | - | - | - | 0.004 | 0.01 | 0.05 | 0.02 | 0.8 | 0.03 |
| Druid bear (Guardian (Bear)) L1282 | - | 0.6 | - | - | 0.85 | 8.4 | - | - | - | 0.1 | 0.05 | 0.05 | 0.01 | - | 0.03 |
| Druid feral (Feral (Cat)) L1312 | - | 1 | - | - | 0.02 | 1.2 | - | - | - | 0.006 | 0.01 | 0.05 | - | - | 0.03 |
| Druid levelling_1_9 (Levels 1-9) L1341 | - | - | - | - | 0.02 | 0.6 | - | - | - | 0.01 | 0.01 | 0.05 | - | 0.3 | 0.03 |
| Druid restoration (Restoration) L1371 | - | - | 0.3 | - | 0.02 | 0.6 | - | - | - | 0.004 | 0.01 | 0.05 | 0.02 | - | 0.03 |
| Hunter beast_mastery (Beast Mastery) L1399 | - | - | - | - | 0.02 | 0.6 | - | - | - | 0.005 | 0.01 | 0.02 | 0.01 | - | 0.02 |
| Hunter levelling_1_9 (Levels 1-9) L1428 | - | - | - | - | 0.02 | 0.6 | - | - | - | 0.005 | 0.01 | 0.02 | 0.01 | - | 0.02 |
| Hunter marksmanship (Marksmanship) L1458 | - | - | - | - | 0.02 | 0.6 | - | - | - | 0.005 | 0.01 | 0.02 | 0.01 | - | 0.02 |
| Hunter survival (Survival) L1487 | - | - | - | - | 0.02 | 0.6 | - | - | - | 0.005 | 0.01 | 0.02 | 0.01 | - | 0.02 |
| Mage arcane (Arcane) L1519 | - | - | - | Fire 0.05, Frost 0.35, Arcane 0.5 | 0.02 | 0.6 | - | - | - | 0.004 | 0.01 | 0.02 | 0.025 | 0.8 | 0.03 |
| Mage battlemage_arcane (Battle Mage (Arcane)) L1549 | - | - | - | Fire 0.15, Frost 0.35, Arcane 0.5 | 0.02 | 0.6 | - | - | - | 0.004 | 0.01 | 0.02 | 0.025 | 0.7 | 0.03 |
| Mage battlemage_fire (Battle Mage (Fire)) L1580 | - | - | - | Fire 0.92, Frost 0.35, Arcane 0.05 | 0.02 | 0.6 | - | - | - | 0.004 | 0.01 | 0.02 | 0.025 | 0.7 | 0.03 |
| Mage battlemage_frost (Battle Mage (Frost)) L1611 | - | - | - | Fire 0.15, Frost 0.92, Arcane 0.05 | 0.02 | 0.6 | - | - | - | 0.004 | 0.01 | 0.02 | 0.025 | 0.7 | 0.03 |
| Mage fire (Fire) L1642 | - | - | - | Fire 0.92, Frost 0.03 | 0.02 | 0.6 | - | - | - | 0.004 | 0.01 | 0.02 | 0.025 | 0.8 | 0.03 |
| Mage frost (Frost) L1671 | - | - | - | Fire 0.03, Frost 0.92 | 0.02 | 0.6 | - | - | - | 0.004 | 0.01 | 0.02 | 0.025 | 0.8 | 0.03 |
| Mage levelling_1_9 (Levels 1–9) L1700 | - | - | - | Fire 0.2, Frost 0.35, Arcane 0.1 | 0.02 | 0.6 | - | - | - | 0.006 | 0.01 | - | 0.03 | 0.5 | 0.03 |
| Paladin holy (Holy - healing) L1730 | - | - | 1 | Holy 1 | 0.02 | 0.36 | 0.3 | 0.01 | 0.01 | 0.004 | 0.02 | 0.05 | 0.04 | - | 0.02 |
| Paladin levelling_1_9 (Levels 1-9 (no talents yet - shared by all three specs)) L1762 | - | - | - | Holy 0.05 | 0.05 | 0.72 | 0.9 | 0.03 | 0.03 | 0.02 | 0.02 | 0.05 | 0.02 | - | 0.02 |
| Paladin protection (Protection - one-hand + shield tanking) L1795 | -2 | - | - | Holy 0.85 | 0.85 | 7.8 | 9 | 0.8 | 0.45 | 0.2 | 0.06 | 0.1 | 0.02 | - | 0.05 |
| Paladin retribution (Retribution - two-hand melee damage) L1829 | - | - | - | Holy 0.45 | 0.03 | 0.48 | 0.6 | 0.01 | 0.01 | 0.015 | 0.02 | 0.04 | 0.02 | - | 0.02 |
| Paladin shockadin (Shockadin - spell damage in melee) L1862 | -2 | - | - | Holy 0.85 | 0.03 | 0.48 | 0.6 | 0.02 | 0.02 | 0.004 | 0.02 | 0.04 | 0.03 | - | 0.03 |
| Priest discipline (Discipline) L1898 | - | - | 0.3 | - | 0.02 | 0.6 | - | - | - | 0.004 | 0.01 | 0.05 | 0.02 | - | 0.03 |
| Priest holy (Holy) L1924 | - | - | 0.3 | - | 0.02 | 0.6 | - | - | - | 0.004 | 0.01 | 0.05 | 0.02 | - | 0.03 |
| Priest levelling_1_9 (Levels 1–9) L1950 | - | - | - | Holy 0.1, Shadow 0.5 | 0.02 | 0.6 | - | - | - | 0.006 | 0.02 | - | 0.02 | 0.5 | 0.03 |
| Priest shadow (Shadow) L1976 | - | - | - | Holy 0.03, Shadow 0.95 | 0.02 | 0.6 | - | - | - | 0.004 | 0.01 | 0.02 | 0.02 | 0.8 | 0.03 |
| Rogue assassination (Assassination) L2006 | - | - | - | - | 0.02 | 1.2 | 0.45 | - | - | 0.005 | 0.01 | 0.02 | - | - | 0.02 |
| Rogue combat (Combat) L2031 | - | - | - | - | 0.02 | 1.2 | 0.45 | - | - | 0.005 | 0.01 | 0.02 | - | - | 0.02 |
| Rogue levelling_1_9 (Levels 1-9) L2056 | - | - | - | - | 0.02 | 1.2 | 0.45 | - | - | 0.005 | 0.01 | 0.02 | - | - | 0.02 |
| Rogue subtlety (Subtlety) L2082 | - | - | - | - | 0.02 | 1.2 | 0.45 | - | - | 0.005 | 0.01 | 0.02 | - | - | 0.02 |
| Shaman elemental (Elemental) L2109 | - | - | - | Fire 0.08, Frost 0.05, Nature 0.8 | 0.02 | 0.6 | 0.3 | - | - | 0.005 | 0.01 | 0.02 | 0.02 | 0.8 | 0.02 |
| Shaman enhancement (Enhancement) L2138 | - | - | - | - | 0.02 | 0.6 | 0.3 | - | - | 0.005 | 0.01 | 0.02 | - | 0.15 | 0.02 |
| Shaman enhancement_tank (Enhancement Tank) L2167 | - | - | - | Nature 0.25 | 0.85 | 7.8 | 8.25 | 0.75 | 0.5 | 0.2 | 0.06 | 0.1 | 0.02 | - | 0.04 |
| Shaman levelling_1_9 (Levels 1-9) L2200 | - | - | - | - | 0.02 | 0.6 | 0.3 | - | - | 0.01 | 0.01 | 0.02 | - | 0.3 | 0.02 |
| Shaman restoration (Restoration) L2229 | - | - | 0.3 | - | 0.02 | 0.6 | 0.3 | - | - | 0.005 | 0.01 | 0.02 | 0.02 | - | 0.02 |
| Warlock affliction (Affliction) L2257 | - | - | - | Fire 0.03, Shadow 0.95 | 0.02 | 0.6 | - | - | - | 0.004 | 0.02 | 0.02 | 0.02 | 0.75 | 0.03 |
| Warlock demonology (Demonology) L2285 | - | - | - | Fire 0.5, Shadow 0.7 | 0.02 | 0.6 | - | - | - | 0.004 | 0.02 | 0.02 | 0.02 | 0.7 | 0.03 |
| Warlock destruction (Destruction) L2313 | - | - | - | Fire 0.95, Shadow 0.2 | 0.02 | 0.6 | - | - | - | 0.004 | 0.02 | 0.02 | 0.02 | 0.8 | 0.03 |
| Warlock levelling_1_9 (Levels 1–9) L2341 | - | - | - | Shadow 0.5 | 0.02 | 0.6 | - | - | - | 0.006 | 0.03 | - | 0.02 | 0.5 | 0.03 |
| Warrior arms (Arms) L2368 | - | - | - | - | 0.05 | 0.72 | 0.9 | 0.02 | 0.02 | 0.02 | 0.05 | 0.05 | - | - | 0.03 |
| Warrior fury (Fury) L2395 | - | - | - | - | 0.05 | 0.72 | 0.9 | 0.02 | 0.02 | 0.02 | 0.05 | 0.05 | - | - | 0.03 |
| Warrior levelling_1_9 (Levels 1-9 (pre-talents)) L2422 | - | - | - | Holy 0.01 | 0.15 | 2.16 | 2.7 | 0.1 | 0.1 | 0.03 | 0.05 | 0.05 | - | - | 0.03 |
| Warrior protection (Protection) L2452 | - | - | - | - | 0.85 | 7.8 | 9 | 0.6 | 0.7 | 0.06 | 0.05 | 0.05 | - | - | 0.03 |

- Levels 1-59 `GQ.ScoringWeights` (L22-1250) are the same as the level-60 table except: Druid Restoration crit 4.9 (60: 9.2), int 0.55 (1.5), mp5 2.2 (2.6), spi 0.4 (2.6), sta 0.08 (0.6). Priest Discipline heal 0.85 (60: 1), sta 0.45 (0.08), dpsWeightRanged 0.1 (7). Priest Holy haste 0.1 (60: 4), dpsWeightRanged 7 (0.1). Priest Shadow dpsWeightRanged 0.2 (7). — [ScoringWeights.generated.lua L22-1250 vs L1252-2480](AddOns/GearQuestForever/_generated/ScoringWeights.generated.lua) (diff computed by me)
- A code comment shows a known inconsistency: "WARRIOR.weights.json still had Protection hit at 2.5 and crit at 3.5 after the sheet said 25 and 42". The shipped level-60 Protection row has hit 25, crit 7.5. — [Compare.lua L308-312](AddOns/GearQuestForever/Compare.lua)
- Fallback when no row is found: `DEFAULT_STAT_WEIGHT` agi 0.5, str 0.5, int 0.5, sta 0.35, spi 0.25, ap 0.15, heal 0.5, sp 0.5. `LEGACY_STAT_WEIGHT` Agility 1.0, Strength 1.0, Stamina 0.35, Intellect 0.8, Spirit 0.5, AP 0.15, Spell Damage 0.8, Healing 0.5. — [Compare.lua L128-137, L264-273](AddOns/GearQuestForever/Compare.lua)

#### B. GearQuestForever: `GQ.StatWeights` (TBC-derived, sub-60 BiS reordering only)
- Header: "Source: GearQuest/_generated/*.weights.json (TBC stat priority / pipeline weights). Used for sub-60 BiS reordering in Compare.lua only." Compare.lua cites https://www.wowhead.com/tbc/guide/classic-the-burning-crusade-stats-overview for these. — [StatWeights.generated.lua L1-3](AddOns/GearQuestForever/_generated/StatWeights.generated.lua); [Compare.lua L65-75](AddOns/GearQuestForever/Compare.lua)
- Table (Rogue rows have no hit/crit keys except `default` and `combat`):

| Spec | str | agi | sta | int | spi | ap | rap | feralAp | sp | heal | hit | crit | haste | expertise | armorPen | sp.Hit | sp.Crit | sp.Haste |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Druid levelling_1_9 L9 | 0.25 | 0.35 | 0.4 | 0.55 | 0.2 | 0.12 | 0 | 0.12 | 0.6 | 0 | 2 | 3.5 | 0.5 | 0.4 | 0 | 0 | 0 | 0 |
| Druid default L29 | 0.7 | 1 | 0.12 | 0.03 | 0.01 | 0.35 | 0 | 0.35 | - | - | 6.5 | 11.9 | 6 | 1.3 | 0 | 0 | 0 | 0 |
| Druid balance L47 | 0 | 0.05 | 0.1 | 0.4 | 0.1 | 0 | 0 | 0 | 1 | 0 | 6 | 9.8 | 6 | 0 | 0 | 0 | 0 | 0 |
| Druid bear L67 | 0.35 | 0.55 | 0.72 | 0.05 | 0.02 | 0.18 | 0 | 0.18 | 0 | 0 | 4.4 | 8.12 | 1 | 1.2 | 0 | 0 | 0 | 0 |
| Druid feral L87 | 0.7 | 1 | 0.12 | 0.03 | 0.01 | 0.35 | 0 | 0.35 | - | - | 6.5 | 11.9 | 6 | 1.3 | 0 | 0 | 0 | 0 |
| Druid restoration L105 | 0 | 0.05 | 0.08 | 0.55 | 0.4 | 0 | 0 | 0 | 0.3 | 1 | 0 | 4.9 | 4 | 0 | 0 | 0 | 0 | 0 |
| Hunter levelling_1_9 L128 | 0.3 | 1 | 0.35 | 0.15 | 0.02 | 0.45 | 0.45 | 0 | 0 | 0 | 6 | 7 | 6.5 | 0.6 | 0.1 | 0 | 0 | 0 |
| Hunter default L148 | 0 | 1 | 0.1 | 0.15 | 0.02 | 0.4 | 0.4 | 0 | 0 | 0 | 11 | 10.92 | 6.5 | 0.4 | 0.1 | 0 | 0 | 0 |
| Hunter beast_mastery L168 | 0 | 1 | 0.1 | 0.15 | 0.02 | 0.4 | 0.4 | 0 | 0 | 0 | 11 | 10.92 | 6.5 | 0.4 | 0.1 | 0 | 0 | 0 |
| Hunter marksmanship L188 | 0 | 1 | 0.1 | 0.4 | 0.02 | 0.38 | 0.38 | 0 | 0 | 0 | 11.75 | 11.9 | 6.5 | 0.4 | 0.1 | 0 | 0 | 0 |
| Hunter survival L208 | 0.2 | 1 | 0.1 | 0.15 | 0.02 | 0.34 | 0.34 | 0 | 0 | 0 | 11 | 11.2 | 6.5 | 1.2 | 0.1 | 0 | 0 | 0 |
| Mage levelling_1_9 L231 | 0 | 0.012 | 0.15 | 0.5 | 0.3 | 0 | 0 | 0 | 0.6 | 0 | 2 | 4.2 | 0 | 0 | 0 | 4 | 4.2 | 0 |
| Mage default L251 | 0 | 0.008 | 0.1 | 0.45 | 0.1 | 0 | 0 | 0 | 1 | 0 | 6.25 | 9.1 | 5.5 | 0 | 0 | 12.5 | 9.1 | 5.5 |
| Mage arcane L271 | 0 | 0.008 | 0.1 | 0.5 | 0.1 | 0 | 0 | 0 | 1 | 0 | 6.25 | 9.8 | 5.5 | 0 | 0 | 12.5 | 9.8 | 5.5 |
| Mage fire L291 | 0 | 0.008 | 0.1 | 0.45 | 0.1 | 0 | 0 | 0 | 1 | 0 | 6.25 | 11.9 | 5.5 | 0 | 0 | 12.5 | 11.9 | 5.5 |
| Mage frost L311 | 0 | 0.008 | 0.1 | 0.45 | 0.1 | 0 | 0 | 0 | 1 | 0 | 6.25 | 9.1 | 5.5 | 0 | 0 | 12.5 | 9.1 | 5.5 |
| Paladin levelling_1_9 L334 | 1 | 0.35 | 0.3 | 0.15 | 0.05 | 0.5 | 0 | 0 | 0.25 | 0 | 3.5 | 9.1 | 5.3 | 0.6 | 0.1 | 1 | 1.4 | 0.8 |
| Paladin default L354 | 1 | 0.35 | 0.25 | 0.35 | 0.05 | 0.5 | 0 | 0 | 0.45 | 0 | 6.85 | 7.98 | 4.7 | 1.4 | 0.3 | 0.2 | 0.28 | 0.2 |
| Paladin holy L374 | 0 | 0.02 | 0.3 | 0.85 | 0.3 | 0 | 0 | 0 | 1 | 1.3 | 0.25 | 11.2 | 5 | 0 | 0 | 0.5 | 11.2 | 5 |
| Paladin protection L394 | 0.3 | 0.4 | 1 | 0.2 | 0.05 | 0.15 | 0 | 0 | 0.85 | 0 | 3.25 | 4.9 | 2.5 | 1 | 0.03 | 1 | 1.4 | 0.5 |
| Paladin retribution L414 | 1 | 0.35 | 0.25 | 0.35 | 0.05 | 0.5 | 0 | 0 | 0.45 | 0 | 6.85 | 7.98 | 4.7 | 1.4 | 0.3 | 0.2 | 0.28 | 0.2 |
| Priest levelling_1_9 L437 | 0 | 0 | 0.15 | 0.45 | 0.4 | 0 | 0 | 0 | 0.6 | 0 | 2 | 4.2 | 0 | 0 | 0 | 4 | 4.2 | 0 |
| Priest default L457 | 0 | 0 | 0.1 | 0.4 | 0.2 | 0 | 0 | 0 | 1 | 0 | 6.25 | 9.8 | 6 | 0 | 0 | 12.5 | 9.8 | 6 |
| Priest discipline L477 | 0 | 0 | 0.45 | 0.58 | 0.55 | 0 | 0 | 0 | 0.3 | 0.85 | 0 | 4.9 | 4 | 0 | 0 | 0 | 4.9 | 4 |
| Priest holy L497 | 0 | 0 | 0.45 | 0.55 | 0.73 | 0 | 0 | 0 | 0.3 | 0.85 | 0 | 5.6 | 0.1 | 0 | 0 | 0 | 5.6 | 4 |
| Priest shadow L517 | 0 | 0 | 0.1 | 0.4 | 0.2 | 0 | 0 | 0 | 1 | 0 | 6.25 | 9.8 | 6 | 0 | 0 | 12.5 | 9.8 | 6 |
| Rogue levelling_1_9 L540 | 0.05 | 1 | 0.35 | 0.05 | 0.02 | 0.12 | 0 | 0 | - | - | - | - | - | - | - | - | - | - |
| Rogue default L550 | 0.05 | 1 | 0.1 | 0.05 | 0.02 | 0.35 | 0 | 0 | - | - | 2 | 0.85 | 0.65 | 0.1 | 0.1 | - | - | - |
| Rogue assassination L565 | 0.05 | 1 | 0.1 | 0.05 | 0.02 | 0.35 | 0 | 0 | - | - | - | - | - | - | - | - | - | - |
| Rogue combat L575 | 0.05 | 1 | 0.1 | 0.05 | 0.02 | 0.35 | 0 | 0 | - | - | 2 | 0.85 | 0.65 | 0.1 | 0.1 | - | - | - |
| Rogue subtlety L590 | 0.05 | 1 | 0.1 | 0.05 | 0.02 | 0.35 | 0 | 0 | - | - | - | - | - | - | - | - | - | - |
| Shaman levelling_1_9 L603 | 1 | 0.35 | 0.4 | 0.45 | 0.2 | 0.15 | 0 | 0 | 0.55 | 0 | 2 | 7 | 0 | 0.4 | 0 | 0 | 0 | 0 |
| Shaman default L623 | 0 | 0 | 0.1 | 0.45 | 0.1 | 0 | 0 | 0 | 1 | 0 | 6.25 | 10.5 | 6 | 0 | 0 | 0 | 0 | 0 |
| Shaman elemental L643 | 0 | 0 | 0.1 | 0.45 | 0.1 | 0 | 0 | 0 | 1 | 0 | 6.25 | 10.5 | 6 | 0 | 0 | 0 | 0 | 0 |
| Shaman enhancement L663 | 1.1 | 0.6 | 0.15 | 0.75 | 0 | 0.55 | 0 | 0 | 0.2 | 0 | 7 | 11.9 | 5.5 | 1.4 | 0 | 0 | 0 | 0 |
| Shaman enhancement_tank L683 | 0.45 | 0.5 | 1 | 0.4 | 0.12 | 0.22 | 0 | 0 | 0.45 | 0 | 3.75 | 4.9 | 2 | 1.2 | 0 | 0 | 0 | 0 |
| Shaman restoration L703 | 0 | 0 | 0.1 | 0.55 | 0.35 | 0 | 0 | 0 | 0.3 | 1 | 0 | 4.9 | 4 | 0 | 0 | 0 | 0 | 0 |
| Warlock levelling_1_9 L726 | 0 | 0 | 0.2 | 0.45 | 0.35 | 0 | 0 | 0 | 0.6 | 0 | 2 | 4.2 | 0 | 0 | 0 | 4 | 4.2 | 0 |
| Warlock default L746 | 0 | 0 | 0.18 | 0.4 | 0.28 | 0 | 0 | 0 | 1 | 0 | 6.25 | 9.8 | 5 | 0 | 0 | 12.5 | 7 | 5 |
| Warlock affliction L766 | 0 | 0 | 0.18 | 0.4 | 0.28 | 0 | 0 | 0 | 1 | 0 | 6.25 | 9.8 | 5 | 0 | 0 | 12.5 | 7 | 5 |
| Warlock demonology L786 | 0 | 0 | 0.2 | 0.4 | 0.15 | 0 | 0 | 0 | 1 | 0 | 6.25 | 9.1 | 5 | 0 | 0 | 12.5 | 8.4 | 5 |
| Warlock destruction L806 | 0 | 0 | 0.18 | 0.4 | 0.15 | 0 | 0 | 0 | 1 | 0 | 6.25 | 13.3 | 5 | 0 | 0 | 12.5 | 10.5 | 5 |
| Warrior levelling_1_9 L829 | 1 | 0.35 | 0.35 | 0 | 0 | 0.5 | 0 | 0 | 0.02 | 0 | 3.1 | 7.98 | 3.7 | 0.8 | 0.25 | 0.2 | 0.28 | 0.2 |
| Warrior default L849 | 1 | 0.35 | 0.25 | 0 | 0 | 0.5 | 0 | 0 | 0 | 0 | 6.75 | 8.4 | 4 | 4.5 | 0.35 | 0.2 | 0.28 | 0.2 |
| Warrior arms L869 | 1 | 0.35 | 0.25 | 0 | 0 | 0.5 | 0 | 0 | 0 | 0 | 6.75 | 8.4 | 4 | 4.5 | 0.35 | 0.2 | 0.28 | 0.2 |
| Warrior fury L889 | 1 | 0.4 | 0.25 | 0 | 0 | 0.55 | 0 | 0 | 0 | 0 | 7.25 | 9.1 | 4.5 | 5 | 0.35 | 0.2 | 0.28 | 0.2 |
| Warrior protection L909 | 1 | 0.6 | 0.9 | 0 | 0 | 0.48 | 0 | 0 | 0 | 0 | 25 | 7.5 | 1.7 | 3 | 0.05 | 0.2 | 0.28 | 0.2 |

- Armor-class multipliers (`GQ.StatWeightsArmorClass`, a score multiplier per armor type):

- Druid levelling_1_9 (L934): Leather 1, Cloth 0.95
- Druid default (L938): Leather 1, Cloth 0.55
- Druid balance (L942): Leather 1, Cloth 0.98
- Druid bear (L946): Leather 1, Cloth 0.3
- Druid feral (L950): Leather 1, Cloth 0.55
- Druid restoration (L954): Leather 1, Cloth 0.98
- Hunter levelling_1_9 (L961): Mail 1, Leather 0.97, Cloth 0.92
- Hunter default (L966): Mail 1, Leather 0.95, Cloth 0.85
- Hunter beast_mastery (L971): Mail 1, Leather 0.95, Cloth 0.85
- Hunter marksmanship (L976): Mail 1, Leather 0.95, Cloth 0.85
- Hunter survival (L981): Mail 1, Leather 0.95, Cloth 0.85
- Mage levelling_1_9 (L989): Cloth 1
- Mage default (L992): Cloth 1
- Mage arcane (L995): Cloth 1
- Mage fire (L998): Cloth 1
- Mage frost (L1001): Cloth 1
- Paladin levelling_1_9 (L1007): Plate 1, Mail 0.9, Leather 0.78, Cloth 0.6
- Paladin default (L1013): Plate 1, Mail 0.86, Leather 0.72, Cloth 0.55
- Paladin holy (L1019): Plate 1, Mail 0.99, Leather 0.97, Cloth 0.95
- Paladin protection (L1025): Plate 1, Mail 0.55, Leather 0.35, Cloth 0.18
- Paladin retribution (L1031): Plate 1, Mail 0.86, Leather 0.72, Cloth 0.55
- Priest levelling_1_9 (L1040): Cloth 1
- Priest default (L1043): Cloth 1
- Priest discipline (L1046): Cloth 1
- Priest holy (L1049): Cloth 1
- Priest shadow (L1052): Cloth 1
- Shaman levelling_1_9 (L1058): Mail 1, Leather 0.96, Cloth 0.9
- Shaman default (L1063): Mail 1, Leather 1, Cloth 1
- Shaman elemental (L1068): Mail 1, Leather 1, Cloth 1
- Shaman enhancement (L1073): Mail 1, Leather 0.9, Cloth 0.7
- Shaman enhancement_tank (L1078): Mail 1, Leather 0.72, Cloth 0.35
- Shaman restoration (L1083): Mail 1, Leather 1, Cloth 1
- Warlock levelling_1_9 (L1091): Cloth 1
- Warlock default (L1094): Cloth 1
- Warlock affliction (L1097): Cloth 1
- Warlock demonology (L1100): Cloth 1
- Warlock destruction (L1103): Cloth 1
- Warrior levelling_1_9 (L1109): Plate 1, Mail 0.9, Leather 0.78, Cloth 0.6
- Warrior default (L1115): Plate 1, Mail 0.86, Leather 0.72, Cloth 0.55
- Warrior arms (L1121): Plate 1, Mail 0.86, Leather 0.72, Cloth 0.55
- Warrior fury (L1127): Plate 1, Mail 0.86, Leather 0.72, Cloth 0.55
- Warrior protection (L1133): Plate 1, Mail 0.55, Leather 0.35, Cloth 0.18

#### C. CheapUpgrades 0.18.28: `Scoring.SPECS` ("Current" built-in weights, level 60, per 1%)
- Sources as stated: "[solo sim] the 20 damage specs: our own wowsims simulation in a SOLO setup ... no buffs, debuffs or consumables from others, a level 60 target ... 60 s fights from full mana; Intellect, Spirit and MP5 from 30 s fights". "[tank sim] the 3 tanks ... each weight is half the damage gained and half the survival gained (time to die), stamina = 1". "[healer model] the 5 healers (wowsims cannot simulate healing in Forever): worked out from Forever's spell and talent data ... half healing per second and half healing per mana, healing = 1". "All converted to our units: ratings to percent with Forever's rating table (1% = 14 crit, 10 hit, haste or expertise, 12 dodge, 15 parry, 5 block rating), then divided by the spec's main stat". Stamina 0.2 (damage) / 0.15 (healers), a little armor and wand/ranged DPS are hand-set "levelling choices". Game build 1.60.1.70888. — [Scoring.lua L131-155](AddOns/CheapUpgrades/Scoring.lua)
- Many rows carry "[spirit cap] mana stats scaled so Spirit = 0.4 x <main stat>" (0.8 for Shadow). Healer Intellect is capped at 2 × healing. — [Scoring.lua L159-231 comments](AddOns/CheapUpgrades/Scoring.lua)
- Core table:

| Spec | Str | Agi | Sta | Int | Spi | AP | RAP | FeralAP | SP | Heal | Hit% | Crit% | Haste% | Exp% | MP5 | MH DPS | OH DPS | Rng DPS |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Warrior Arms [WARRIOR.ARMS] L160 | 1 | 0.747 | 0.2 | - | - | 0.5 | - | - | - | - | 12.427 | 14.866 | 3.863 | 3.112 | - | 7.548 | - | 0.2 |
| Warrior Fury [WARRIOR.FURY] L162 | 1 | 0.908 | 0.2 | - | - | 0.5 | - | - | - | - | 13.087 | 17.776 | 7.935 | 8.564 | - | 4.313 | 2.042 | 0.2 |
| Warrior Protection [WARRIOR.PROT] L164 | 0.324 | 0.425 | 1 | - | - | 0.15 | - | - | - | - | 5.137 | 3.333 | 2.045 | 10.602 | - | 1.045 | - | 0.2 |
| Paladin Holy [PALADIN.HOLY] L168 | - | - | 0.15 | 2 | 0.368 | - | - | - | - | 1 | - | 16.795 | 8.625 | - | 1.963 | 0.3 | - | - |
| Paladin Protection [PALADIN.PROT] L170 | 0.188 | 0.518 | 1 | 0.33 | 0.108 | 0.075 | - | - | 0.27 | - | 4.896 | 2.389 | 1.27 | 6.775 | 0.306 | 1.049 | - | - |
| Paladin Retribution [PALADIN.RET] L172 | 1 | 0.629 | 0.2 | 0.62 | 0.4 | 0.455 | - | - | 0.839 | - | 19.02 | 13.553 | 4.08 | 14.689 | 1.089 | 6.515 | - | - |
| Hunter Beast Mastery [HUNTER.BM] L176 | - | 1 | 0.2 | 0.375 | 0.4 | 0.383 | 0.383 | - | - | - | 12.523 | 12.455 | 4.545 | 5.603 | 0.965 | - | - | 3.758 |
| Hunter Marksmanship [HUNTER.MM] L178 | - | 1 | 0.2 | 0.413 | 0.4 | 0.382 | 0.382 | - | - | - | 11.104 | 12.319 | 5.378 | - | 0.981 | - | - | 3.388 |
| Hunter Survival [HUNTER.SV] L180 | 0.172 | 1 | 0.2 | 0.461 | 0.4 | 0.412 | 0.24 | - | - | - | 4.287 | 11.676 | 11.598 | 3.661 | 1.16 | 2.321 | - | 1.942 |
| Hunter Survival (Melee) [HUNTER.SVMELEE] L182 | 0.414 | 1 | 0.2 | 0.631 | 0.4 | 0.578 | 0.164 | - | - | - | 11.182 | 14.49 | 5.926 | 15.619 | 1.33 | 3.76 | 1.853 | 0.883 |
| Rogue Assassination [ROGUE.ASSA] L186 | 0.593 | 1 | 0.2 | - | - | 0.593 | - | - | - | - | 8.392 | 11.651 | 4.2 | 7.714 | - | 4.6 | 2.353 | 0.3 |
| Rogue Combat [ROGUE.COMBAT] L188 | 0.657 | 1 | 0.2 | - | - | 0.657 | - | - | - | - | 7.974 | 9.84 | 7.959 | 7.381 | - | 5.624 | 2.679 | 0.3 |
| Rogue Subtlety [ROGUE.SUB] L190 | 0.637 | 1 | 0.2 | - | - | 0.637 | - | - | - | - | 8.844 | 10.672 | 4.525 | 6.585 | - | 5.046 | 1.643 | 0.3 |
| Priest Discipline [PRIEST.DISC] L194 | - | - | 0.15 | 2 | 1.183 | - | - | - | - | 1 | - | 15.794 | 16.561 | - | 3.784 | - | - | 0.3 |
| Priest Holy [PRIEST.HOLY] L196 | - | - | 0.15 | 2 | 1.016 | - | - | - | - | 1 | - | 6.447 | 10.251 | - | 2.447 | - | - | 0.3 |
| Priest Shadow [PRIEST.SHADOW] L198 | - | - | 0.2 | 0.239 | 0.8 | - | - | - | 1 | - | 11.305 | 10.924 | 11.132 | - | 1.854 | - | - | 1 |
| Shaman Elemental [SHAMAN.ELE] L202 | - | - | 0.2 | 0.186 | 0.4 | - | - | - | 1 | - | 12.116 | 6.409 | 0.118 | - | 0.948 | 0.3 | - | - |
| Shaman Enhancement [SHAMAN.ENH] L204 | 1 | 0.472 | 0.2 | 0.778 | 0.4 | 0.5 | - | - | 0.656 | - | 21.952 | 14.443 | 8.407 | 12.674 | 1.245 | 6.45 | - | - |
| Shaman Restoration [SHAMAN.RESTO] L206 | - | - | 0.15 | 2 | 0.734 | - | - | - | - | 1 | - | 11.444 | 9.753 | - | 2.349 | 0.3 | - | - |
| Mage Arcane [MAGE.ARCANE] L210 | - | - | 0.2 | 0.61 | 0.4 | - | - | - | 1 | - | 13.731 | 9.098 | 22.913 | - | 0.612 | - | - | 0.8 |
| Mage Fire [MAGE.FIRE] L212 | - | - | 0.2 | 0.174 | 0.4 | - | - | - | 1 | - | 13.791 | 8.768 | 13.576 | - | 0.617 | - | - | 0.8 |
| Mage Frost [MAGE.FROST] L214 | - | - | 0.2 | 0.141 | 0.4 | - | - | - | 1 | - | 13.563 | 7.865 | 5.967 | - | 0.661 | - | - | 0.8 |
| Warlock Affliction [WARLOCK.AFFLI] L218 | - | - | 0.5 | 0.109 | 0.288 | - | - | - | 1 | - | 6.23 | 7.745 | 6.137 | - | 1.256 | - | - | 0.8 |
| Warlock Demonology [WARLOCK.DEMO] L220 | - | - | 0.8 | 0.089 | 0.4 | - | - | - | 1 | - | 8.951 | 5.685 | 3.564 | - | 1.563 | - | - | 0.8 |
| Warlock Destruction [WARLOCK.DESTRO] L222 | - | - | 0.3 | 0.119 | 0.4 | - | - | - | 1 | - | 8.333 | 6.854 | 2.704 | - | 1.165 | - | - | 0.8 |
| Druid Balance [DRUID.BALANCE] L226 | - | - | 0.2 | 0.153 | 0.4 | - | - | - | 1 | - | 10.858 | 9.094 | 8.758 | - | 0.733 | - | - | - |
| Druid Feral (Cat) [DRUID.CAT] L228 | 1.048 | 1 | 0.2 | - | - | 0.477 | - | 0.477 | - | - | 6.182 | 10.685 | 5.103 | 6.182 | - | 3.722 | - | - |
| Druid Feral (Bear) [DRUID.BEAR] L230 | 0.457 | 0.585 | 1 | - | - | 0.229 | - | 0.229 | - | - | 4.043 | 4.925 | 7.259 | 10.332 | - | 3.201 | - | - |
| Druid Restoration [DRUID.RESTO] L232 | - | - | 0.15 | 2 | 0.899 | - | - | - | - | 1 | - | 3.874 | 10.707 | - | 2.5 | - | - | - |

- Defensive / school table. Single-school damage keys not written in a row are filled in as SPELL_POWER × share: Paladin Prot Holy 0.7 → 0.19. Mage Arcane/Fire/Frost and the Warlocks are already explicit. — [Scoring.lua L235-255](AddOns/CheapUpgrades/Scoring.lua)

| Spec | Armor | Def | Dodge% | Parry% | Block% | BlockVal | Health | SpellPen | school dmg |
|---|---|---|---|---|---|---|---|---|---|
| Warrior Arms [WARRIOR.ARMS] L160 | 0.01 | - | - | - | - | - | - | - | - |
| Warrior Fury [WARRIOR.FURY] L162 | 0.01 | - | - | - | - | - | - | - | - |
| Warrior Protection [WARRIOR.PROT] L164 | 0.031 | 0.504 | 4.278 | 4.413 | 0.039 | 0.473 | 0.1 | - | - |
| Paladin Holy [PALADIN.HOLY] L168 | 0.005 | - | - | - | - | - | - | - | - |
| Paladin Protection [PALADIN.PROT] L170 | 0.032 | 0.931 | 5.495 | 5.772 | 3.496 | 0.204 | 0.091 | - | - |
| Paladin Retribution [PALADIN.RET] L172 | 0.01 | - | - | - | - | - | - | - | Holy 0.419 |
| Hunter Beast Mastery [HUNTER.BM] L176 | 0.01 | - | - | - | - | - | - | - | - |
| Hunter Marksmanship [HUNTER.MM] L178 | 0.01 | - | - | - | - | - | - | - | - |
| Hunter Survival [HUNTER.SV] L180 | 0.01 | - | - | - | - | - | - | - | - |
| Hunter Survival (Melee) [HUNTER.SVMELEE] L182 | 0.01 | - | - | - | - | - | - | - | - |
| Rogue Assassination [ROGUE.ASSA] L186 | 0.01 | - | - | - | - | - | - | - | - |
| Rogue Combat [ROGUE.COMBAT] L188 | 0.01 | - | - | - | - | - | - | - | - |
| Rogue Subtlety [ROGUE.SUB] L190 | 0.01 | - | - | - | - | - | - | - | - |
| Priest Discipline [PRIEST.DISC] L194 | 0.002 | - | - | - | - | - | - | - | - |
| Priest Holy [PRIEST.HOLY] L196 | 0.002 | - | - | - | - | - | - | - | - |
| Priest Shadow [PRIEST.SHADOW] L198 | 0.01 | - | - | - | - | - | - | - | Shadow 1 |
| Shaman Elemental [SHAMAN.ELE] L202 | 0.01 | - | - | - | - | - | - | - | Fire 0.31, Nature 0.69 |
| Shaman Enhancement [SHAMAN.ENH] L204 | 0.01 | - | - | - | - | - | - | - | Nature 0.372 |
| Shaman Restoration [SHAMAN.RESTO] L206 | 0.005 | - | - | - | - | - | - | - | - |
| Mage Arcane [MAGE.ARCANE] L210 | 0.002 | - | - | - | - | - | - | - | Arcane 0.6, Fire 0.3, Frost 0.4 |
| Mage Fire [MAGE.FIRE] L212 | 0.002 | - | - | - | - | - | - | - | Fire 1 |
| Mage Frost [MAGE.FROST] L214 | 0.002 | - | - | - | - | - | - | - | Frost 1 |
| Warlock Affliction [WARLOCK.AFFLI] L218 | 0.002 | - | - | - | - | - | - | - | Shadow 1 |
| Warlock Demonology [WARLOCK.DEMO] L220 | 0.002 | - | - | - | - | - | - | - | Fire 0.2, Shadow 0.9 |
| Warlock Destruction [WARLOCK.DESTRO] L222 | 0.002 | - | - | - | - | - | - | - | Fire 0.5, Shadow 0.8 |
| Druid Balance [DRUID.BALANCE] L226 | 0.01 | - | - | - | - | - | - | - | Arcane 0.68, Nature 0.32 |
| Druid Feral (Cat) [DRUID.CAT] L228 | 0.01 | - | - | - | - | - | - | - | - |
| Druid Feral (Bear) [DRUID.BEAR] L230 | 0.172 | 0.981 | 5.151 | - | - | - | 0.083 | - | - |
| Druid Restoration [DRUID.RESTO] L232 | 0.005 | - | - | - | - | - | - | - | - |

- Below 60, percent stats are scaled by `LevelFactor = max(0.3, min(1, level/60))`. Agility's crit share follows `ClassData.agiCrit` (the game's PlayerExpectedStat). Intellect, Spirit and MP5 are interpolated from `LevellingData.lua` ("kills per hour with drinking"). — [Scoring.lua L474-480, L256-262, L282-312](AddOns/CheapUpgrades/Scoring.lua); [LevellingData.lua L1-4](AddOns/CheapUpgrades/LevellingData.lua)

| Spec | level 20 | level 30 | level 40 | level 50 |
|---|---|---|---|---|
| PALADIN.RET L8 | Int 0.756, Spi 0.177, MP5 0.817 | Int 0.653, Spi 0.4, MP5 1.345 | Int 0.625, Spi 0.4, MP5 1.129 | Int 0.62, Spi 0.4, MP5 1.108 |
| PALADIN.PROT L9 | Int 0.157, Spi 0.017, MP5 0.062 | Int 0.052, Spi 0, MP5 0.006 | Int 0.276, Spi 0.09, MP5 0.303 | Int 0.335, Spi 0.108, MP5 0.315 |
| PRIEST.SHADOW L10 | Int 0.26, Spi 0.562, MP5 1.518 | Int 0.249, Spi 0.8, MP5 1.954 | Int 0.241, Spi 0.8, MP5 1.898 | Int 0.239, Spi 0.8, MP5 1.87 |
| SHAMAN.ELE L11 | Int 0.156, Spi 0.342, MP5 0.964 | Int 0.169, Spi 0.4, MP5 0.991 | Int 0.179, Spi 0.4, MP5 0.972 | Int 0.183, Spi 0.4, MP5 0.957 |
| SHAMAN.ENH L12 | Int 0.75, Spi 0.31, MP5 1.315 | Int 0.769, Spi 0.4, MP5 1.337 | Int 0.774, Spi 0.4, MP5 1.303 | Int 0.776, Spi 0.4, MP5 1.265 |
| DRUID.BALANCE L13 | Int 0.163, Spi 0.044, MP5 0.099 | Int 0.162, Spi 0.289, MP5 0.557 | Int 0.159, Spi 0.4, MP5 0.77 | Int 0.155, Spi 0.4, MP5 0.72 |
| HUNTER.MM L14 | Int 0.44, Spi 0.4, MP5 1.18 | Int 0.418, Spi 0.4, MP5 1.037 | Int 0.415, Spi 0.4, MP5 1.011 | Int 0.413, Spi 0.4, MP5 0.992 |
| HUNTER.SV L15 | Int 0.475, Spi 0.289, MP5 1.076 | Int 0.463, Spi 0.4, MP5 1.235 | Int 0.463, Spi 0.4, MP5 1.205 | Int 0.461, Spi 0.4, MP5 1.176 |
| HUNTER.SVMELEE L16 | Int 0.704, Spi 0.368, MP5 1.672 | Int 0.655, Spi 0.4, MP5 1.488 | Int 0.636, Spi 0.4, MP5 1.353 | Int 0.632, Spi 0.4, MP5 1.356 |
| HUNTER.BM L17 | Int 0.436, Spi 0.4, MP5 1.075 | Int 0.419, Spi 0.4, MP5 0.963 | Int 0.375, Spi 0.4, MP5 1.002 | Int 0.375, Spi 0.4, MP5 0.97 |
| MAGE.ARCANE L18 | Int 0.588, Spi 0, MP5 0 | Int 0.593, Spi 0.358, MP5 0.553 | Int 0.609, Spi 0.4, MP5 0.649 | Int 0.605, Spi 0.4, MP5 0.586 |
| MAGE.FIRE L19 | Int 0.149, Spi 0.152, MP5 0.258 | Int 0.156, Spi 0.4, MP5 0.639 | Int 0.167, Spi 0.4, MP5 0.641 | Int 0.171, Spi 0.4, MP5 0.622 |
| MAGE.FROST L20 | Int 0.126, Spi 0.108, MP5 0.21 | Int 0.135, Spi 0.4, MP5 0.678 | Int 0.139, Spi 0.4, MP5 0.692 | Int 0.14, Spi 0.4, MP5 0.667 |
| WARLOCK.AFFLI L21 | Int 0.108, Spi 0.086, MP5 0.377 | Int 0.109, Spi 0.145, MP5 0.634 | Int 0.109, Spi 0.196, MP5 0.855 | Int 0.109, Spi 0.241, MP5 1.051 |
| WARLOCK.DEMO L22 | Int 0.088, Spi 0.094, MP5 0.385 | Int 0.09, Spi 0.213, MP5 0.833 | Int 0.09, Spi 0.294, MP5 1.148 | Int 0.09, Spi 0.368, MP5 1.439 |
| WARLOCK.DESTRO L23 | Int 0.119, Spi 0.17, MP5 0.498 | Int 0.119, Spi 0.279, MP5 0.814 | Int 0.119, Spi 0.368, MP5 1.073 | Int 0.119, Spi 0.4, MP5 1.166 |
| PALADIN.RET L29 |  |
| PALADIN.PROT L30 |  |

#### D. CheapUpgrades: "Pure Sim" weights (`PureSimData.lua`) and tank "Questing" weights (`QuestingData.lua`)
- Pure Sim: "new simulations (wowsims-forever ... commit 3262c758f, item database of game build 1.60.1.71037): each spec's default build on wowsims' site ... 30 s fights of varying length, melee in front of the mob, spell damage of one school and spell penetration simulated". There is no healer table. — [PureSimData.lua L1-8](AddOns/CheapUpgrades/PureSimData.lua)

| Spec | Str | Agi | Sta | Int | Spi | AP | RAP | FeralAP | SP | Heal | Hit% | Crit% | Haste% | Exp% | MP5 | MH DPS | OH DPS | Rng DPS |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| DRUID.BALANCE L14 | - | - | 0.2 | 0.139 | 0.4 | - | - | - | 1 | - | 9.223 | 7.699 | 5.004 | - | 0.733 | - | - | - |
| DRUID.BEAR L15 | 0.459 | 0.541 | 1 | - | - | 0.23 | - | 0.23 | - | - | 4.59 | 4.434 | 4.377 | 11.498 | - | 3.216 | - | - |
| DRUID.CAT L16 | 0.931 | 1 | 0.2 | - | - | 0.423 | - | 0.423 | - | - | 6.959 | 11.279 | 2.251 | 12.641 | - | 3.216 | - | - |
| HUNTER.BM L17 | - | 1 | 0.2 | 0.81 | 0.4 | 0.405 | 0.405 | - | - | - | 13.143 | 10.247 | 2.597 | 5.743 | 0.965 | 0.769 | - | 2.912 |
| HUNTER.MM L18 | - | 1 | 0.2 | 1.167 | 0.4 | 0.394 | 0.394 | - | - | - | 11.534 | 11.262 | 1.863 | - | 0.981 | - | - | 3.05 |
| HUNTER.SV L19 | 0.177 | 1 | 0.2 | 0.47 | 0.4 | 0.428 | 0.251 | - | - | - | 11.094 | 10.684 | 4.567 | 3.372 | 1.16 | 2.491 | - | 1.918 |
| HUNTER.SVMELEE L20 | 0.355 | 1 | 0.2 | 1.211 | 0.4 | 0.575 | 0.22 | - | - | - | 5.217 | 11.765 | 5.446 | 13.28 | 1.33 | 3.915 | 1.413 | 0.518 |
| MAGE.ARCANE L21 | - | - | 0.2 | 0.615 | 0.4 | - | - | - | 1 | - | 14.297 | 8.174 | 10.389 | - | 0.612 | - | - | 0.8 |
| MAGE.FIRE L22 | - | - | 0.2 | 0.186 | 0.4 | - | - | - | 1 | - | 16.811 | 7.447 | 9.267 | - | 0.617 | - | - | 0.8 |
| MAGE.FROST L23 | - | - | 0.2 | 0.13 | 0.4 | - | - | - | 1 | - | 15.087 | 8.236 | 5.035 | - | 0.661 | - | - | 0.8 |
| PALADIN.PROT L24 | 0.158 | 0.503 | 1 | 0.459 | 0.1 | 0.062 | - | - | 0.251 | - | 4.067 | 2.121 | 1.315 | 5.11 | 0.285 | 0.864 | - | - |
| PALADIN.RET L25 | 1 | 0.9 | 0.2 | 0.729 | 0.4 | 0.455 | - | - | 1.093 | - | 16.2 | 19.722 | 12.123 | 23.264 | 1.089 | 5.893 | - | - |
| PRIEST.SHADOW L26 | - | - | 0.2 | 0.241 | 0.8 | - | - | - | 1 | - | 10.306 | 10.636 | 13.228 | - | 1.854 | - | - | 1 |
| ROGUE.ASSA L27 | 0.583 | 1 | 0.2 | - | - | 0.583 | - | - | - | - | 12.319 | 12.823 | 5.33 | 24.992 | - | 4.303 | 2.02 | 0.3 |
| ROGUE.COMBAT L28 | 0.66 | 1 | 0.2 | - | - | 0.66 | - | - | - | - | 12.917 | 10.07 | 6.28 | 23.848 | - | 7.075 | 1.971 | 0.3 |
| ROGUE.SUB L29 | 0.664 | 1 | 0.2 | - | - | 0.664 | - | - | - | - | 12.215 | 9.919 | 6.847 | 16.196 | - | 5.463 | 1.567 | 0.3 |
| SHAMAN.ELE L30 | - | - | 0.2 | 0.287 | 0.4 | - | - | - | 1 | - | 12.974 | 7.783 | 3.486 | - | 0.948 | 0.3 | - | - |
| SHAMAN.ENH L31 | 1 | 0.539 | 0.2 | 1.169 | 0.4 | 0.5 | - | - | 0.748 | - | 30.996 | 16.922 | 10.126 | 39.847 | 1.245 | 7.186 | - | - |
| WARLOCK.AFFLI L32 | - | - | 0.5 | 0.118 | 0.288 | - | - | - | 1 | - | 6.089 | 7.267 | 1.3 | - | 1.256 | - | - | 0.8 |
| WARLOCK.DEMO L33 | - | - | 0.8 | 0.258 | 0.4 | - | - | - | 1 | - | 10.688 | 5.739 | 1.41 | - | 1.563 | - | - | 0.8 |
| WARLOCK.DESTRO L34 | - | - | 0.3 | 0.367 | 0.4 | - | - | - | 1 | - | 9.165 | 6.612 | 2.846 | - | 1.165 | - | - | 0.8 |
| WARRIOR.ARMS L35 | 1 | 0.84 | 0.2 | - | - | 0.5 | - | - | - | - | 23.729 | 17.89 | 13.734 | 32.784 | - | 7.059 | - | 0.2 |
| WARRIOR.FURY L36 | 1 | 0.762 | 0.2 | - | - | 0.5 | - | - | - | - | 14.683 | 15.433 | 8.652 | 21.671 | - | 4.31 | 2.119 | 0.2 |
| WARRIOR.PROT L37 | 0.498 | 0.598 | 1 | - | - | 0.23 | - | - | - | - | 8.391 | 4.913 | 1.316 | 16.679 | - | 1.729 | - | 0.2 |

| Spec | Armor | Def | Dodge% | Parry% | Block% | BlockVal | Health | SpellPen | school dmg |
|---|---|---|---|---|---|---|---|---|---|
| DRUID.BALANCE L14 | 0.01 | - | - | - | - | - | - | 1.323 | Arcane 0.632, Nature 0.368 |
| DRUID.BEAR L15 | 0.171 | 0.985 | 5.272 | - | - | - | 0.083 | - | - |
| DRUID.CAT L16 | 0.01 | - | - | - | - | - | - | - | - |
| HUNTER.BM L17 | 0.01 | - | - | - | - | - | - | 0.172 | - |
| HUNTER.MM L18 | 0.01 | - | - | - | - | - | - | 0.662 | - |
| HUNTER.SV L19 | 0.01 | - | - | - | - | - | - | 0.446 | - |
| HUNTER.SVMELEE L20 | 0.01 | - | - | - | - | - | - | 0.306 | - |
| MAGE.ARCANE L21 | 0.002 | - | - | - | - | - | - | 1.771 | Arcane 0.679, Fire 0.321 |
| MAGE.FIRE L22 | 0.002 | - | - | - | - | - | - | 1.836 | Arcane 0.076, Fire 0.924 |
| MAGE.FROST L23 | 0.002 | - | - | - | - | - | - | - | Frost 1 |
| PALADIN.PROT L24 | 0.032 | 0.9 | 5.54 | 5.771 | 2.429 | 0.258 | 0.091 | - | Holy 0.251 |
| PALADIN.RET L25 | 0.01 | - | - | - | - | - | - | 0.113 | Holy 1.093 |
| PRIEST.SHADOW L26 | 0.01 | - | - | - | - | - | - | 1.305 | Shadow 1 |
| ROGUE.ASSA L27 | 0.01 | - | - | - | - | - | - | 0.148 | - |
| ROGUE.COMBAT L28 | 0.01 | - | - | - | - | - | - | 0.15 | - |
| ROGUE.SUB L29 | 0.01 | - | - | - | - | - | - | 0.122 | - |
| SHAMAN.ELE L30 | 0.01 | - | - | - | - | - | - | 1.912 | Fire 0.111, Nature 0.889 |
| SHAMAN.ENH L31 | 0.01 | - | - | - | - | - | - | 1.587 | Fire 0.349, Nature 0.399 |
| WARLOCK.AFFLI L32 | 0.002 | - | - | - | - | - | - | 0.323 | Shadow 0.998 |
| WARLOCK.DEMO L33 | 0.002 | - | - | - | - | - | - | 0.962 | Fire 0.841, Shadow 0.121 |
| WARLOCK.DESTRO L34 | 0.002 | - | - | - | - | - | - | 0.52 | Fire 0.687, Shadow 0.27 |
| WARRIOR.ARMS L35 | 0.01 | - | - | - | - | - | - | - | - |
| WARRIOR.FURY L36 | 0.01 | - | - | - | - | - | - | - | - |
| WARRIOR.PROT L37 | 0.046 | 0.679 | 5.383 | 5.659 | - | 0.691 | 0.1 | - | - |

- Pure Sim levelling rows (Int/Spi/MP5). There is also a `hasteShare` table for casters, e.g. DRUID.BALANCE 0.663, "the share of the 30 s fight's haste value kept for levelling". — [PureSimData.lua L39-70](AddOns/CheapUpgrades/PureSimData.lua)

| Spec | level 20 | level 30 | level 40 | level 50 |
|---|---|---|---|---|
| DRUID.BALANCE L41 | Int 0.149, Spi 0.044, MP5 0.099 | Int 0.148, Spi 0.289, MP5 0.557 | Int 0.145, Spi 0.4, MP5 0.77 | Int 0.141, Spi 0.4, MP5 0.72 |
| HUNTER.BM L42 | Int 0.864, Spi 0.4, MP5 1.075 | Int 0.847, Spi 0.4, MP5 0.963 | Int 0.81, Spi 0.4, MP5 1.002 | Int 0.81, Spi 0.4, MP5 0.97 |
| HUNTER.MM L43 | Int 1.194, Spi 0.4, MP5 1.18 | Int 1.172, Spi 0.4, MP5 1.037 | Int 1.169, Spi 0.4, MP5 1.011 | Int 1.167, Spi 0.4, MP5 0.992 |
| HUNTER.SV L44 | Int 0.484, Spi 0.289, MP5 1.076 | Int 0.472, Spi 0.4, MP5 1.235 | Int 0.471, Spi 0.4, MP5 1.205 | Int 0.469, Spi 0.4, MP5 1.176 |
| HUNTER.SVMELEE L45 | Int 1.284, Spi 0.368, MP5 1.672 | Int 1.235, Spi 0.4, MP5 1.488 | Int 1.216, Spi 0.4, MP5 1.353 | Int 1.212, Spi 0.4, MP5 1.356 |
| MAGE.ARCANE L46 | Int 0.615, Spi 0, MP5 0 | Int 0.615, Spi 0.358, MP5 0.553 | Int 0.615, Spi 0.4, MP5 0.649 | Int 0.615, Spi 0.4, MP5 0.586 |
| MAGE.FIRE L47 | Int 0.186, Spi 0.152, MP5 0.258 | Int 0.186, Spi 0.4, MP5 0.639 | Int 0.186, Spi 0.4, MP5 0.641 | Int 0.186, Spi 0.4, MP5 0.622 |
| MAGE.FROST L48 | Int 0.127, Spi 0.108, MP5 0.21 | Int 0.127, Spi 0.4, MP5 0.678 | Int 0.128, Spi 0.4, MP5 0.692 | Int 0.129, Spi 0.4, MP5 0.667 |
| PALADIN.PROT L49 | Int 0.354, Spi 0.016, MP5 0.058 | Int 0.354, Spi 0, MP5 0.005 | Int 0.409, Spi 0.084, MP5 0.282 | Int 0.463, Spi 0.1, MP5 0.293 |
| PALADIN.RET L50 | Int 0.865, Spi 0.177, MP5 0.817 | Int 0.762, Spi 0.4, MP5 1.345 | Int 0.734, Spi 0.4, MP5 1.129 | Int 0.729, Spi 0.4, MP5 1.108 |
| PRIEST.SHADOW L51 | Int 0.261, Spi 0.562, MP5 1.518 | Int 0.251, Spi 0.8, MP5 1.954 | Int 0.243, Spi 0.8, MP5 1.898 | Int 0.24, Spi 0.8, MP5 1.87 |
| SHAMAN.ELE L52 | Int 0.287, Spi 0.342, MP5 0.964 | Int 0.287, Spi 0.4, MP5 0.991 | Int 0.287, Spi 0.4, MP5 0.972 | Int 0.287, Spi 0.4, MP5 0.957 |
| SHAMAN.ENH L53 | Int 1.169, Spi 0.31, MP5 1.315 | Int 1.169, Spi 0.4, MP5 1.337 | Int 1.169, Spi 0.4, MP5 1.303 | Int 1.169, Spi 0.4, MP5 1.265 |
| WARLOCK.AFFLI L54 | Int 0.118, Spi 0.086, MP5 0.377 | Int 0.118, Spi 0.145, MP5 0.634 | Int 0.118, Spi 0.196, MP5 0.855 | Int 0.118, Spi 0.241, MP5 1.051 |
| WARLOCK.DEMO L55 | Int 0.257, Spi 0.094, MP5 0.385 | Int 0.258, Spi 0.213, MP5 0.833 | Int 0.258, Spi 0.294, MP5 1.148 | Int 0.258, Spi 0.368, MP5 1.439 |
| WARLOCK.DESTRO L56 | Int 0.367, Spi 0.17, MP5 0.498 | Int 0.367, Spi 0.279, MP5 0.814 | Int 0.367, Spi 0.368, MP5 1.073 | Int 0.367, Spi 0.4, MP5 1.166 |

- Questing (tanks played as damage dealers while levelling): "the damage side of the same wowsims tank sims ... the best damage stat = 1; Stamina 0.2 and Armor 0.01". — [QuestingData.lua L1-16](AddOns/CheapUpgrades/QuestingData.lua)

| Spec | Str | Agi | Sta | Int | Spi | AP | RAP | FeralAP | SP | Heal | Hit% | Crit% | Haste% | Exp% | MP5 | MH DPS | OH DPS | Rng DPS |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| DRUID.BEAR L10 | 1 | 0.408 | 0.2 | - | - | 0.5 | - | 0.5 | - | - | 8.96 | 10.772 | 15.776 | 18.056 | - | 7 | - | - |
| PALADIN.PROT L11 | 0.7 | 0.39 | 0.2 | 1.222 | 0.4 | 0.291 | - | - | 1 | - | 17.969 | 9.014 | 4.458 | 19.583 | 1.133 | 4.08 | - | - |
| WARRIOR.PROT L12 | 1 | 0.301 | 0.2 | - | - | 0.482 | - | - | - | - | 15.416 | 10.653 | 5.931 | 26.806 | - | 3.348 | - | 0.2 |

| Spec | Armor | Def | Dodge% | Parry% | Block% | BlockVal | Health | SpellPen | school dmg |
|---|---|---|---|---|---|---|---|---|---|
| DRUID.BEAR L10 | 0.01 | - | - | - | - | - | 0.0167 | - | - |
| PALADIN.PROT L11 | 0.01 | 0.069 | - | - | 9.381 | - | 0.0182 | - | - |
| WARRIOR.PROT L12 | 0.01 | - | - | - | 0.02 | 0.736 | 0.02 | - | - |

#### E. UsefulPlatesAndTooltips ("DoesItDiePlus") 0.9.169: `M.SPECS` (ForeverSim, per rating point)
- Header: "Stat weights from ForeverSim, https://www.wowsims.com/forever/ ... wowsims/forever release v1.0.61 (2026-12-15) ... game build 1.60.1.71427 ... read unrounded from the Stat Weights window (Show as: Weights)". "A weight is per point of the item's stat, in points of the measure's reference stat. Forever pays an item's hit and crit into both the melee and the spell pool, so those keys carry both weights". Hit and haste that the sim left out or measured negative are "filled from the sim repo's EP presets as a ratio to crit". Weights smaller than their 90% CI are dropped, and negatives count as 0. The healers use the addon's own heuristic ("1 * +Healing, 1 * Spell Power, 0.325 * Intellect, 0.275 * Spirit, 0.6 * MP5, 0.265 * Crit and 0.49 * Haste"), NOT a simulation. — [Weights.lua L1-27](AddOns/UsefulPlatesAndTooltips/Modules/StatsInfo/Weights.lua); [LICENSE-ForeverSim.txt](AddOns/UsefulPlatesAndTooltips/Modules/StatsInfo/LICENSE-ForeverSim.txt)
- The weights are keyed by Blizzard `ITEM_MOD_*_SHORT` names. CRIT/HIT carry identical values on the `_MELEE_`, `_RANGED_`, `_SPELL_` variants (I checked all 32 rows: no mismatch), so only one column is shown. Tanks have separate "survival" (reference Armor) and "threat" measures. "MH/OH/Rng DPS" = worth per point of weapon DPS in that slot.

| Spec | MH DPS | OH DPS | Rng DPS | Str | Agi | Sta | Int | Spi | AP | RAP | SpellPower | SpellDmg | Healing | Hit rtg | Crit rtg | Haste rtg | Exp rtg | ArP rtg | MP5 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Druid Feral (Bear) — survival (ref Armor) L35 | 0 | 0 | 0 | - | - | 9.0745 | - | - | - | - | - | - | - | - | - | - | 7.2945 | - | - |
| Druid Feral (Bear) — threat (ref Agility) L42 | 12.285 | 0 | 0 | 1.9305 | 1 | 0.0683 | - | - | 0.8775 | - | - | - | - | 2.9314 | 1.5455 | 0.656 | 5.1877 | 0.3054 | - |
| Druid Feral (Cat) — damage (ref Agility) L63 | 3.346 | 0 | 0 | 0.9205 | 1 | - | - | - | 0.3808 | - | - | - | - | 0.8395 | 0.7901 | 0.439 | 0.8 | 0.1348 | - |
| Druid Balance — damage (ref Spell Damage) L83 | 0 | 0 | 0 | - | - | - | 0.1104 | - | - | - | 1 | 1 | - | 1.2275 | 0.6174 | 0.863 | - | - | - |
| Druid Restoration — healing (ref Healing) L102 | 0 | 0 | 0 | - | - | - | 0.325 | 0.275 | - | - | 1 | - | 1 | - | 0.265 | 0.49 | - | - | 0.6 |
| Hunter Beast Mastery — damage (ref Agility) L117 | 0.409 | 0 | 3.129 | - | 1 | - | 0.4135 | 0.0208 | 0.3388 | 0.3388 | - | - | - | 1.4672 | 0.967 | 0.6784 | 0.4739 | 0.114 | 0.0596 |
| Hunter Marksmanship — damage (ref Agility) L140 | 0 | 0 | 3.303 | - | 1 | - | 0.5083 | 0.0722 | 0.3354 | 0.3354 | - | - | - | 1.4083 | 0.9282 | 0.6894 | 0.1295 | 0.1192 | 0.2287 |
| Hunter Survival — damage (ref Agility) L163 | 0 | 0 | 3.241 | - | 1 | - | 0.4774 | 0.0802 | 0.3208 | 0.3208 | - | - | - | 1.114 | 0.7342 | 0.6802 | - | 0.1168 | 0.2156 |
| Mage Arcane — damage (ref Spell Damage) L187 | 0 | 0 | 0 | - | - | - | 0.8974 | 0.192 | - | - | 1 | 1 | - | 1.5525 | 0.6962 | 0.7308 | - | - | 0.1576 |
| Mage Fire — damage (ref Spell Damage) L208 | 0 | 0 | 0 | - | - | - | 0.7208 | 0.427 | - | - | 1 | 1 | - | 1.4864 | 1.0022 | 0.8371 | - | - | 0.6864 |
| Mage Frost — damage (ref Spell Damage) L229 | 0 | 0 | 0 | - | - | - | 0.2622 | 0.1471 | - | - | 1 | 1 | - | 1.6309 | 0.7321 | 0.9715 | - | - | 0.1859 |
| Paladin Protection — survival (ref Armor) L251 | 0 | 0 | 0 | 0.0943 | 3.2347 | 18.2606 | - | - | - | - | 0.4987 | 0.4987 | - | - | - | 3.1551 | 10.7191 | - | - |
| Paladin Protection — threat (ref Strength) L266 | 5.804 | 0 | 0 | 1 | 0.826 | - | - | - | 0.455 | - | 1.9144 | 1.9144 | - | 1.3574 | 1.5779 | 1.8252 | 4.395 | 0.0623 | - |
| Paladin Retribution — damage (ref Strength) L289 | 5.891 | 0 | 0 | 1 | 0.7778 | - | 0.6163 | - | 0.4167 | - | 0.8097 | 0.8097 | - | 2.9667 | 1.1319 | 1.0364 | 2.2779 | 0.0929 | - |
| Paladin Holy — healing (ref Healing) L312 | 0 | 0 | 0 | - | - | - | 0.325 | 0.275 | - | - | 1 | - | 1 | - | 0.265 | 0.49 | - | - | 0.6 |
| Priest Shadow — damage (ref Spell Damage) L327 | 0 | 0 | 0 | - | - | - | 0.2649 | 0.0281 | - | - | 1 | 1 | - | 1.1316 | 1.0033 | - | - | - | - |
| Priest Discipline — damage (ref Spell Damage) L345 | 0 | 0 | 0 | - | - | - | 0.58 | 0.57 | - | - | 1 | 1 | - | 0.37 | 0.32 | 0.43 | - | - | 1.46 |
| Priest Holy — healing (ref Healing) L366 | 0 | 0 | 0 | - | - | - | 0.325 | 0.275 | - | - | 1 | - | 1 | - | 0.265 | 0.49 | - | - | 0.6 |
| Rogue Combat — damage (ref Attack Power) L381 | 9.588 | 3.408 | 0 | 1.1 | 1.8708 | - | - | - | 1 | - | - | - | - | 1.7347 | 1.561 | 1.3732 | 2.1756 | 0.3713 | - |
| Rogue Subtlety — damage (ref Attack Power) L401 | 8.214 | 3.931 | 0 | 1.1 | 1.7861 | - | - | - | 1 | - | - | - | - | 1.8271 | 1.4608 | 1.5037 | 2.2357 | 0.3874 | - |
| Rogue Assassination — damage (ref Attack Power) L421 | 7.342 | 2.802 | 0 | 1.1 | 1.9772 | - | - | - | 1 | - | - | - | - | 1.8501 | 1.8867 | 1.3598 | 2.6093 | 0.4119 | - |
| Shaman Elemental — damage (ref Spell Damage) L443 | 0 | 0 | 0 | - | - | - | 0.2415 | 0.0588 | - | - | 1 | 1 | - | 0.8839 | 0.6809 | 0.9613 | - | - | 0.1683 |
| Shaman Enhancement — damage (ref Attack Power) L464 | 14.001 | 0 | 0 | 2.2 | 1.5245 | - | 2.1964 | - | 1 | - | 1.9438 | 1.9438 | - | 8.181 | 3.0918 | 3.5661 | 4.8409 | 0.3582 | - |
| Shaman Restoration — healing (ref Healing) L488 | 0 | 0 | 0 | - | - | - | 0.325 | 0.275 | - | - | 1 | - | 1 | - | 0.265 | 0.49 | - | - | 0.6 |
| Warlock Affliction — damage (ref Spell Damage) L503 | 0 | 0 | 0 | - | - | - | 0.296 | - | - | - | 1 | 1 | - | 0.594 | 0.7404 | 0.4239 | - | - | 0.3165 |
| Warlock Demonology — damage (ref Spell Damage) L522 | 0 | 0 | 0 | - | - | - | 0.3816 | 0.18 | - | - | 1 | 1 | - | 1.327 | 0.6985 | 0.8697 | - | - | 0.3486 |
| Warlock Destruction — damage (ref Spell Damage) L543 | 0 | 0 | 0 | - | - | - | 0.2859 | 0.1131 | - | - | 1 | 1 | - | 1.0696 | 0.6987 | 0.7945 | - | - | 0.258 |
| Warlock Destruction (DS/Ruin) — damage (ref Spell Damage) L564 | 0 | 0 | 0 | - | - | - | 0.371 | 0.1224 | - | - | 1 | 1 | - | 0.9469 | 0.8733 | 0.7294 | - | - | 0.2712 |
| Warrior Protection — survival (ref Armor) L587 | 0 | 0 | 0 | 0.3327 | 2.6134 | 14.8748 | - | - | - | - | - | - | - | - | - | - | 13.5448 | - | - |
| Warrior Protection — threat (ref Strength) L597 | 2.36 | 0 | 0 | 1 | 0.2831 | - | - | - | 0.4481 | - | - | - | - | - | 0.6237 | 0.5578 | 3.2289 | 0.1797 | - |
| Warrior Arms — damage (ref Strength) L613 | 7.597 | 0 | 0 | 1 | 0.8461 | - | - | - | 0.4545 | - | - | - | - | 2.4751 | 1.1416 | 0.6305 | 0.7527 | 0.2157 | - |
| Warrior Fury — damage (ref Strength) L632 | 4.798 | 1.606 | 0 | 1 | 0.7661 | - | - | - | 0.4545 | - | - | - | - | 0.9021 | 1.0226 | 0.8838 | 1.2012 | 0.189 | - |

| Spec | PhysDmg | school dmg | Def rtg | Parry rtg | Block rtg | BlockVal | ExtraArmor | Armor (RESISTANCE0) | hit cap steps | exp cap | approx |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Druid Feral (Bear) — survival (ref Armor) L35 | - | - | 12.1817 | - | - | - | 1 | 1 | melee: from 8% worth 0 | 6.5% | - |
| Druid Feral (Bear) — threat (ref Agility) L42 | 4.381 | - | - | - | - | - | - | - | melee: from 8% worth 0 | 6.5% | - |
| Druid Feral (Cat) — damage (ref Agility) L63 | 2.6904 | - | - | - | - | - | - | - | melee: from 8% worth 0 | 6.5% | - |
| Druid Balance — damage (ref Spell Damage) L83 | - | Nature 0.3572, Arcane 0.6428 | - | - | - | - | - | - | spell: from 17% worth 0 | - | - |
| Druid Restoration — healing (ref Healing) L102 | - | - | - | - | - | - | - | - | - | - | yes |
| Hunter Beast Mastery — damage (ref Agility) L117 | 0.9481 | - | - | - | - | - | - | - | ranged: from 8% worth 0 | - | - |
| Hunter Marksmanship — damage (ref Agility) L140 | 1.0009 | - | - | - | - | - | - | - | ranged: from 8% worth 0 | - | - |
| Hunter Survival — damage (ref Agility) L163 | 0.9822 | - | - | - | - | - | - | - | ranged: from 8% worth 0 | - | - |
| Mage Arcane — damage (ref Spell Damage) L187 | - | Fire 0.1113, Arcane 0.8887 | - | - | - | - | - | - | spell: from 17% worth 0 | - | - |
| Mage Fire — damage (ref Spell Damage) L208 | - | Fire 0.8777, Arcane 0.1223 | - | - | - | - | - | - | spell: from 17% worth 0 | - | - |
| Mage Frost — damage (ref Spell Damage) L229 | - | Frost 1 | - | - | - | - | - | - | spell: from 17% worth 0 | - | - |
| Paladin Protection — survival (ref Armor) L251 | - | Holy 0.4987 | 15.7682 | 2.4723 | - | 2.4436 | 1 | 1 | melee: from 8% worth 0 | 6.5% | - |
| Paladin Protection — threat (ref Strength) L266 | - | Holy 1.9144 | - | - | 1.3445 | - | - | - | melee: from 8% worth 0 | 6.5% | - |
| Paladin Retribution — damage (ref Strength) L289 | - | Holy 0.6589 | - | - | - | - | - | - | melee: from 8% worth 0 | 6.5% | - |
| Paladin Holy — healing (ref Healing) L312 | - | - | - | - | - | - | - | - | - | - | yes |
| Priest Shadow — damage (ref Spell Damage) L327 | - | Shadow 1 | - | - | - | - | - | - | spell: from 17% worth 0 | - | - |
| Priest Discipline — damage (ref Spell Damage) L345 | - | Holy 0.81, Shadow 0.19 | - | - | - | - | - | - | spell: from 17% worth 0 | - | yes |
| Priest Holy — healing (ref Healing) L366 | - | - | - | - | - | - | - | - | - | - | yes |
| Rogue Combat — damage (ref Attack Power) L381 | 8.2763 | - | - | - | - | - | - | - | melee: from 27% worth 0 | 6.5% | - |
| Rogue Subtlety — damage (ref Attack Power) L401 | 11.2596 | - | - | - | - | - | - | - | melee: from 27% worth 0 | 6.5% | - |
| Rogue Assassination — damage (ref Attack Power) L421 | 9.6635 | - | - | - | - | - | - | - | melee: from 27% worth 0 | 6.5% | - |
| Shaman Elemental — damage (ref Spell Damage) L443 | - | Fire 0.1067, Nature 0.8933 | - | - | - | - | - | - | spell: from 17% worth 0 | - | - |
| Shaman Enhancement — damage (ref Attack Power) L464 | - | Fire 0.7406, Nature 1.0031 | - | - | - | - | - | - | melee: from 8% worth 0.37; from 20% worth 0.33; from 27% worth 0 | 6.5% | - |
| Shaman Restoration — healing (ref Healing) L488 | - | - | - | - | - | - | - | - | - | - | yes |
| Warlock Affliction — damage (ref Spell Damage) L503 | - | Shadow 1 | - | - | - | - | - | - | spell: from 17% worth 0 | - | - |
| Warlock Demonology — damage (ref Spell Damage) L522 | - | Fire 0.0905, Shadow 0.9095 | - | - | - | - | - | - | spell: from 17% worth 0 | - | - |
| Warlock Destruction — damage (ref Spell Damage) L543 | - | Fire 0.6523, Shadow 0.3477 | - | - | - | - | - | - | spell: from 17% worth 0 | - | - |
| Warlock Destruction (DS/Ruin) — damage (ref Spell Damage) L564 | - | Fire 0.0926, Shadow 0.9074 | - | - | - | - | - | - | spell: from 17% worth 0 | - | - |
| Warrior Protection — survival (ref Armor) L587 | - | - | 3.386 | - | - | 5.8346 | 1 | 1 | melee: from 8% worth 0 | 6.5% | - |
| Warrior Protection — threat (ref Strength) L597 | - | - | - | - | - | 0.5585 | - | - | melee: from 8% worth 0 | 6.5% | - |
| Warrior Arms — damage (ref Strength) L613 | - | - | - | - | - | - | - | - | melee: from 8% worth 0.12; from 27% worth 0 | 6.5% | - |
| Warrior Fury — damage (ref Strength) L632 | - | - | - | - | - | - | - | - | melee: from 8% worth 0.34; from 27% worth 0 | 6.5% | - |

- Paladin Holy, Priest Holy, Druid Restoration and Shaman Restoration share the same heuristic row. Priest Discipline is the wowsims `SmiteEpWeights` preset, marked approximate. Warlock Destruction has a second "DS/Ruin" row. — [Weights.lua L102-115, L312-380, L564](AddOns/UsefulPlatesAndTooltips/Modules/StatsInfo/Weights.lua)

#### F. Cross-addon comparison at level 60 (per 1%, main stat = 1)
GQ = GearQuest `ScoringWeights60`; CU = CheapUpgrades Current; UPT* = UsefulPlatesAndTooltips per-rating weight ÷ its main-stat weight × CheapUpgrades' rating-per-1% (14 crit, 10 hit, 10 haste). **UPT* is my own conversion**, valid only if CheapUpgrades' rating table is right (see next section).

| Class / spec | Main stat | Crit per 1% (GQ / CU / UPT*) | Hit per 1% (GQ / CU / UPT*) | Haste per 1% (GQ / CU / UPT*) |
|---|---|---|---|---|
| Warrior Arms | STR | 8.4 / 14.866 / 16.0 | 6.75 / 12.427 / 24.8 | 4 / 3.863 / 6.3 |
| Warrior Fury | STR | 9.1 / 17.776 / 14.3 | 7.25 / 13.087 / 9.0 | 4.5 / 7.935 / 8.8 |
| Paladin Retribution | STR | 7.98 / 13.553 / 15.8 | 6.85 / 19.02 / 29.7 | 4.7 / 4.08 / 10.4 |
| Hunter Beast Mastery | AGI | 10.92 / 12.455 / 13.5 | 11 / 12.523 / 14.7 | 6.5 / 4.545 / 6.8 |
| Hunter Marksmanship | AGI | 11.9 / 12.319 / 13.0 | 11.75 / 11.104 / 14.1 | 6.5 / 5.378 / 6.9 |
| Hunter Survival | AGI | 11.2 / 11.676 / 10.3 | 11 / 4.287 / 11.1 | 6.5 / 11.598 / 6.8 |
| Rogue Assassination | AGI | 12.6 / 11.651 / 13.4 | 9.25 / 8.392 / 9.4 | 8.5 / 4.2 / 6.9 |
| Rogue Combat | AGI | 11.9 / 9.84 / 11.7 | 10 / 7.974 / 9.3 | 6.5 / 7.959 / 7.3 |
| Rogue Subtlety | AGI | 14 / 10.672 / 11.5 | 9.25 / 8.844 / 10.2 | 6 / 4.525 / 8.4 |
| Druid Feral (Cat) | AGI | 11.9 / 10.685 / 11.1 | 6.5 / 6.182 / 8.4 | 6 / 5.103 / 4.4 |
| Shaman Enhancement | STR | 11.9 / 14.443 / 19.7 | 7 / 21.952 / 37.2 | 5.5 / 8.407 / 16.2 |
| Shaman Elemental | SP | 10.5 / 6.409 / 9.5 | 6.25 / 12.116 / 8.8 | 6 / 0.118 / 9.6 |
| Druid Balance | SP | 9.8 / 9.094 / 8.6 | 6 / 10.858 / 12.3 | 6 / 8.758 / 8.6 |
| Mage Arcane | SP | 9.8 / 9.098 / 9.7 | 6.25 / 13.731 / 15.5 | 5.5 / 22.913 / 7.3 |
| Mage Fire | SP | 11.9 / 8.768 / 14.0 | 6.25 / 13.791 / 14.9 | 5.5 / 13.576 / 8.4 |
| Mage Frost | SP | 9.1 / 7.865 / 10.2 | 6.25 / 13.563 / 16.3 | 5.5 / 5.967 / 9.7 |
| Priest Shadow | SP | 9.8 / 10.924 / 14.0 | 6.25 / 11.305 / 11.3 | 6 / 11.132 / - |
| Warlock Affliction | SP | 9.8 / 7.745 / 10.4 | 6.25 / 6.23 / 5.9 | 5 / 6.137 / 4.2 |
| Warlock Demonology | SP | 9.1 / 5.685 / 9.8 | 6.25 / 8.951 / 13.3 | 5 / 3.564 / 8.7 |
| Warlock Destruction | SP | 13.3 / 6.854 / 9.8 | 6.25 / 8.333 / 10.7 | 5 / 2.704 / 7.9 |

### Inferences
- For level-60 presets, CheapUpgrades (Current and Pure Sim) and UsefulPlatesAndTooltips are the most Forever-specific. Both are wowsims/forever outputs on Forever game builds. GearQuest's level-60 rows look sheet-made: round numbers, and a code comment that traces them to TBC stat priority.
- The sources disagree most on hit for Enhancement, Retribution and Arms (UPT* 25-37 vs CU 12-22 vs GQ 7) and on caster haste. Treat those values as low-confidence. Crit per 1% agrees within about 30% for most physical specs.
- CheapUpgrades' Current table is the only one with tested levelling rows (Int/Spi/MP5 at 20/30/40/50). Its `LevelFactor` (percent stats ×0.3 to ×1) is a model choice, not sim output.
- The project folder (`/home/p1r/kod/cheapUpgrades/...`) and the Danish user quotes in CheapUpgrades' comments ("Ja, byg det", Scoring.lua L84-86) suggest CheapUpgrades may be the user's own earlier addon. If so, it is not an independent second source.

### Gaps
- GearQuest's `weights.json` / `weights_60.json` "sheet" is not shipped. How each GearQuest number was made is unknown beyond the TBC-lineage comments.
- No healer weights in any addon come from a healing sim. All three say so (heuristic or model).
- Forever Leveling BiS (an optional weight source for CheapUpgrades) and Pawn are not installed, so their weights could not be read.

## What stat keys do they use, are percent stats weighted per 1% or per rating point, and what rating-per-percent conversions at level 60 do they contain?

### Takeaway
On Forever, item tooltips show percent lines ("Improves your chance to get a critical strike by 1.0%."). Every addon that comments on it says `GetItemStats` reports the same stat as a combat rating (14 rating = 1% crit). GearQuest and CheapUpgrades weight per 1%. UsefulPlatesAndTooltips weights per rating point and converts with the game's live `GetCombatRatingBonusForCombatRatingValue`. StatLogic/RatingBuster treat Forever ("Camelot") as rating-free (`RatingBase = {}`), so they contain no rating-per-percent table.

### Cited Findings
- GearQuest: "GetItemStats still reports the old rating (14 crit rating is 1% crit). When the tooltip states the percent, that rating is not a second bonus." Percent lines replace the matching rating keys (`RATING_REPLACED_BY_PERCENT`). — [Compare.lua L774-818, L934-936](AddOns/GearQuestForever/Compare.lua)
- GearQuest stat keys: `agi str int sta spi ap rap feralAp feralCombat heal sp sp_from_heal spHoly spFire spFrost spNature spArcane spShadow hit crit haste expertise spellPen armor health hp5 mana mp5 defense dodge parry blockRating blockValue resFire resNature resFrost resShadow resArcane` (+ `apVs`, `dpsWeight`, `dpsWeightRanged`, `speedWeight`). `armorPen` and `resilience` are "DEAD_STAT". — [ScoringWeights.generated.lua L2482-2521](AddOns/GearQuestForever/_generated/ScoringWeights.generated.lua); [CustomSpec.lua L11-62](AddOns/GearQuestForever/CustomSpec.lua)
- CheapUpgrades: "Forever's GetItemStats reports "+1% crit" as a rating of 14, not as 1%, so percent stats are read from the tooltip text instead". `RATING_PER_PCT = { CRIT = 14, SPELL_CRIT = 14, HIT = 10, SPELL_HIT = 10, HASTE = 10, SPELL_HASTE = 10, MELEE_HASTE = 10, EXPERTISE = 10, DODGE = 12, PARRY = 15, BLOCK = 5 }`, described as "WoW Forever's CombatRatings table, the same at every level". It notes an older bug: "Until 0.18.6 every stat was divided by crit's 14". — [Engine.lua L104-112](AddOns/CheapUpgrades/Engine.lua)
- CheapUpgrades keys are `ITEM_MOD_*` names with `ITEM_MOD_`, `_SHORT`, `_RATING` stripped. Aliases: CRIT_SPELL→SPELL_CRIT, HIT_SPELL→SPELL_HIT, CRIT_MELEE/CRIT_RANGED→CRIT, HIT_MELEE/HIT_RANGED→HIT, RESISTANCE0→ARMOR, SPELL_DAMAGE_DONE→SPELL_POWER, SPELL_HEALING_DONE→HEALING, MANA_REGENERATION/POWER_REGEN0→MP5, DEFENSE_SKILL→DEFENSE. `PCT_STATS` = CRIT, HIT, SPELL_CRIT, SPELL_HIT, DODGE, PARRY, BLOCK, HASTE, SPELL_HASTE, EXPERTISE, MELEE_HASTE. — [Scoring.lua L13-45, L471-473](AddOns/CheapUpgrades/Scoring.lua)
- CheapUpgrades: "In WoW Forever crit, hit and haste count for spells and attacks alike (CRIT, HIT, HASTE). Old "with spells" stats (SPELL_CRIT ...) are derived from these for casters". Also "On WoW Forever Pawn's crit, hit, dodge... values are per 1%, the same unit as ours", and Pawn on Forever "merges its spell and melee crit, hit and haste into one (the larger value, Pawn.lua's PawnCombineStats)". — [Scoring.lua L147-148, L444, L629-632](AddOns/CheapUpgrades/Scoring.lua)
- CheapUpgrades derives stats a weight table leaves out: HEALTH = STAMINA/10, MANA = INTELLECT/20, HP5 = STAMINA×0.5, HASTE ≈ 0.8×CRIT, OFFHAND_DPS = 0.3×DPS, EXPERTISE = 0.9×HIT (0 for casters and ranged specs). — [Scoring.lua L486-523](AddOns/CheapUpgrades/Scoring.lua)
- UsefulPlatesAndTooltips: "Forever's items give crit and hit as points of rating, one rating for melee, ranged and spells alike; the percentage it makes depends on the level". It converts with `GetCombatRatingBonusForCombatRatingValue(index, n)` using CR indexes CR_DEFENSE_SKILL 2, CR_DODGE 3, CR_PARRY 4, CR_BLOCK 5, CR_HIT_MELEE 6, CR_HIT_RANGED 7, CR_HIT_SPELL 8, CR_CRIT_MELEE 9, CR_CRIT_RANGED 10, CR_CRIT_SPELL 11, CR_HASTE_MELEE 18, CR_EXPERTISE 24 ("with its number on Forever as a fallback"). — [StatsInfo.lua L640-655, L767-773](AddOns/UsefulPlatesAndTooltips/Modules/StatsInfo/StatsInfo.lua); [Effects.lua L56-87](AddOns/UsefulPlatesAndTooltips/Modules/StatsInfo/Effects.lua)
- UsefulPlatesAndTooltips turns percent effects (procs, Use, sets) into "the rating the character's level needs for that percentage, which is what the weights are in". It reads current hit via `GetHitModifier` / `GetRangedHitModifier` / `GetSpellHitModifier` and `GetExpertise()` ("which Forever's own sheet names expertisePct"), citing "Blizzard_UIPanels_Game/Camelot/PaperDollFrameStats.lua". — [Effects.lua L1-14, L94-105](AddOns/UsefulPlatesAndTooltips/Modules/StatsInfo/Effects.lua)
- StatLogic: the toc loads `[Game]Logic.lua` and `locales\[TextLocale]\[Game].lua`. A `CamelotLogic.lua` and `locales/enUS/Camelot.lua` ship next to Vanilla/TBC/Wrath/Cata/Mists. In `CamelotLogic.lua`, `StatLogic.RatingBase = {}`, i.e. no combat-rating conversions. — [StatLogic.toc](AddOns/StatLogic/StatLogic.toc); [CamelotLogic.lua L5](AddOns/StatLogic/CamelotLogic.lua)
- RatingBuster has an explicit Forever branch: `if addon.tocversion >= 16000 and addon.tocversion < 20000 then -- Forever GetSpecialization = GetPrimaryTraitGroup`. It only shows rating conversions when `StatLogic.RatingBase[stat]` exists. — [RatingBuster.lua L103-108, L2670](AddOns/RatingBuster/RatingBuster.lua)
- StatLogic Camelot locale maps the unified lines to all pools: "improves your chance to hit by %s%" → MeleeHit, RangedHit, SpellHit. "improves your chance to get a critical strike by %s%" → MeleeCrit, RangedCrit, SpellCrit. The old "with spells" crit line → SpellCrit only. — [locales/enUS/Camelot.lua L416, L933, L600](AddOns/StatLogic/locales/enUS/Camelot.lua)
- Units of the weight tables: GearQuest and CheapUpgrades = per 1% (main stat = 1). UsefulPlatesAndTooltips = per rating point (reference stat = 1). Defense: GearQuest and CheapUpgrades per point of defense; UPT per point of `ITEM_MOD_DEFENSE_SKILL_RATING_SHORT`. — sources above
- Level-60 rating-per-1% values found: crit 14 (GearQuest and CheapUpgrades). Hit 10, haste 10, expertise 10, dodge 12, parry 15, block 5 (CheapUpgrades only). — [Compare.lua L803](AddOns/GearQuestForever/Compare.lua); [Engine.lua L111-112](AddOns/CheapUpgrades/Engine.lua)
- Conflict: CheapUpgrades says the rating table is "the same at every level". UsefulPlatesAndTooltips says "the percentage it makes depends on the level" and asks the client live. — [Engine.lua L109-110](AddOns/CheapUpgrades/Engine.lua); contradicted by [StatsInfo.lua L641-643](AddOns/UsefulPlatesAndTooltips/Modules/StatsInfo/StatsInfo.lua)

### Inferences
- "Camelot" appears to be the internal game-flavour name of the WoW Forever client. Three things point that way: StatLogic ships Camelot files beside the other flavours, RatingBuster special-cases interface 16000-19999 as "Forever", and UsefulPlatesAndTooltips cites `Blizzard_UIPanels_Game/Camelot/...`. No file states this outright.
- For Auction Squire: read percent lines from the tooltip (or divide `GetItemStats` ratings: crit/14, hit/10, haste/10, expertise/10, dodge/12, parry/15, block/5). Then use per-1% weights (GearQuest, CheapUpgrades), or multiply UPT weights by the rating-per-1%. Do not mix tooltip percent and `GetItemStats` rating for the same stat. GearQuest and CheapUpgrades both treat that double count as a bug they fixed.
- Melee, ranged and spell hit/crit/haste are one pool on Forever, so a preset needs only one hit, one crit and one haste weight per spec.

### Gaps
- No addon ships Forever's full CombatRatings table by level. Whether the rating-per-% is level-independent (CheapUpgrades) or level-dependent (UPT) cannot be settled without running the client.
- StatLogic for Forever has no rating base. It cannot confirm the 10/12/15/5 values for hit/dodge/parry/block.

## Do they contain Forever-specific base stat conversions (AP per Str/Agi, crit per Agi/Int, spell crit per Int) by class?

### Takeaway
Yes. StatLogic's `CamelotLogic.lua` holds per-level crit-per-Agility and spell-crit-per-Intellect tables for all 9 classes, gathered by addon comms. It also has AP-per-Str/Agi, 15 health per Stamina, 15 mana per Int, 2 armor per Agi, and 1 block value per 20 Str. CheapUpgrades' explanatory texts give the same level-60 Agility-per-1%-crit values, but say 10 health per Stamina, which contradicts StatLogic.

### Cited Findings
- Crit per Agility at level 60 (StatLogic `addon.CritPerAgi`, "collected via addon comms from users like you"). As % per point → Agility per 1%: Warrior 0.0500 → 20.0; Paladin 0.0506 → 19.8; Hunter 0.0189 → 52.9; Rogue 0.0345 → 29.0; Priest 0.0500 → 20.0; Shaman 0.0508 → 19.7; Mage 0.0514 → 19.5; Warlock 0.0500 → 20.0; Druid 0.0500 → 20.0. Level-1 values: Warrior 0.25, Paladin 0.215, Hunter 0.2174, Rogue 0.4348, Priest 0.10, Shaman 0.165, Mage 0.09, Warlock 0.15, Druid 0.205 %/Agi. — [CamelotLogic.lua L63-138](AddOns/StatLogic/CamelotLogic.lua) (Agility per 1% computed by me as 1/value)
- The same level-60 Agility-per-1%-crit numbers are hard-coded in CheapUpgrades: `{ WARRIOR = 20, PALADIN = 19.8, HUNTER = 52.9, ROGUE = 29, SHAMAN = 19.7, DRUID = 20, PRIEST = 20, MAGE = 19.5, WARLOCK = 20 }` ("the game's own table"). CheapUpgrades' `ClassData.agiCrit[class][level]` stores the per-level ratio to level 60 (e.g. Rogue level 1 = 12.603×, Warrior level 1 = 5×). — [Reasons.lua L136-144](AddOns/CheapUpgrades/Reasons.lua); [ClassData.lua L204-214](AddOns/CheapUpgrades/ClassData.lua)
- Spell crit per Intellect at level 60 (StatLogic `SpellCritPerInt`) → Int per 1%: Paladin 0.0167 → 59.9; Hunter 0.0165 → 60.6; Priest 0.0168 → 59.5; Shaman 0.0169 → 59.2; Mage 0.0168 → 59.5; Warlock 0.0165 → 60.6; Druid 0.0167 → 59.9; Warrior and Rogue zero. CheapUpgrades `intCrit60` has identical % per point (PALADIN 0.0167, HUNTER 0.0165, PRIEST 0.0168, SHAMAN 0.0169, MAGE 0.0168, WARLOCK 0.0165, DRUID 0.0167). — [CamelotLogic.lua L156-216](AddOns/StatLogic/CamelotLogic.lua); [ClassData.lua L216-226](AddOns/CheapUpgrades/ClassData.lua)
- Dodge per Agility: "these are all equal to CritPerAgi, except Hunter/Rogue which are exactly double" (code multiplies Hunter/Rogue by 2). — [CamelotLogic.lua L139-154](AddOns/StatLogic/CamelotLogic.lua)
- AP per Strength (`ADD_AP_MOD_STR`): 2 for Druid, Paladin, Shaman, Warrior; 1 for Hunter, Mage, Priest, Rogue, Warlock. AP per Agility: Hunter 1 melee AP + 2 ranged AP; Rogue 1 AP + 1 ranged AP; Warrior 1 ranged AP; Druid 1 AP in Cat Form only. Block value 0.05 per Str for Paladin, Shaman, Warrior. — [CamelotLogic.lua L218-948 (class sections at L218, 378, 470, 530, 610, 680, 720, 816, 881)](AddOns/StatLogic/CamelotLogic.lua)
- CheapUpgrades agrees on AP per Str: "WoW Forever: attack power per Strength (2 for these classes, 1 for the others)" (WARRIOR, PALADIN, SHAMAN, DRUID). Also: Rogue "Also 1 attack power", Hunter "Also 2 ranged and 1 melee attack power", Cat "Also 1 attack power in Cat Form", "And 2 armor", "With a shield also 1 block value per 20 Strength". — [Reasons.lua L27-29, L135-145](AddOns/CheapUpgrades/Reasons.lua)
- All classes in StatLogic Camelot: `ADD_HEALTH_MOD_STA` = 15, `ADD_MANA_MOD_INT` = 15, `ADD_BONUS_ARMOR_MOD_AGI` = 2. StatLogic's own Vanilla and TBC files use 10 health per Stamina. Defense gives 0.04% dodge/parry/block/miss/crit-avoidance per point. — [CamelotLogic.lua L1037-1048, L1216-1250](AddOns/StatLogic/CamelotLogic.lua); [VanillaLogic.lua](AddOns/StatLogic/VanillaLogic.lua); [StatLogic.lua L1863-1868](AddOns/StatLogic/StatLogic.lua)
- Conflict on Stamina: CheapUpgrades says "10 health per point" and derives HEALTH = STAMINA/10. StatLogic's Forever file says 15. — [Reasons.lua L146](AddOns/CheapUpgrades/Reasons.lua), [Scoring.lua L488](AddOns/CheapUpgrades/Scoring.lua); contradicted by [CamelotLogic.lua L1038-1042](AddOns/StatLogic/CamelotLogic.lua)
- Spirit: StatLogic Camelot uses 0.125 mana per second per Spirit for all mana classes (when Spirit > 50; 0.25 otherwise), plus per-class health regen per Spirit. CheapUpgrades uses wowsims' "6.25 + Spirit/8 per second; the game files don't hold this formula". — [CamelotLogic.lua L7-61](AddOns/StatLogic/CamelotLogic.lua); [Reasons.lua L152](AddOns/CheapUpgrades/Reasons.lua)
- Other conversions in CheapUpgrades: "14 attack power = 1 DPS"; hunters "also get 1 melee attack power per Agility (wowsims hunter.go)". — [Reasons.lua L177](AddOns/CheapUpgrades/Reasons.lua), [Scoring.lua L679](AddOns/CheapUpgrades/Scoring.lua); [Scoring.lua L328-330](AddOns/CheapUpgrades/Scoring.lua)
- GearQuest: "Enhancement tank: 1 agility is also 2 armor, plus 1% dodge and 1% crit per 20". "Attack power against one creature type is one third of attack power" (apVs = ap/3). — [CustomSpec.lua L260-283](AddOns/GearQuestForever/CustomSpec.lua); [Enchant.lua L363-366](AddOns/GearQuestForever/Enchant.lua)
- Hit and expertise caps used by CheapUpgrades ("as wowsims models the game"): attacks 5% + 0.1% per missing weapon-skill point (0.2% past 10) = 5% vs same level, 8% vs a boss 3 levels up, +19% for dual-wield white swings. Spells 4% + 1% per level, 17% at 3+ levels ("no 1% floor in Forever"). Expertise caps: 5% vs same-level mobs, 6.5% vs a boss from behind, 14% for tanks (parry from the front). — [Scoring.lua L527-583](AddOns/CheapUpgrades/Scoring.lua)
- UsefulPlatesAndTooltips caps (from its weights file): melee/ranged hit 8% (dual wield: steps at 8% / 20% / 27%, or 27% for rogues), spell hit 17%, expertise 6.5%. — [Weights.lua L35-640](AddOns/UsefulPlatesAndTooltips/Modules/StatsInfo/Weights.lua)
- Forever-only race in StatLogic: "Skyborne" ("Buff: Energized", +50% normal health and mana regen, aura 1270842). — [CamelotLogic.lua L1000-1018](AddOns/StatLogic/CamelotLogic.lua)

### Inferences
- Level-60 crit-per-Agility values match exactly between StatLogic (crowd-sourced) and CheapUpgrades (game table). That is strong evidence for 20 Agi/1% (most classes), 29 (Rogue) and 52.9 (Hunter), and about 60 Int per 1% spell crit.
- The 15 health per Stamina in StatLogic's Forever file is a deliberate change from its Vanilla file. It may reflect a real Forever change that CheapUpgrades missed, but nothing in either addon proves it.

### Gaps
- No addon gives Forever's base melee crit or base dodge constants per class. They are not in the files I read.
- The Stamina conflict (10 vs 15 health) cannot be settled from the files.

## How do they read item stats from tooltips, and what is Forever's real item wording?

### Takeaway
Forever items use vanilla-style percent "Equip:" lines with unified hit and crit. In 2,137 audited Forever tooltips there is not a single "with spells" hit/crit line and not a single "Rating" line. Forever adds haste ("Increases your attack speed and casting speed by N%"), expertise ("Reduces chance to be Dodged or Parried by N%") and a PvP damage reduction line.

### Cited Findings
- GearQuest ships `GQ.Data.foreverAudit`, "Wowhead Forever tooltip audit of every hunt item id (1-60, all classes)", with full tooltip text for 2,137 items. — [Data.ForeverAudit.generated.lua L1-8](AddOns/GearQuestForever/_generated/Data.ForeverAudit.generated.lua)
- Most common stat lines in that audit (my count; N = number): "+N Stamina" 1620; "+N Intellect" 1019; "Equip: Improves your chance to get a critical strike by N%." 659; "Equip: Increases damage and healing done by magical spells and effects by up to N." 572; "+N Strength" 555; "+N Agility" 480; "+N Armor" 383; "+N Spirit" 365; "Equip: Improves your chance to hit by N%." 325; "Restores +N mana per N sec." 166; "Equip: +N Attack Power." 161; "Equip: Increases healing done by magical spells and effects by up to N." 142; "Equip: Increased Defense +N." 118; "Equip: Increases healing done by up to N and damage done by up to N for all magical spells and effects." 111; "Equip: Increases your attack speed and casting speed by N%." 101; "Equip: Reduces chance to be Dodged or Parried by N%." 67; "Equip: Reduces all damage taken from players and their pets by N%. This effect cannot be combined from multiple sources." 52; "+N Block Value" 25; "+N Ranged Attack Power" 23; "Equip: Increases your chance to Dodge an attack by N%." 19; "Equip: Increases your chance to Block attacks with a shield by N%." 17; "+N Spell Penetration" 17; "Equip: +N Weapon Damage." 12; "Equip: Increases damage done by Shadow spells and effects by up to N." 9; "Equip: Increases your chance to Parry an attack by" 3. — [Data.ForeverAudit.generated.lua](AddOns/GearQuestForever/_generated/Data.ForeverAudit.generated.lua) (counts by me)
- Zero occurrences in the audit: "Improves your chance to get a critical strike with spells", "Improves your chance to hit with spells", "Improves your chance to hit with ranged", "Rating", "Increases the block value", "Increases your spell penetration". — same file (my grep)
- Example (Bloodvine Vest, 19682): "+13 Intellect ... Equip: Improves your chance to hit by 2.0%. Equip: Increases damage and healing done by magical spells and effects by up to 27. ... (3) Set : Improves your chance to get a critical strike with spells by 2.0%." The "with spells" wording survives only in set bonuses. Percents have one decimal ("1.0%"). The set prefix is "(N) Set :". — [Data.ForeverAudit.generated.lua L7003](AddOns/GearQuestForever/_generated/Data.ForeverAudit.generated.lua)
- GearQuest's tooltip patterns (lower-cased): "^equip: improves your chance to hit by ([%d%.]+)%%", "...to hit with ranged weapons...", "...critical strike with spells...", "...critical strike by...", "increases your chance to dodge an attack", "...parry an attack", "...block attacks with a shield", "increases your attack speed and casting speed by", "reduces chance to be dodged or parried by", plus "decreases ..." penalty lines. Lines with " for N sec" or "chance on hit" are skipped as procs. Flat patterns: "+N stat", "Increases attack power by N", "Increases damage done by magical spells and effects by up to N", "Increases healing done by spells and effects by up to N", "Restores N mana per 5", "Increased Defense +N", "Equip: Increases your spell penetration by N", "Your spells pierce N Magical Resistance". Party-only and zone-only ("in ... areas") sentences are ignored. — [Compare.lua L575-760](AddOns/GearQuestForever/Compare.lua)
- GearQuest maps `GetItemStats` keys, including `ITEM_MOD_HIT_RATING_SHORT`, `ITEM_MOD_CRIT_RATING_SHORT`, `ITEM_MOD_HASTE_RATING_SHORT`, `ITEM_MOD_EXPERTISE_RATING_SHORT`, `ITEM_MOD_SPELL_POWER_SHORT`, school `ITEM_MOD_*_SPELL_POWER`, `ITEM_MOD_SPELL_PENETRATION_SHORT`. It uses `GetItemStats(link, table)` or `C_Item.GetItemStats`. — [Compare.lua L436-530](AddOns/GearQuestForever/Compare.lua)
- CheapUpgrades reads `C_TooltipInfo.GetHyperlink(link).lines[].leftText`. It skips "use:", "chance on hit", "set:", "(N", "for N sec/min". It takes "by (N)%", then classifies: "dodged or parried" → EXPERTISE; "attack" + "casting speed" → HASTE; "attack speed" alone → MELEE_HASTE; "casting speed" → SPELL_HASTE; "critical strike" → CRIT (SPELL_CRIT if "spell" and not "spells and attacks"); "chance to hit" → HIT; dodge/parry/block. "decrease"/"reduce" makes the value negative. Non-English clients pair each Equip-line percent with the `GetItemStats` key of the closest rating/RATING_PER_PCT value. — [Engine.lua L211-262](AddOns/CheapUpgrades/Engine.lua)
- StatLogic's Forever locale has patterns such as "increases your chance to dodge an attack by %s%", "increases your chance to parry an attack by %s%", "increases your chance to block attacks with a shield by %s%", "reduces the chance for your attacks to be dodged or parried by %s%", "increased defense %s", "increases damage and healing done by magical spells and effects by up to %s", and "increases healing done by up to %s and damage done by up to %s for all magical spells and effects" (HealingPower + SpellDamage). — [locales/enUS/Camelot.lua L411-416, L283, L336, L857, L899](AddOns/StatLogic/locales/enUS/Camelot.lua)
- UsefulPlatesAndTooltips scores `GetItemStats` keys (the `ITEM_MOD_*_SHORT` names in its weights). Percent effects from procs, Use and sets come from its generated `EffectData.lua`. — [Effects.lua L1-14](AddOns/UsefulPlatesAndTooltips/Modules/StatsInfo/Effects.lua); [Weights.lua](AddOns/UsefulPlatesAndTooltips/Modules/StatsInfo/Weights.lua)

### Inferences
- A parser for Auction Squire should cover: unified "chance to hit by N%" and "critical strike by N%", the haste line, the "Dodged or Parried" expertise line, the three spell-power wordings (combined, healing-only "by up to N", and "healing done by up to N and damage done by up to N for all magical spells and effects"), "Increased Defense +N", "+N Block Value", "Restores +N mana per N sec.", and school damage lines. Decimal percents need `[%d%.]+`.
- I did not find the item haste line ("increases your attack speed and casting speed by %s%") or the item form of the expertise line ("reduces chance to be dodged or parried by %s%") in StatLogic's enUS Camelot locale. RatingBuster may therefore not break those down. I did not check this in game.

### Gaps
- The audit covers hunt items for levels 1-60 only, from Wowhead Forever. It may not include every new Forever raid item.
- Only enUS wording was examined.

## What is each addon's version, author and stated source for its weights?

### Takeaway
GearQuestForever 1.6.0 (Henrik8210): its own pipeline and sheet, TBC-lineage. CheapUpgrades 0.18.28 (KanIkkeKodeUI): its own wowsims/forever sims. UsefulPlatesAndTooltips 0.9.169 (Ironship): ForeverSim v1.0.61. StatLogic/RatingBuster (Whitetooth, raethkcj): stat conversions crowd-sourced through addon comms, no weights. Gearscore_Forever 1.6.4 (Daeler): item-level formula only.

### Cited Findings
- GearQuestForever: `## Version: 1.6.0`, `## Author: Henrik8210`, Interface 16001, X-Curse-Project-ID 1698950, "Leveling gear upgrades for WoW Forever". The class modules (GearQuestForever_WARRIOR … _DRUID, _ItemStats) are also 1.6.0. Hunt lists: "Ranking is pure stat weight (weights.json), plus proc value (procs.py), plus an armour-class multiplier per spec". — [GearQuestForever.toc](AddOns/GearQuestForever/GearQuestForever.toc); [GearQuestForever_WARRIOR.toc](AddOns/GearQuestForever_WARRIOR/GearQuestForever_WARRIOR.toc); [Data.Hunter.generated.lua header](AddOns/GearQuestForever_HUNTER/Data.Hunter.generated.lua)
- CheapUpgrades: `## Version: 0.18.28`, `## Author: KanIkkeKodeUI`, "All Rights Reserved". CREDITS: "The built-in stat weights are derived from our own runs of its simulator (damage specs and tanks) and, for healers, from its game data" (wowsims/forever, MIT). Optional live weights from "Forever Leveling BiS (by Thunder)" through `ForeverLevelingBiS_API`, and from the Pawn addon. — [CheapUpgrades.toc](AddOns/CheapUpgrades/CheapUpgrades.toc); [CREDITS.txt](AddOns/CheapUpgrades/CREDITS.txt)
- UsefulPlatesAndTooltips: `## Title: DoesItDiePlus`, `## Version: 0.9.169`, `## Author: Ironship`, GPL-3.0-or-later. Weights "derived from ForeverSim (https://github.com/laurencestokes/foreversim), built on the WoWSims simulators (https://github.com/wowsims/forever) and Elliot Wood's Forever sim. The healer scores are this addon's own heuristic". — [UsefulPlatesAndTooltips.toc](AddOns/UsefulPlatesAndTooltips/UsefulPlatesAndTooltips.toc); [LICENSE-ForeverSim.txt](AddOns/UsefulPlatesAndTooltips/Modules/StatsInfo/LICENSE-ForeverSim.txt)
- StatLogic: Authors Whitetooth, raethkcj, GPL v2, `MINOR_VERSION = 80000 + 713`. "CritPerAgi, SpellCritPerInt, and DodgePerAgi collected via addon comms from users like you". RatingBuster: same authors, CHANGELOG 2.12.0 (2026-12-27), Interface "11509, 16001, 20506, 30404, 40402, 50504", OptionalDeps Pawn. — [StatLogic/Init.lua](AddOns/StatLogic/Init.lua); [CamelotLogic.lua L63](AddOns/StatLogic/CamelotLogic.lua); [RatingBuster.toc](AddOns/RatingBuster/RatingBuster.toc); [CHANGELOG.md](AddOns/RatingBuster/CHANGELOG.md)
- Gearscore_Forever: `## Version: 1.6.4`, `## Author: Daeler`. "the score of an item depends ONLY on its item level, its quality and its slot" (translated from French), formula `floor((ilvl - A) / B * SlotMOD * 1.8618 * QualityScale)` from GearScoreLite. — [Gearscore_Forever.toc](AddOns/Gearscore_Forever/Gearscore_Forever.toc); [Modules/Score.lua L1-23](AddOns/Gearscore_Forever/Modules/Score.lua)
- Not weight sources: ForeverDungeonPrep ("Dungeon Quest Forever" 3.53.0, localhost1989) and ForeverDungeonJournal ("DungeonJournal" 4.0.2, Exehn). — [ForeverDungeonPrep.toc](AddOns/ForeverDungeonPrep/ForeverDungeonPrep.toc); [ForeverDungeonJournal.toc](AddOns/ForeverDungeonJournal/ForeverDungeonJournal.toc)

### Inferences
- By provenance, the order for Forever-specific level-60 presets is: CheapUpgrades Pure Sim / Current and UPT (wowsims/forever on 1.60.1 builds 70888-71427) above GearQuest (sheet, TBC lineage).

### Gaps
- GearQuest's README and pipeline are not shipped. Its sheet author and method are not documented.

## Talents: which talents do they model as stat conversions or multipliers, which game APIs do they call to read learned talents, and which events do they listen to?

### Takeaway
Two installed addons turn the player's own learned talents into stat effects. CheapUpgrades rescales its weights: it removes the sim build's talents and applies yours. StatLogic/RatingBuster modify the stat breakdown. Both read Forever's talents through the modern trait API (C_Traits plus C_SpecializationInfo / C_ClassTalents), not through `GetTalentInfo`. Hunter **Careful Aim** (Int → AP, 20/40/60/80/100%) and Shaman **Mental Dexterity** (Int → AP, 33/66/100%) are modelled by both. GearQuest, UsefulPlatesAndTooltips and Gearscore use talents only to pick the spec or to display them; their weights are fixed per spec.

### Cited Findings

#### CheapUpgrades (`Talents.lua`, `TalentData.lua`, `Scoring.TalentWeights`)
- TalentData source: "wowsims/forever ... commit 5f4c7691d250b2ad16e04bd00fa068a843f4c6da, game build 1.60.1.70938. talents: the talents that change what a stat on an item is worth (values per rank, in percent)". Keyed by trait **definition ID**. — [TalentData.lua L1-12](AddOns/CheapUpgrades/TalentData.lua)

| Class | Talent | definition ID | max rank | effect per rank (%) | line |
|---|---|---|---|---|---|
| Shaman | Tidal Focus | 134190 | 5 | +1/2/3/4/5% hit (phys); +1/2/3/4/5% hit (spell) | L13 |
| Shaman | Mental Quickness | 134205 | 2 | INTELLECT -> HEALING 15/30%; INTELLECT -> SPELL_POWER 15/30% | L14 |
| Shaman | Toughness | 134207 | 5 | STAMINA +2/4/6/8/10% | L15 |
| Shaman | Mental Dexterity | 134216 | 3 | INTELLECT -> ATTACK_POWER 33/66/100% | L16 |
| Shaman | Ancestral Knowledge | 134217 | 5 | INTELLECT +2/4/6/8/10% | L17 |
| Druid | Living Spirit | 134372 | 3 | SPIRIT +5/10/15% | L18 |
| Druid | Nature's Reach | 134390 | 2 | +2/4% hit (phys); +2/4% hit (spell) | L19 |
| Druid | Natural Instinct | 134411 | 2 | INTELLECT -> HEALING 12/25% | L20 |
| Druid | Heart of the Wild | 134419 | 5 | INTELLECT +2/4/6/8/10%; STAMINA +4/8/12/16/20% (BEAR form); STRENGTH +2/4/6/8/10% (CAT form) | L21 |
| Hunter | Surefooted | 134452 | 3 | +1/2/3% hit (phys); +1/2/3% hit (spell) | L22 |
| Hunter | Careful Aim | 134473 | 5 | INTELLECT -> ATTACK_POWER 20/40/60/80/100% | L23 |
| Paladin | Divine Intellect | 134827 | 5 | INTELLECT +2/4/6/8/10% | L24 |
| Paladin | Precision | 135163 | 3 | +1/2/3% hit (phys); +1/2/3% hit (spell) | L25 |
| Rogue | Precision | 135267 | 3 | +1/2/3% hit (phys); +1/2/3% hit (spell) | L26 |
| Mage | Precision | 135308 | 3 | +2/4/6% hit (spell) | L27 |
| Mage | Arcane Mind | 135330 | 5 | INTELLECT +2/4/6/8/10% | L28 |
| Mage | Arcane Resilience | 135332 | 3 | INTELLECT -> ARMOR 25/50/75% | L29 |
| Priest | Mental Strength | 135367 | 5 | INTELLECT +2/4/6/8/10% | L30 |
| Priest | Spiritual Guidance | 135383 | 5 | SPIRIT -> SPELL_POWER 1/3/5/6/8%; SPIRIT -> HEALING 5/10/15/20/25% | L31 |
| Warlock | Demonic Embrace | 135438 | 5 | STAMINA +3/6/9/12/15% | L32 |
| Warlock | Suppression | 135456 | 5 | +1/2/3/4/5% hit (spell); +1/2/3/4/5% hit (phys) | L33 |
| Hunter | Lightning Reflexes | 142605 | 5 | AGILITY +3/6/9/12/15% | L34 |
| Paladin | Champion of the Light | 142634 | 5 | INTELLECT -> SPELL_POWER 12/24/36/48/60% | L35 |
| Paladin | Divine Strength | 145961 | 5 | STRENGTH +2/4/6/8/10% | L36 |

- Talents each built-in table was simulated with (reference build string, main tree, ranks of the listed talents, Kings multiplier). Kings = 1.1 only for the Protection Paladin sim. Shadow also has `adds`: Spirit Tap (definition 135363) adds Spirit worth while levelling (`base = 0.8`). — [TalentData.lua L38-69](AddOns/CheapUpgrades/TalentData.lua)

| Spec | reference talent string | tree | listed talents at rank (defID=rank) | Kings | model | line |
|---|---|---|---|---|---|---|
| WARRIOR.PROT | `05-05050005-150531120300001351` | 3 | (none of the listed talents) | 1 | cheap upgrades tank sim | L39 |
| DRUID.BEAR | `050022-2322030212310212501-055` | 2 | [134390] = 2, [134411] = 2, [134419] = 5 | 1 | cheap upgrades tank sim | L40 |
| PALADIN.PROT | `050050002-05302102213301531-502` | 2 | [135163] = 3, [145961] = 5 | 1.1 | cheap upgrades tank sim | L41 |
| PALADIN.HOLY | `55320015022101251-503020005001` | 1 | [134827] = 5, [135163] = 3, [145961] = 5 | 1 | cheap upgrades healer model | L42 |
| PRIEST.HOLY | `00520101133-33505003030121531` | 2 | [135367] = 1, [135383] = 5 | 1 | cheap upgrades healer model | L43 |
| PRIEST.DISC | `005025021330011531-335001030301` | 1 | [135367] = 5 | 1 | cheap upgrades healer model | L44 |
| DRUID.RESTO | `05302001--5553005003113251` | 3 | [134372] = 3, [134419] = 5 | 1 | cheap upgrades healer model | L45 |
| SHAMAN.RESTO | `-055-5530003315513151` | 3 | [134190] = 5, [134217] = 5 | 1 | cheap upgrades healer model | L46 |
| WARRIOR.ARMS | `30303213132215201-55050000002-2` | 1 | (none of the listed talents) | 1 | cheap upgrades solo sim (b60+b30) | L47 |
| WARRIOR.FURY | `30303213002-350530005122100231-1` | 2 | (none of the listed talents) | 1 | cheap upgrades solo sim (b60+b30) | L48 |
| PALADIN.RET | `050250002-501-05233011201301351` | 3 | [134827] = 5, [135163] = 1, [142634] = 5, [145961] = 5 | 1 | cheap upgrades solo sim (b60+b30) | L49 |
| ROGUE.ASSA | `00530320251511031-30230322000103` | 1 | [135267] = 3 | 1 | cheap upgrades solo sim (b60+b30) | L50 |
| ROGUE.COMBAT | `005303202014-3203032201012321501` | 2 | [135267] = 3 | 1 | cheap upgrades solo sim (b60+b30) | L51 |
| ROGUE.SUB | `005303202-3203-0352330313210011` | 3 | (none of the listed talents) | 1 | cheap upgrades solo sim (b60+b30) | L52 |
| PRIEST.SHADOW | `00530300103-3-50042201251302051` | 3 | [135367] = 3 | 1 | cheap upgrades solo sim (b60+b30) | L53 |
| SHAMAN.ELE | `5500331023001351-05500001-053` | 1 | [134190] = 5, [134217] = 5 | 1 | cheap upgrades solo sim (b60+b30) | L54 |
| SHAMAN.ENH | `053303102-053030310051002251-03` | 2 | [134190] = 3, [134205] = 2, [134216] = 3, [134217] = 3 | 1 | cheap upgrades solo sim (b60+b30) | L55 |
| DRUID.BALANCE | `5232220115501351--5053` | 1 | [134390] = 2 | 1 | cheap upgrades solo sim (b60+b30) | L56 |
| DRUID.CAT | `050022-53200032123012124001-055` | 2 | [134390] = 2, [134411] = 2, [134419] = 5 | 1 | cheap upgrades solo sim (b60+b30) | L57 |
| HUNTER.BM | `5320001505101251-0052050301-4` | 1 | [134473] = 5 | 1 | cheap upgrades solo sim (b60+b30) | L58 |
| HUNTER.MM | `5-0053452511522051-5` | 2 | [134473] = 5 | 1 | cheap upgrades solo sim (b60+b30) | L59 |
| HUNTER.SV | `-00530501114-530200230050220151` | 3 | [134452] = 3, [134473] = 5, [142605] = 5 | 1 | cheap upgrades solo sim (b60+b30) | L60 |
| HUNTER.SVMELEE | `53200005001-005005-5302002300500221` | 3 | [134452] = 3, [134473] = 5 | 1 | cheap upgrades solo sim (b60+b30) | L61 |
| MAGE.ARCANE | `050205223101311531-5500003-003` | 1 | [135308] = 3, [135330] = 5 | 1 | cheap upgrades solo sim (b60+b30) | L62 |
| MAGE.FIRE | `0502052001001-55500001230133031-003` | 2 | [135308] = 3 | 1 | cheap upgrades solo sim (b60+b30) | L63 |
| MAGE.FROST | `203205-5-053500011121331251` | 3 | [135308] = 3, [135332] = 3 | 1 | cheap upgrades solo sim (b60+b30) | L64 |
| WARLOCK.AFFLI | `2550002013520105--0550205003` | 1 | [135456] = 5 | 1 | cheap upgrades solo sim (b60+b30) | L65 |
| WARLOCK.DEMO | `011-0305003201220301351-0050055003` | 2 | [135456] = 1 | 1 | cheap upgrades solo sim (b60+b30) | L66 |
| WARLOCK.DESTRO | `2550002013--0050355103101351` | 3 | [135456] = 5 | 1 | cheap upgrades solo sim (b60+b30) | L67 |

- How it adjusts: for each base stat, `own = w / (kings × refMult) − Σ refConv × weight(target)`, then `new = kings × yourMult × (own + Σ yourConv × weight(target))`. "pct" talents multiply the stat. "conv" talents add a share of the target stat's weight (e.g. Careful Aim adds rank × 20% × AP weight to Intellect). "hit" talents feed the hit-cap context (`Talents:Hit(kind)`). It only applies if the spec's tree is your main tree (most points): "a Shadow priest looking at Discipline ... gets Discipline's own weights". It can be turned off (`CU.db.talentWeights`). — [Scoring.lua L770-870](AddOns/CheapUpgrades/Scoring.lua); [Talents.lua L69-160](AddOns/CheapUpgrades/Talents.lua)
- APIs: `C_ClassTalents.GetActiveConfigID()`, falling back to `C_SpecializationInfo.GetActiveSpecGroup()` + `C_SpecializationInfo.GetCombatConfigIDForSpecGroup(group)`. Then `C_Traits.GetConfigInfo(configID).treeIDs` → `C_Traits.GetTreeNodes(treeID)` → `C_Traits.GetNodeInfo(configID, nodeID)` (rank = `ranksPurchased` or `activeRank` or `currentRank`; entry = `activeEntry.entryID` or `entryIDs[1]`) → `C_Traits.GetEntryInfo(configID, entryID).definitionID`. Values are filtered with `issecretvalue`. The first talent point comes at level 10. — [Talents.lua L8-66](AddOns/CheapUpgrades/Talents.lua)
- Events (re-read and recompute after a 0.5 s debounce): PLAYER_ENTERING_WORLD, TRAIT_CONFIG_UPDATED, PLAYER_TALENT_UPDATE, CHARACTER_POINTS_CHANGED, PLAYER_LEVEL_UP, ACTIVE_PLAYER_SPECIALIZATION_CHANGED, ACTIVE_TALENT_GROUP_CHANGED. — [Talents.lua L155-172](AddOns/CheapUpgrades/Talents.lua)
- Weapon-rule talents are detected by definition ID: Mutilate 135239, Shield Slam 135490, Holy Shield 135153. — [WeaponRules.lua L57](AddOns/CheapUpgrades/WeaponRules.lua)

#### StatLogic / RatingBuster (`CamelotLogic.lua` StatModTable, Forever)
- Talents are keyed by trait **node ID** (`["trait"] = …`) with per-rank values (fractions; MeleeCrit values in %). Rows below are the Talent entries only. Buffs, forms, sets and racials are also in the table:

| Class | Talent | StatLogic mod key | trait node ID | per-rank value | condition | line |
|---|---|---|---|---|---|---|
| Druid | Reflection | ADD_MANA_REGEN_MOD_NORMAL_MANA_REGEN | 104920 | 0.17 / 0.33 / 0.50 |  | L265 |
| Druid | Thick Hide (Bear Form) | ADD_ARMOR_MOD_DEFENSE | 104942 | 0.67 / 1.33 / 2.00 | aura 5487 | L280 |
| Druid | Thick Hide (Dire Bear Form) | ADD_ARMOR_MOD_DEFENSE | 104942 | 0.67 / 1.33 / 2.00 | aura 9634 | L288 |
| Druid | Thick Hide (Moonkin Form) | ADD_ARMOR_MOD_DEFENSE | 104942 | 0.67 / 1.33 / 2.00 | aura 24858 | L296 |
| Druid | Natural Instinct | ADD_HEALING_MOD_INT | 104950 | 0.12 / 0.25 |  | L306 |
| Druid | Living Spirit | MOD_SPI | 104911 | 0.05 / 0.10 / 0.15 |  | L332 |
| Druid | Heart of the Wild (Bear Form) | MOD_STA | 104958 | 0.04 / 0.08 / 0.12 / 0.16 / 0.20 | aura 5487 | L341 |
| Druid | Heart of the Wild (Dire Bear Form) | MOD_STA | 104958 | 0.04 / 0.08 / 0.12 / 0.16 / 0.20 | aura 9634 | L349 |
| Druid | Heart of the Wild (Cat Form) | MOD_STR | 104958 | 0.02 / 0.04 / 0.06 / 0.08 / 0.10 | aura 768 | L359 |
| Druid | Heart of the Wild | MOD_INT | 104958 | 0.02 / 0.04 / 0.06 / 0.08 / 0.10 |  | L369 |
| Hunter | Careful Aim | ADD_AP_MOD_INT | 105008 | 0.2 / 0.4 / 0.6 / 0.8 / 1.0 |  | L399 |
| Hunter | Careful Aim | ADD_RANGED_AP_MOD_INT | 105008 | 0.2 / 0.4 / 0.6 / 0.8 / 1.0 |  | L408 |
| Hunter | Bestial Discipline | ADD_MANA_REGEN_MOD_NORMAL_MANA_REGEN | 104963 | 0.25 / 0.50 |  | L428 |
| Hunter | Rapid Recuperation | ADD_MANA_REGEN_MOD_NORMAL_MANA_REGEN | 104999 | 0.25 / 0.50 | aura 1242512 | L435 |
| Hunter | Resourcefulness | ADD_MANA_REGEN_MOD_NORMAL_MANA_REGEN | 104983 | value 0.50 | aura 1242688 | L443 |
| Hunter | Survivalist | MOD_HEALTH | 104992 | 0.02 / 0.04 / 0.06 / 0.08 / 0.10 |  | L452 |
| Hunter | Lightning Reflexes | MOD_AGI | 110859 | 0.03 / 0.06 / 0.09 / 0.12 / 0.15 |  | L461 |
| Mage | Arcane Resilience | ADD_BONUS_ARMOR_MOD_INT | 105802 | 0.25 / 0.50 / 0.75 |  | L490 |
| Mage | Arcane Meditation | ADD_MANA_REGEN_MOD_NORMAL_MANA_REGEN | 105803 | 0.17 / 0.33 / 0.50 |  | L499 |
| Mage | Arcane Mind | MOD_INT | 105800 | 0.02 / 0.04 / 0.06 / 0.08 / 0.10 |  | L513 |
| Paladin | Reverence | ADD_MANA_REGEN_MOD_NORMAL_MANA_REGEN | 110871 | 0.10 / 0.20 / 0.30 |  | L550 |
| Paladin | Toughness | MOD_ARMOR | 105630 | 0.02 / 0.04 / 0.06 / 0.08 / 0.10 |  | L565 |
| Paladin | Divine Strength | MOD_STR | 113630 | 0.02 / 0.04 / 0.06 / 0.08 / 0.10 |  | L574 |
| Paladin | Divine Intellect | MOD_INT | 105332 | 0.02 / 0.04 / 0.06 / 0.08 / 0.10 |  | L583 |
| Paladin | Champion of the Light | ADD_SPELL_DMG_MOD_INT | 110882 | 0.12 / 0.24 / 0.36 / 0.48 / 0.60 |  | L592 |
| Paladin | Shield Specialization | MOD_BLOCK_VALUE | 110874 | 0.15 / 0.30 |  | L601 |
| Priest | Meditation | ADD_MANA_REGEN_MOD_NORMAL_MANA_REGEN | 105843 | 0.17 / 0.33 / 0.50 |  | L630 |
| Priest | Spirit Tap | ADD_MANA_REGEN_MOD_NORMAL_MANA_REGEN | 105833 | value 0.50 | aura 15271 | L637 |
| Priest | Spiritual Guidance | ADD_SPELL_DMG_MOD_SPI | 105853 | 0.01 / 0.1 / 0.15 / 0.2 / 0.25 |  | L645 |
| Priest | Spiritual Guidance | ADD_HEALING_MOD_SPI | 105853 | 0.05 / 0.10 / 0.15 / 0.20 / 0.25 |  | L654 |
| Priest | Mental Strength | MOD_INT | 105837 | 0.02 / 0.04 / 0.06 / 0.08 / 0.10 |  | L663 |
| Priest | Spirit Tap | MOD_SPI | 105833 | value 1.00 | aura 15271 | L672 |
| Rogue | Hack and Slash | MeleeCrit | 105727 | 1 / 2 / 3 / 4 / 5 |  weapon-type limited | L707 |
| Shaman | Improved Reincarnation | MOD_HEALTH | 104737 | 0.02 / 0.04 |  | L746 |
| Shaman | Toughness | MOD_STA | 104746 | 0.02 / 0.04 / 0.06 / 0.08 / 0.10 |  | L755 |
| Shaman | Ancestral Knowledge | MOD_INT | 104756 | 0.02 / 0.04 / 0.06 / 0.08 / 0.10 |  | L764 |
| Shaman | Mental Dexterity | ADD_AP_MOD_INT | 104755 | 0.33 / 0.66 / 1.00 |  | L773 |
| Shaman | Mental Quickness | ADD_SPELL_DMG_MOD_INT | 104744 | 0.15 / 0.30 |  | L782 |
| Shaman | Mental Quickness | ADD_HEALING_MOD_INT | 104744 | 0.15 / 0.30 |  | L791 |
| Shaman | Mindfulness | ADD_MANA_REGEN_MOD_NORMAL_MANA_REGEN | 104734 | 0.17 / 0.33 / 0.50 |  | L800 |
| Shaman | Improved Stormstrike | ADD_MANA_REGEN_MOD_NORMAL_MANA_REGEN | 104742 | value 0.50 | aura 1238931 | L807 |
| Warlock | Soul Harvesting | ADD_MANA_REGEN_MOD_NORMAL_MANA_REGEN | 105922 | 0.50 / 1.00 | aura 1242853 | L836 |
| Warlock | Soul Harvesting | MOD_NORMAL_MANA_REGEN | 105922 | 0.50 / 1.00 | aura 1242853 | L846 |
| Warlock | Demonic Embrace | MOD_STA | 105907 | 0.03 / 0.06 / 0.09 / 0.12 / 0.15 |  | L856 |
| Warlock | Demonic Sacrifice (Fel Energy) | ADD_GENERIC_MANA_REGEN_MOD_MANA | 105900 | value 0.02 * 5/4 | aura 18792 | L865 |
| Warlock | Demonic Sacrifice (Fel Stamina) | ADD_HEALTH_REG_MOD_HEALTH | 105900 | value 0.03 * 5/4 | aura 18790 | L873 |
| Warrior | Weaponmaster | MeleeCrit | 105944 | 1 / 2 / 3 / 4 / 5 |  weapon-type limited | L915 |
| Warrior | Blood Craze | ADD_HEALTH_REG_MOD_HEALTH | 105934 | 0.01 * 5/6 / 0.02 * 5/6 / 0.03 * 5/6 | aura 16488 | L937 |

- Rank lookup on Forever: `configID = C_SpecializationInfo.GetCombatConfigIDForSpecGroup(context.specGroup)`, `rank = C_Traits.GetNodeInfo(configID, case.trait).activeRank`, then `case.rank[rank]` (or `case.value` if rank > 0). It is invalidated on the TRAIT_NODE_CHANGED event. The older tab/num path uses `C_SpecializationInfo.GetTalentInfo({ specializationIndex = tab, talentIndex = num, groupIndex = specGroup })` → `.name, .icon, .selected, .rank`, with events CHARACTER_POINTS_CHANGED and PLAYER_TALENT_UPDATE. The tier/column re-ordering cache is used only when `tocversion < 16000` or 20000-49999, so it is off on Forever. — [StatLogic.lua L1395-1426, L1537-1560, L1660-1690](AddOns/StatLogic/StatLogic.lua)
- RatingBuster picks the Forever spec through `GetPrimaryTraitGroup`: `C_Traits.GetConfigInfo(configID).treeIDs[1]` → `C_Traits.GetGroupDisplayInfoByTreeID(treeID)` → `C_Traits.GetGroupCurrencyInfo(configID, groupIDs)` → the group with the most `currencyInfos[1].spent`. For other pre-Cata clients it uses `select(7, C_SpecializationInfo.GetSpecializationInfo(tab, …, specGroup))` (points spent). It registers ACTIVE_TALENT_GROUP_CHANGED, CHARACTER_POINTS_CHANGED, TRAIT_NODE_CHANGED, SPELLS_CHANGED, PLAYER_LEVEL_UP. — [RatingBuster.lua L60-108](AddOns/RatingBuster/RatingBuster.lua)
- The README states that RatingBuster "Supports talents, buffs and racials that modify your stats for all classes", e.g. "Heart of the Wild - Increases your Intellect by 4%/8%/12%/16%/20%". — [README.md](AddOns/RatingBuster/README.md)

#### GearQuestForever
- Talents are used only to guess the spec: "Talent tab index (1–3) -> spec id per class (TBC Classic order)". It tries `GetPrimaryTalentTree(group)`, then `GetTalentTabInfo(tab, talentGroup)` (it takes the first return value between 1 and 51 as points), then sums `GetTalentInfo(tab, index, talentGroup)` ranks (5th return value, falling back to 4th/3rd/1st), with `GetActiveTalentGroup()`. `TALENT_LEVEL = 10`. Events: PLAYER_TALENT_UPDATE, CHARACTER_POINTS_CHANGED (Spec.lua), ACTIVE_TALENT_GROUP_CHANGED (PlayerScore.lua, FilterWindow.lua). — [Spec.lua L6-19, L461-556, L593-594](AddOns/GearQuestForever/Spec.lua)
- There are no talent-driven stat conversions in GearQuest's Lua: no matches for Careful Aim, Mental Dexterity, Mental Quickness, Spiritual Guidance, Champion of the Light or Heart of the Wild. Its weights are static per spec (with custom user specs). — [GearQuestForever/*.lua](AddOns/GearQuestForever/) (my grep)

#### UsefulPlatesAndTooltips and Gearscore_Forever
- UPT StatsInfo uses talents only for "specFilter = auto (the talent tree in use)". It reads `C_SpecializationInfo.GetSpecializationInfo(i)`, whose 7th return is points spent and whose id is the Forever TalentTab row (e.g. Hunter 361 BM, 363 MM, 362 SV; Warrior 161 Arms, 164 Fury, 163 Prot; Druid 283 Balance, 281 Feral, 282 Resto). Events: PLAYER_SPECIALIZATION_CHANGED, ACTIVE_TALENT_GROUP_CHANGED, PLAYER_TALENT_UPDATE. The weights are fixed ForeverSim runs on preset builds. — [StatsInfo.lua L918-990](AddOns/UsefulPlatesAndTooltips/Modules/StatsInfo/StatsInfo.lua); [BagMarkers.lua L1626-1627](AddOns/UsefulPlatesAndTooltips/Modules/StatsInfo/BagMarkers.lua)
- UPT's spell-damage modules read ranks from "BOTH Forever's spec-group combat config (C_SpecializationInfo.GetCombatConfigIDForSpecGroup) and Retail's C_ClassTalents.GetActiveConfigID and keeps the highest rank seen ... on Forever those two configs can disagree across sessions/reloads". The legacy fallback is `GetTalentInfo(tab, idx)` → name (1st), rank (5th), maxRank (6th), or `C_SpecializationInfo.GetTalentInfo{...}.rank/.maxRank`. `IsPlayerSpell` is the last resort. — [CastPrediction/Talents.lua L126-139, L268-292, L368-401](AddOns/UsefulPlatesAndTooltips/Modules/CastPrediction/Talents.lua)
- UPT: "Forever 1.60's descriptions hold them too (measured on build 1.60.1)", i.e. spell tooltips already include talent modifiers. Talent events: PLAYER_TALENT_UPDATE, SPELLS_CHANGED, TRAIT_CONFIG_UPDATED, ACTIVE_TALENT_GROUP_CHANGED, PLAYER_SPECIALIZATION_CHANGED, PLAYER_ENTERING_WORLD, and CHARACTER_POINTS_CHANGED in SpellDamageInfo. — [Core/TalentMods.lua L1-10, L155-156](AddOns/UsefulPlatesAndTooltips/Core/TalentMods.lua); [SpellDamageInfo/Core.lua L1667-1668](AddOns/UsefulPlatesAndTooltips/Modules/SpellDamageInfo/Core.lua)
- Gearscore_Forever reads inspected players' talents with C_Traits / C_ClassTalents for display only. It listens to TRAIT_CONFIG_UPDATED, PLAYER_TALENT_UPDATE, CHARACTER_POINTS_CHANGED (EnchantCheck). — [Modules/Talents.lua](AddOns/Gearscore_Forever/Modules/Talents.lua); [Modules/EnchantCheck.lua](AddOns/Gearscore_Forever/Modules/EnchantCheck.lua)

#### Conflicts between the two talent models
- Spiritual Guidance (Priest): CheapUpgrades gives Spirit → spell power 1/3/5/6/8% and Spirit → healing 5/10/15/20/25%. StatLogic gives `ADD_SPELL_DMG_MOD_SPI` 0.01/0.10/0.15/0.20/0.25 and `ADD_HEALING_MOD_SPI` 0.05-0.25. — [TalentData.lua L31](AddOns/CheapUpgrades/TalentData.lua); contradicted by [CamelotLogic.lua L645-662](AddOns/StatLogic/CamelotLogic.lua)
- Only CheapUpgrades models hit talents for Forever: Tidal Focus 1-5% (Shaman), Nature's Reach 2/4% (Druid), Surefooted 1-3% (Hunter), Precision 1-3% (Paladin, Rogue), Mage Precision 2/4/6% spell, Suppression 1-5% (Warlock). StatLogic's Camelot table has none of these. Only StatLogic models Weaponmaster and Hack and Slash (+1-5% melee crit with certain weapons), Toughness (Paladin armor), Shield Specialization, Survivalist, Thick Hide and the mana-regen talents. — [TalentData.lua L13-36](AddOns/CheapUpgrades/TalentData.lua); [CamelotLogic.lua L218-948](AddOns/StatLogic/CamelotLogic.lua)
- The ID schemes differ: CheapUpgrades uses definition IDs (Careful Aim 134473), StatLogic uses node IDs (Careful Aim 105008). — same files

### Inferences
- For Auction Squire, the Forever-correct way to read talents is the trait API: `C_SpecializationInfo.GetActiveSpecGroup()` → `GetCombatConfigIDForSpecGroup()` (or `C_ClassTalents.GetActiveConfigID()`) → `C_Traits.GetNodeInfo(configID, nodeID).activeRank` (node IDs from StatLogic). Or walk all tree nodes and match `definitionID` (IDs from CheapUpgrades). Re-read on TRAIT_CONFIG_UPDATED / TRAIT_NODE_CHANGED / PLAYER_TALENT_UPDATE / CHARACTER_POINTS_CHANGED / PLAYER_LEVEL_UP / ACTIVE_TALENT_GROUP_CHANGED. UPT reports that the combat config and the active config can disagree on Forever, so it may be safest to read both and keep the highest rank.
- If weights come from a sim with a fixed reference build (CheapUpgrades, UPT), adjust them for talents the player lacks, as CheapUpgrades' TalentWeights does. Example: a BM hunter without Careful Aim should value Intellect at Int weight − 1.0 × AP weight (sim build had 5/5).

### Gaps
- No installed addon models talents that change percent stats on the character sheet (other than hit, and StatLogic's weapon-type crit). Talents like Ruin or Impale change stat value non-linearly; only sims capture them.
- I cannot check which of the two Spiritual Guidance tables matches the live Forever talent without the game client.
