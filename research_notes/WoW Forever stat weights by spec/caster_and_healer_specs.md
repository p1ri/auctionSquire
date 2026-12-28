# Caster and healer stat weights at level 60 (WoW Forever 1.60.1, Classic Era, vanilla 1.12, SoD flagged)

Version labels used below:
- **[Forever]**: WoW Forever, patch 1.60.1 (Blizzard's permanent level-60 client; the wiki lists 1.60.1 as the latest Forever release — [warcraft.wiki.gg Patch 1.60.1](https://warcraft.wiki.gg/wiki/Patch_1.60.1)).
- **[Era]**: Classic Era / Anniversary (1.15.x), using vanilla 1.12 talent data.
- **[SoD]**: Season of Discovery. Used only where nothing else exists, and always flagged.

Key context for the report writer: **WoW Forever is not plain vanilla.** Its talents and mechanics differ a lot from 1.12, and many changes look SoD-like or TBC-like: no 1% minimum miss, a 17% boss hit cap, a Haste stat, Spell Penetration ("Spell Pierce"), Arcane Blast, Shadow Word: Death, Holy Shock heals, Riptide, Penance, Divine Aegis, Infusion of Light, Heating Up, Bloom, +healing items that also give 1/3 as much spell damage, Meditation-type talents at 50%, and Int-multiplier talents in place of max-mana talents. Era/1.12 weights therefore transfer to Forever only partly. The only numeric Forever weights I found come from timesaver.gg (rounded "Upgrade Finder" weights dated 2026-12-01, checked against patch 1.60.1).

---

## 1. DPS caster weights per spec (spell damage, school damage, Int, Spirit, Stamina, MP5, 1% hit, 1% crit)

### Takeaway
For Forever, timesaver.gg publishes ready-made level-60 weights normalized to 1 Spell Power = 1.0. Every DPS spec values 1% hit at 12 SP up to the 17% cap. 1% crit is 7 SP (Warlocks) to 12 SP (Fire Mage). Intellect is 0.40–0.55, Spirit 0.25–0.40, Stamina 0.25–0.35 and MP5 1.0. For Era, the only numeric source is wowsims/classic's default EP weights, which give much higher hit values for Mage (18.6). Some of its caster weights are copied unchanged from the SoD sim.

### Cited Findings

**A. [Forever] timesaver.gg level-60 weights (units: per 1 point, and per 1% hit/crit; normalized SP = 1). Weights dated 2026-12-01, pages dated 2026-12-05, patch 1.60.1.**

| Spec | 1% hit (to 17% cap) | 1% crit | Spell Power | School dmg | Int | Spirit | Stam | MP5 | Wand DPS | Armor | Source |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Fire Mage | 12 | 12 | 1 | Fire 1 | 0.40 | 0.25 | 0.25 | 1 | 2 | 0.002 | [timesaver Fire](https://timesaver.gg/guides/wow-forever/mage/fire/stats) |
| Frost Mage | 12 | 10 | 1 | Frost 1, Arcane 0.30 | 0.40 | 0.25 | 0.25 | 1 | 2 | 0.002 | [timesaver Frost](https://timesaver.gg/guides/wow-forever/mage/frost/stats) |
| Arcane Mage | 12 | 10 | 1 | Arcane 1 | 0.55 | 0.25 | 0.25 | 1 | 2 | 0.002 | [timesaver Arcane](https://timesaver.gg/guides/wow-forever/mage/arcane/stats) |
| Affliction Lock | 12 | 7 | 1 | Shadow 1 | 0.40 | 0.30 | 0.30 | 1 | 2 | 0.002 | [timesaver Affliction](https://timesaver.gg/guides/wow-forever/warlock/affliction/stats) |
| Demonology Lock | 12 | 7 | 1 | Shadow 0.60, Fire 0.40 | 0.40 | 0.30 | 0.35 | 1 | 2 | n/a | [timesaver Demonology](https://timesaver.gg/guides/wow-forever/warlock/demonology/stats) |
| Destruction Lock | 12 | 7 | 1 | Fire 0.67, Shadow 0.33 | 0.40 | 0.30 | 0.25 | 1 | 2 | n/a | [timesaver Destruction](https://timesaver.gg/guides/wow-forever/warlock/destruction/stats) |
| Shadow Priest | 12 | 10 | 1 | Shadow 1 | 0.45 | 0.40 | 0.25 | 1 | 3 | 0.002 | [timesaver Shadow](https://timesaver.gg/guides/wow-forever/priest/shadow/stats) |
| Balance Druid | 12 | 8 | 1 | Arcane 0.50, Nature 0.50 | 0.40 | 0.25 | 0.25 | 1 | n/a | 0.002 | [timesaver Balance](https://timesaver.gg/guides/wow-forever/druid/balance/stats) |
| Elemental Shaman | 12 | 10 | 1 | Nature 0.70, Fire 0.30 | 0.40 | 0.25 | 0.25 | 1 | n/a | 0.002 | [timesaver Elemental](https://timesaver.gg/guides/wow-forever/shaman/elemental/stats) |

- timesaver calls these "rounded displays of our Upgrade Finder weights dated 2026-12-01; scoring uses stored precision". For Frost, "The Finder weights Frost damage in full and Arcane damage at 0.3, and leaves Haste unscored." — [timesaver Frost](https://timesaver.gg/guides/wow-forever/mage/frost/stats)
- Hit is weighted only up to the cap: "The Finder gives each percentage point of hit the same weight until its cap; only the portion above the cap loses its score." — [timesaver Arcane](https://timesaver.gg/guides/wow-forever/mage/arcane/stats)
- Level scaling: "Below 60, hit and crit weights scale by bracket level ÷ 60 before rounding. The Finder uses five-level brackets, rounding your level down, with a minimum bracket of 5." — [timesaver Shadow](https://timesaver.gg/guides/wow-forever/priest/shadow/stats)
- timesaver's per-point weights and its gearing order are different things. The Shadow Priest gearing order is "Hit 17% > Crit > Shadow Damage > Int > Spirit > Stamina", because "Shadowform raises the crit damage bonus of your Shadow spells by 100%, so a crit does double damage". — [timesaver Shadow](https://timesaver.gg/guides/wow-forever/priest/shadow/stats)
- The Elemental gearing order is "Haste > Hit 17% > Crit > Spell Piercing > Spell Damage", but the weight table does not score Haste. Spell Piercing: "Against a target with no resistance, 10 Spell Piercing adds about 1.8% damage at 60." — [timesaver Elemental](https://timesaver.gg/guides/wow-forever/shaman/elemental/stats)
- Affliction: "Spirit is not wasted on a Warlock: it adds to every Life Tap". Gearing order: "Spell Power > Hit 12% from gear > Crit > Haste > Spell Pierce > Int > Spirit". — [timesaver Affliction](https://timesaver.gg/guides/wow-forever/warlock/affliction/stats)

**B. [Forever] Icy Veins Forever stat priorities (ordering only, no numeric weights)**
- Fire Mage: "Hit Chance (to 17%) > Spell Power > Critical Strike > Intellect > Spirit > Mp5". Fire damage items should be valued "equally to Spell Damage… These items have a higher item budget, meaning the equivalent level item might be 10 Spell Damage vs 16 Fire Damage." Last updated Nov 4, 2026. — [Icy Veins Forever Fire Mage](https://www.icy-veins.com/wow-forever/fire-mage-ranged-dps-pve-stat-priority)
- Arcane Mage: same order as Fire. "For arcane, haste is valued nearly 3x more than our other most important stat: hit rating", but Haste is rare. Nov 4, 2026. — [Icy Veins Forever Arcane Mage](https://www.icy-veins.com/wow-forever/arcane-mage-ranged-dps-pve-stat-priority)
- Frost Mage: "Hit Chance (to 17%) > Spell Power > Critical Strike > Intellect > Mp5 > Spirit". Nov 4, 2026. — [Icy Veins Forever Frost Mage](https://www.icy-veins.com/wow-forever/frost-mage-ranged-dps-pve-stat-priority)
- Affliction and Demonology Warlock: "Hit Chance > Spell Power > Critical Strike > Haste > Intellect". Destruction: "Hit Chance > Spell Power > Haste > Critical Strike > Intellect". All updated Dec 17, 2026. — [Affliction](https://www.icy-veins.com/wow-forever/affliction-warlock-ranged-dps-pve-stat-priority), [Demonology](https://www.icy-veins.com/wow-forever/demonology-warlock-ranged-dps-pve-stat-priority), [Destruction](https://www.icy-veins.com/wow-forever/destruction-warlock-ranged-dps-pve-stat-priority)
- Demonology school damage: "Each point of damage limited to one school works like 1 point of Spell Power for that school, while general Spell Power improves both." — [Icy Veins Forever Demonology](https://www.icy-veins.com/wow-forever/demonology-warlock-ranged-dps-pve-stat-priority)
- Shadow Priest: "Hit Chance (to 17%) > Spell Power > Critical Strike > … Spell Pierce > Spirit". "1 spell piercing increases your damage by 0.185%" against a 0-resistance target at 60. Nov 4, 2026. — [Icy Veins Forever Shadow Priest](https://www.icy-veins.com/wow-forever/shadow-priest-ranged-dps-pve-stat-priority)
- Balance Druid: "Hit Chance (to 17%) > Critical Strike > Spell Power > Intellect", with "Do not take this stat priority too seriously until we have Level 60 data". Nov 4, 2026. — [Icy Veins Forever Balance](https://www.icy-veins.com/wow-forever/balance-druid-ranged-dps-pve-stat-priority)
- Elemental Shaman: "Spell Power > Hit Chance (to 17%) > Critical Strike > Intellect > Mp5". Nov 4, 2026. — [Icy Veins Forever Elemental](https://www.icy-veins.com/wow-forever/elemental-shaman-ranged-dps-pve-stat-priority)

**C. [Era] wowsims/classic default EP weights ("Default EP weights for sorting gear in the gear picker"). Units: per point, and per 1% hit/crit/haste, because `SPELL_HIT_RATING_PER_HIT_CHANCE = 1` and `SPELL_CRIT_RATING_PER_CRIT_CHANCE = 1` — [wowsims/classic mechanics.ts](https://github.com/wowsims/classic/blob/master/ui/core/constants/mechanics.ts).** "SpellPower" means damage+healing, "SpellDamage" means damage only.

| Spec (wowsims/classic) | SpellPower | SpellDamage | School | Int | Spirit | MP5 | 1% hit | 1% crit | 1% haste | Other | Source |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Mage | 1 | 1 | Arcane 1, Fire 1, Frost 1 | 0.49 | n/a | 0.11 | 18.59 | 13.91 | 6.85 | FireRes 0.5 | [ui/mage/sim.ts](https://github.com/wowsims/classic/blob/master/ui/mage/sim.ts) |
| Warlock | 1 | 1 | Fire 0.1, Shadow 0.9 | 0.23 | 0.0 | 0.14 | 12.79 | 7.92 | 7.83 | Mana 0.01, Stam 0.01 | [ui/warlock/sim.ts](https://github.com/wowsims/classic/blob/master/ui/warlock/sim.ts) |
| Shadow Priest | 1 | 1 | Shadow 1 | 0.16 | 0.01 | 0.0 | 5.51 | 5.99 | 1.65 | FireRes 0.5 | [ui/shadow_priest/sim.ts](https://github.com/wowsims/classic/blob/master/ui/shadow_priest/sim.ts) |
| Balance Druid | 1 | 1 | Arcane 0.62, Nature 0.38 | 0.16 | 0.0 | 0.0 | 11.75 | 7.5 | 0.8 | FireRes 0.5 | [ui/balance_druid/sim.ts](https://github.com/wowsims/classic/blob/master/ui/balance_druid/sim.ts) |
| Elemental Shaman | 1 | 1 | Fire 0.1, Nature 1.0 | 0.14 | n/a | 0.02 | 12.37 | 7.57 | 1.49 | Str/AP 0.01 | [ui/elemental_shaman/sim.ts](https://github.com/wowsims/classic/blob/master/ui/elemental_shaman/sim.ts) |

- Data quality: the Shadow Priest crit weight carries the code comment "Averaged between using and not using Despair for dot crits". Despair is an SoD rune, so these values come from SoD. The Mage, Shadow Priest and Balance weights match the SoD repo exactly (table D). The Mage sim.ts was last changed 2024-11-29 ("Initial cleanup") and 2025-03-11. The Warlock EP was updated 2025-04-06 ("Update Warlock EP/Display stats"). — [wowsims/classic commit history for ui/mage/sim.ts](https://github.com/wowsims/classic/commits/master/ui/mage/sim.ts), [ui/warlock/sim.ts](https://github.com/wowsims/classic/commits/master/ui/warlock/sim.ts)
- The repo calls itself the "WoW Classic simulator", though its GitHub description still says "Season of Discovery". — [wowsims/classic](https://github.com/wowsims/classic)

**D. [SoD, flagged] wowsims/sod default EP weights (per point / per 1%)**
- Mage: Int 0.49, SP 1, Arcane/Fire/Frost 1, hit 18.59, crit 13.91, MP5 0.11, CastSpeedMultiplier 10.3, TimewornBonus 20.27. — [wowsims/sod ui/mage/sim.ts](https://github.com/wowsims/sod/blob/master/ui/mage/sim.ts)
- Warlock: Int 0.32, Spirit 0.63, SP 1, Fire 1, Shadow 1, hit 10.69, crit 16.93, Stam 0.01. — [wowsims/sod ui/warlock/sim.ts](https://github.com/wowsims/sod/blob/master/ui/warlock/sim.ts)
- Shadow Priest: Int 0.16, Spirit 0.01, Shadow 1, hit 5.51, crit 5.99, MP5 0. — [wowsims/sod ui/shadow_priest/sim.ts](https://github.com/wowsims/sod/blob/master/ui/shadow_priest/sim.ts)
- Balance: Int 0.16, Arcane 0.62, Nature 0.38, hit 11.75, crit 7.5. — [wowsims/sod ui/balance_druid/sim.ts](https://github.com/wowsims/sod/blob/master/ui/balance_druid/sim.ts)
- Elemental: Int 2.3, Fire 0.3, Nature 0.7, hit 20.08, crit 17.91, MP5 0.02. — [wowsims/sod ui/elemental_shaman/sim.ts](https://github.com/wowsims/sod/blob/master/ui/elemental_shaman/sim.ts)

**E. Other numbers (low reliability)**
- A Blizzard forum poster gave "SP: 0.53, Int: 0.1, Crit: 6.53" for an Affliction SM/Ruin warlock. The units are not explained, so do not use these. — [Blizzard forums "Spell hit worth currently"](https://us.forums.blizzard.com/en/wow/t/spell-hit-worth-currently/421316?page=2) (seen only as a search-result summary)

### Inferences
- Already normalized: both timesaver and wowsims set Spell Power = 1.0, so their "raw" and normalized values are the same.
- Era and Forever disagree. wowsims/classic puts Mage hit at 18.6 and crit at 13.9, while timesaver Forever puts them at 12 and 10–12. A Shadow Priest's 1% hit is 5.5 in wowsims but 12 in timesaver. Forever has a higher cap (17%), no 1% floor, and Shadowform crits for 200%, so Era weights should not be reused for Forever presets.
- Suggested Forever preset for the addon: use the timesaver table as-is. Treat school damage as SP × the school share timesaver gives (e.g. Destruction Fire 0.67, Shadow 0.33). Score hit only up to 17% total, minus talent hit.
- Derived Int crit share (inference): with wowsims Mage crit at 13.91 and 59.5 Int per 1%, Int is worth about 0.23 SP from crit alone. wowsims' 0.49 therefore assigns about half of Int's value to mana.

### Gaps
- No **Forever-specific** numeric weights from a second source (Icy Veins gives priorities only), so the timesaver numbers could not be cross-checked.
- sixtyupgrades.com default weights, Classic Pawn scale strings, Magey/Zephan mage and warlock spreadsheets, and Shadow Priest Discord docs were **not retrieved**. Pawn strings did not show up in searches, and sixtyupgrades is a JS app I did not query.
- No Era source gives numeric weights for Spirit or Stamina, beyond wowsims' near-zero values.
- No numeric Haste weights for Forever. timesaver leaves Haste unscored, and Icy Veins only ranks it.

---

## 2. Healer weights (+healing, Int, Spirit, MP5, Stamina, 1% crit) and throughput vs longevity

### Takeaway
For Forever, timesaver's healer weights (Healing = 1.0) put MP5 at 0.8–1.2, Int at 0.40–0.60 and Spirit at 0.30–0.50. The exception is Resto Druid, where Spirit is worth 1.0 because Bloom turns Spirit into healing. 1% crit is worth 6 (Holy Priest) to 10 (Resto Shaman/Druid). For Era, I found no credible numeric healer weights. wowsims/classic healer EPs look like placeholders, since healers are not simulated. Guides agree that Int/MP5/Spirit move up as fights get longer, and Healing/crit move up when fights are short.

### Cited Findings

**A. [Forever] timesaver.gg healer weights (normalized Healing = 1; per 1% crit; dated 2026-12-01, patch 1.60.1)**

| Spec | 1% crit | Healing | Spell Power (dmg+heal) | MP5 | Int | Spirit | Stam | Wand DPS | Source |
|---|---|---|---|---|---|---|---|---|---|
| Holy Priest | 6 | 1 | 1 | 1.2 | 0.60 | 0.40 | 0.25 | 1 | [timesaver Holy Priest](https://timesaver.gg/guides/wow-forever/priest/holy/stats) |
| Discipline Priest | 7 | 1 | 1 | 1 | 0.60 | 0.50 | 0.25 | 2 | [timesaver Disc](https://timesaver.gg/guides/wow-forever/priest/discipline/stats) |
| Resto Druid | 10 | 1 | 1 | 0.80 | 0.40 | **1.00** | 0.25 | n/a | [timesaver Resto Druid](https://timesaver.gg/guides/wow-forever/druid/restoration/stats) |
| Resto Shaman | 10 | 1 | 1 | 0.80 | 0.50 | 0.30 | 0.25 | n/a | [timesaver Resto Shaman](https://timesaver.gg/guides/wow-forever/shaman/restoration/stats) |
| Holy Paladin | 8 | 1 | 1 | 1 | 0.60 | 0.30 | 0.25 | 1 | [timesaver Holy Paladin](https://timesaver.gg/guides/wow-forever/paladin/holy/stats) |

- Resto Druid: "The Finder gives Healing, Spell Power and Spirit equal weight per point. It values Mana per 5 sec above Intellect per point and leaves Haste unscored." "Spirit's stored weight rises from 0.40 to 1.00 at bracket 20." Spirit gives "Mana after 5 seconds without casting, half of it while casting with Reflection. Bloom turns it into healing and Living Spirit adds 15%." — [timesaver Resto Druid](https://timesaver.gg/guides/wow-forever/druid/restoration/stats)
- Healers are not simulated: "Healers and tanks are not simulated, but Top Gear in the WoW Forever sim for your character ranks full sets with per-spec stat weights." — [timesaver Holy Priest](https://timesaver.gg/guides/wow-forever/priest/holy/stats)
- Throughput vs mana, as timesaver puts it for Holy Priest: "Throughput — Healing power, spell crit — Fights are short and you finish with mana left" and "Mana — Intellect, mp5, Spirit — Fights are long and you run dry before the boss dies." Spirit gives "Full regeneration once you have not spent mana for 5 seconds; Meditation keeps 50% of it going while you cast". MP5 works "All the time, casting or not — Chain pulls and long raid fights". The same section appears on Disc ("Throughput Healing power, critical strike…"). — [timesaver Holy Priest](https://timesaver.gg/guides/wow-forever/priest/holy/stats), [timesaver Disc](https://timesaver.gg/guides/wow-forever/priest/discipline/stats)
- Resto Shaman per-stat mana: "Intellect 15 mana per point to your pool, plus about 1% spell crit per 59 points — Pool only, no regeneration"; "Spirit About 0.125 mana per second per point — 50% with Mindfulness, 100% after 5 seconds without spending mana"; "Mp5 A fixed amount every 5 seconds — Yes, always". Haste warning: "More heals per minute means more mana per minute." — [timesaver Resto Shaman](https://timesaver.gg/guides/wow-forever/shaman/restoration/stats)
- Resto Shaman crit: "A crit heals for 150%, and Water Shield returns 2% of your maximum mana when a spell crits, at most one globe every few seconds… That is why crit sits right after healing power." — [timesaver Resto Shaman](https://timesaver.gg/guides/wow-forever/shaman/restoration/stats)
- Holy Paladin crit payoffs [Forever]: "Illumination 5/5 — 70% of the spell's base mana cost back on a Flash of Light, Holy Light, Light's Vigil or Holy Shock heal crit"; "Holy Power 5/5 +50% critical strike healing bonus on your Holy spells"; "Conviction 3/3 +6% crit chance"; "Infusion of Light 2/2". Spirit: "Reverence keeps 30% of it going while you cast." — [timesaver Holy Paladin](https://timesaver.gg/guides/wow-forever/paladin/holy/stats)
- Disc crit: "Every non-periodic critical heal adds a Divine Aegis absorb worth 15% of the healing, capped at 1,200 damage at level 60, and Renewed Hope adds 10% crit chance on targets with Weakened Soul." — [timesaver Disc](https://timesaver.gg/guides/wow-forever/priest/discipline/stats)

**B. [Forever] Icy Veins Forever healer priorities (no numbers)**
- Holy Priest: "Healing Power > Mp5 > Spirit > Intellect > Critical Strike". Spirit "is only weighted higher than Intellect when you are in a longer encounter". Crit is "not too important for Holy Priests since any healing that critically strikes, it will likely cause overhealing", though it procs Inspiration. Nov 4, 2026. — [Icy Veins Forever Holy Priest](https://www.icy-veins.com/wow-forever/holy-priest-healer-pve-stat-priority)
- Discipline Priest: "Healing Power > Mp5 > Intellect > Spirit > Critical Strike". Nov 22, 2026. — [Icy Veins Forever Disc](https://www.icy-veins.com/wow-forever/discipline-priest-healer-pve-stat-priority)
- Holy Paladin: "Intellect > Critical Strike > Healing Power > Spirit > Mp5". Updated Dec 12, 2026 ("Stat prio updated" on Nov 27 and Dec 12). Most of Intellect's value is that "it gives you a larger Mana pool". — [Icy Veins Forever Holy Paladin](https://www.icy-veins.com/wow-forever/holy-paladin-healer-pve-stat-priority)
- Resto Druid: "Healing Power > Intellect > Spirit > Mp5 > Critical Strike". "Spirit really shines the longer a fight goes on". Nov 4, 2026. — [Icy Veins Forever Resto Druid](https://www.icy-veins.com/wow-forever/restoration-druid-healer-pve-stat-priority)
- Resto Shaman: "Healing Power > Critical Strike > Intellect > Spirit > Mp5". Crit "has strong synergy with Restoration talents Water Shield and Ancestral Healing". Nov 4, 2026. — [Icy Veins Forever Resto Shaman](https://www.icy-veins.com/wow-forever/restoration-shaman-healer-pve-stat-priority)
- **Icy Veins and timesaver disagree on Holy Paladin.** Icy Veins puts Int and Crit above Healing Power. timesaver says "Healing power > Intellect > Crit > Spirit". — [Icy Veins](https://www.icy-veins.com/wow-forever/holy-paladin-healer-pve-stat-priority) vs [timesaver](https://timesaver.gg/guides/wow-forever/paladin/holy/stats)

**C. [Era] wowsims/classic healer EP weights (per point / per 1%). These look like placeholders.**
- Healing Priest: Int 2.73, Spirit 1.63, SpellPower 1, crit 0.75, haste 0.28, MP5 2.05. — [wowsims/classic ui/healing_priest/sim.ts](https://github.com/wowsims/classic/blob/master/ui/healing_priest/sim.ts)
- Holy Paladin: Int 0.38, Spirit 0.34, SpellPower 1, crit 0.69, haste 0.77, MP5 0.0. — [ui/holy_paladin/sim.ts](https://github.com/wowsims/classic/blob/master/ui/holy_paladin/sim.ts)
- Resto Druid: Int 0.38, Spirit 0.34, SpellPower 1, crit 0.69, haste 0.77, MP5 0.0 — **identical to Holy Paladin.** — [ui/restoration_druid/sim.ts](https://github.com/wowsims/classic/blob/master/ui/restoration_druid/sim.ts)
- Resto Shaman: Int 0.22, Spirit 0.05, SpellPower 1, crit 0.67, haste 1.29, MP5 0.08. — [ui/restoration_shaman/sim.ts](https://github.com/wowsims/classic/blob/master/ui/restoration_shaman/sim.ts)
- The SoD repo has the same healer numbers, apart from haste entries. — [wowsims/sod ui/healing_priest/sim.ts](https://github.com/wowsims/sod/blob/master/ui/healing_priest/sim.ts)

**D. [Era] Classic guides (priorities only; seen as search-result summaries)**
- Icy Veins Classic Resto Druid: "Healing Power > Mp5 > Intellect > Spirit > Spell Crit". It calls Mp5 "the best and most efficient stat for getting more Mana during a fight". — [Icy Veins Classic Resto Druid](https://icy-veins.com/wow-classic/restoration-druid-healer-pve-stat-priority)
- Wowhead Classic Holy Paladin: Healing Power, then Intellect, then Crit, Mp5, Stamina, Spirit. — [Wowhead Classic paladin healing stat priority](https://cn.classic.wowhead.com/guides/paladin-healing-stat-priority-classic-wow)
- Warcraft Tavern argues Mp5 matters less for paladins, which lack an in-combat regen talent, and so prefers Crit over Mp5. — [Warcraft Tavern Holy Paladin stat priority](https://warcrafttavern.com/wow-classic/guides/pve-holy-paladin-healer-stat-priority)
- Wowhead Classic Shaman: the longer a fight goes, the more valuable Mp5 becomes, and spell healing is best for short fights. — [Wowhead Classic shaman healing stat priority](https://cn.classic.wowhead.com/guides/shaman-healing-stat-priority-classic-wow)
- Wowhead Classic priest: dividing MP5 by 2.5 gives the actual regen per tick, because mana ticks every 2 seconds. — [Wowhead Classic priest healer stat priority](https://cn.classic.wowhead.com/classic/cn/guide/classes/priest/healer-stat-priority-attributes-pve)

### Inferences
- wowsims/classic healer EPs should **not** be used as presets. Holy Paladin and Resto Druid share identical numbers, MP5 is 0 for both, and 1% crit at 0.69 Healing is implausibly low next to timesaver's 6–10.
- For an addon, two healer presets per spec fit the sources: "Throughput" (timesaver weights as-is) and "Longevity/mana-limited". timesaver and Icy Veins agree on the direction of the second (raise MP5/Int/Spirit, lower crit), but I found **no numeric longevity weights**. Any multiplier the addon uses would be a design choice, not a sourced number.
- Paladin/Shaman vs Priest/Druid differ in Forever too. Priests and Druids keep 50% Spirit regen while casting (Meditation/Reflection). Paladins keep only 30% (Reverence), and their mana return comes from crits (Illumination 70%). Shamans keep 50% (Mindfulness) and get mana from crits through Water Shield. These differences explain why crit weights are higher for Shaman and Paladin.

### Gaps
- No credible numeric **Era** healer weights were found from a calculator, spreadsheet or class Discord. The "healing value" guides the brief mentions were not located.
- No numeric "longevity" weight sets exist in any source I found.

---

## 3. Items with both "+damage and healing" and "+healing"

### Takeaway
In Era, "+damage and healing" (wowsims `SpellPower`) counts for both DPS and healers, "+damage only" (`SpellDamage`) counts only for DPS, and "+healing" counts only for healers. In Forever, sources say +healing items *also* carry spell damage at about 1/3 the rate. The Forever healer weights score Healing and Spell Power equally, and do not count damage-only stats for heals.

### Cited Findings
- wowsims/classic DPS presets weight `StatSpellPower` (damage+healing) at 1 and `StatSpellDamage` at 1, with school-specific power listed separately (e.g. Mage Arcane/Fire/Frost 1). Healer presets list only `StatSpellPower: 1`. — [wowsims/classic ui/mage/sim.ts](https://github.com/wowsims/classic/blob/master/ui/mage/sim.ts), [ui/healing_priest/sim.ts](https://github.com/wowsims/classic/blob/master/ui/healing_priest/sim.ts)
- [Forever] Resto Druid: "Items with healing power will also give you spell power at 1/3rd the rate." — [Icy Veins Forever Resto Druid](https://www.icy-veins.com/wow-forever/restoration-druid-healer-pve-stat-priority)
- [Forever] Disc Priest: "Healing power — Makes every heal bigger, and usually adds about a third as much spell damage." — [timesaver Disc](https://timesaver.gg/guides/wow-forever/priest/discipline/stats)
- [Forever] Holy Paladin: "Gear that adds both damage and healing counts as healing power; damage-only stats add nothing to your heals." Healing power "always comes with some spell damage; pick the items with the most healing." The Finder "scores Healing and Spell Power the same". — [timesaver Holy Paladin](https://timesaver.gg/guides/wow-forever/paladin/holy/stats)
- [Forever] Resto Shaman: "Gear that adds damage and healing counts the same." — [timesaver Resto Shaman](https://timesaver.gg/guides/wow-forever/shaman/restoration/stats)
- [Forever] Holy Priest: "Spell Power increases both the damage of your spells and the healing of your spells, Healing Power only affects your healing spells. Items tend to have higher Healing Power than equivalent items with Spell Power instead." — [Icy Veins Forever Holy Priest](https://www.icy-veins.com/wow-forever/holy-priest-healer-pve-stat-priority)
- [Forever] School-damage items are budgeted higher than generic spell damage ("10 Spell Damage vs 16 Fire Damage"). — [Icy Veins Forever Fire Mage](https://www.icy-veins.com/wow-forever/fire-mage-ranged-dps-pve-stat-priority)

### Inferences
- A weight table should keep four separate stat keys: `SP_BOTH` (+damage and healing), `DMG_ONLY` (+spell damage, and each school), `HEAL_ONLY` (+healing) and `SCHOOL_x`.
  - DPS: SP_BOTH = 1, DMG_ONLY = 1, school = spec share, HEAL_ONLY = 0.
  - Healers: HEAL_ONLY = 1, SP_BOTH = 1, DMG_ONLY = 0.
- In Forever, if a +healing tooltip also prints its 1/3 spell damage as a separate line, parse both and apply each weight to its own value. If the damage part is implicit, a DPS preset could credit about HEAL × 1/3. This is an inference; the exact tooltip format was not verified.

### Gaps
- I did not confirm how Forever tooltips display the bundled 1/3 damage (one line or two), or whether it applies to every +healing item.
- I did not confirm whether wowsims/classic has a separate healing-only stat key.

---

## 4. Spell hit cap and how hit weight changes near the cap

### Takeaway
Era/1.12 bosses (+3 levels) need 16% hit, because of the 1% minimum miss; Mages with Elemental Precision usually need 10% from gear. **Forever removed the 1% floor, so the boss cap is 17%,** and same-level targets need 4%. Forever talents give 4–6% hit, so from gear you typically need 11–13%. Both sources treat hit as linear up to the cap and worthless beyond it. Recommended single value for Forever presets: **12 SP per 1% hit, scored only up to 17% total**, scaled down while leveling (timesaver uses level/60).

### Cited Findings
- [Era] "you will always have at least a 1% chance to miss with spells." Caps: same level 3%, +1 level 4%, +2 levels 5%, "3 levels higher than you, which is the case of raid bosses, 16% Spell Hit is needed to cap". "Due to Elemental Precision being prevalent in Mage PvE builds, you will usually only need 10% Spell Hit to cap against bosses." Last updated Nov 17, 2024. — [Icy Veins Classic Mage stat priority](https://www.icy-veins.com/wow-classic/mage-dps-pve-stat-priority)
- [SoD, flagged] Icy Veins SoD Fire Mage: "16% is needed to cap hit against raid bosses". — [Icy Veins SoD Fire Mage](https://www.icy-veins.com/wow-classic/fire-mage-dps-season-of-discovery-pve-stat-priority) (seen as a search summary)
- [Era] Icy Veins Classic Shadow Priest: the 16% boss cap drops to about 10% with Shadow Focus, so only 6% is needed from gear. — [Icy Veins Classic Shadow Priest](https://www.icy-veins.com/wow-classic/shadow-priest-dps-pve-stat-priority) (seen as a search summary)
- [Forever] "One of the best changes in all of WoW Forever is that the guaranteed 1% chance to miss is removed from the game!" Caps: same level 4%, +1 5%, +2 6%, "+3 levels / Raid Boss (Level 60 vs 63) 17%". — [Icy Veins Forever Fire Mage](https://www.icy-veins.com/wow-forever/fire-mage-ranged-dps-pve-stat-priority)
- [Forever] Shadow Priest miss table: −3 or lower 1% (floor), −2 2%, −1 3%, 0 4%, +1 5%, +2 6%, +3 (Bosses) 17%, +4 28%. — [Icy Veins Forever Shadow Priest](https://www.icy-veins.com/wow-forever/shadow-priest-ranged-dps-pve-stat-priority)
- [Forever] timesaver lists the 17% boss cap as "the usual figure, not yet confirmed for WoW Forever" on its Arcane and Frost pages. On the Fire page it says "matching our Upgrade Finder cap". — [timesaver Arcane](https://timesaver.gg/guides/wow-forever/mage/arcane/stats), [timesaver Fire](https://timesaver.gg/guides/wow-forever/mage/fire/stats)
- [Forever] Hit needed from gear:

| Spec | Talent hit | Hit needed from gear | Source |
|---|---|---|---|
| Fire Mage | Precision 2/3 = 4% | 13% (11% with Precision 3/3) | [timesaver Fire](https://timesaver.gg/guides/wow-forever/mage/fire/stats) |
| Frost Mage | Precision 3/3 = 6% | 11% | [timesaver Frost](https://timesaver.gg/guides/wow-forever/mage/frost/stats) |
| Arcane Mage | Precision 3/3 = 6% | 11% | [timesaver Arcane](https://timesaver.gg/guides/wow-forever/mage/arcane/stats) |
| Shadow Priest | Shadow Focus 5/5 = 5% | 12% | [timesaver Shadow](https://timesaver.gg/guides/wow-forever/priest/shadow/stats), [Icy Veins](https://www.icy-veins.com/wow-forever/shadow-priest-ranged-dps-pve-stat-priority) |
| Affliction Warlock | Suppression 5/5 = 5% | 12% | [timesaver](https://timesaver.gg/guides/wow-forever/warlock/affliction/stats), [Icy Veins](https://www.icy-veins.com/wow-forever/affliction-warlock-ranged-dps-pve-stat-priority) |
| Destruction Warlock | Suppression 5/5 = 5% (if taken) | 12% | [Icy Veins](https://www.icy-veins.com/wow-forever/destruction-warlock-ranged-dps-pve-stat-priority) |
| Demonology Warlock (Icy Veins build) | Suppression 1 point = 1%, plus 2-piece Demonheart = 1% | 16%, or 15% with the set | [Icy Veins](https://www.icy-veins.com/wow-forever/demonology-warlock-ranged-dps-pve-stat-priority) |
| Demonology Warlock (timesaver build) | Suppression 5/5 = 5% | 12% | [timesaver](https://timesaver.gg/guides/wow-forever/warlock/demonology/stats) |
| Balance Druid | Nature's Reach 2/2 = 4% | 13% | [Icy Veins](https://www.icy-veins.com/wow-forever/balance-druid-ranged-dps-pve-stat-priority), [timesaver](https://timesaver.gg/guides/wow-forever/druid/balance/stats) |
| Elemental Shaman | Tidal Focus 5/5 = 5% | 12% | [Icy Veins](https://www.icy-veins.com/wow-forever/elemental-shaman-ranged-dps-pve-stat-priority), [timesaver](https://timesaver.gg/guides/wow-forever/shaman/elemental/stats) |

- [Forever] Warlock pets: "Your demon inherits your spell Hit Chance and 8/17 of that value as melee Hit Chance." — [Icy Veins Forever Demonology](https://www.icy-veins.com/wow-forever/demonology-warlock-ranged-dps-pve-stat-priority)
- [Forever] Content below raid level: "In dungeons and battlegrounds you face targets at or near your level, so 5/5 Suppression already caps you. Hit on gear matters mostly for raid bosses." — [timesaver Affliction](https://timesaver.gg/guides/wow-forever/warlock/affliction/stats). "Against mobs of your own level, Precision alone is enough." — [timesaver Arcane](https://timesaver.gg/guides/wow-forever/mage/arcane/stats)
- Weight below and above the cap: timesaver's hit weight is flat (12) up to the cap, and "only the portion above the cap loses its score". — [timesaver Arcane](https://timesaver.gg/guides/wow-forever/mage/arcane/stats). wowsims gives flat per-1% EPs: Mage 18.59, Warlock 12.79, Elemental 12.37, Balance 11.75, Shadow Priest 5.51. — [wowsims/classic](https://github.com/wowsims/classic/blob/master/ui/mage/sim.ts)

### Inferences
- **Recommendation for a fresh-60 [Forever] character:** hit = 12 per 1% until total hit (gear + talents) reaches 17%, then 0. For leveling or same-level content (4% cap, already covered by talents), use timesaver's level/60 scaling, or close to 0. For an **Era** preset, about 12–13 per 1% for Warlock/Elemental/Balance and about 18.6 for Mage (wowsims), up to the 16% cap minus talent hit.
- If the addon cannot read the player's current hit, a single compromise for a fresh 60 who is far below cap is the uncapped value (12). Most fresh-60 casters have well under 11–13% hit from gear.

### Gaps
- timesaver says the 17% Forever boss cap is "not yet confirmed" on some pages; Icy Veins states it as fact. No Blizzard source for Forever hit tables was found.
- No source models gradual diminishing value as you approach the cap; both assume a linear value with a hard cap.

---

## 5. Base conversions at 60 (crit per Int, mana per Int, Spirit regen per class)

### Takeaway
Era (wowsims/classic code) needs about 59.2–60.6 Int per 1% spell crit, depending on class. Mage/Priest regenerate 12.5 + Spirit/4 per 2-second tick; everyone else 15 + Spirit/5. Forever sources say 15 mana per Int and 54 Int per 1% crit for Mage and Paladin (Icy Veins), about 59–59.2 for Priest, 60 for Druid and about 60 for Warlock. Shaman is disputed (54 vs about 59). Forever Priest regen is 12.5 + Spirit/4 per 2 s, with MP5/2.5 per tick.

### Cited Findings
- [Era] wowsims/classic `CritPerIntAtLevel` (spell crit % per Int at 60): Paladin 0.0167 (about 59.9 Int/1%), Priest 0.0168 (about 59.5), Shaman 0.0169 (about 59.2), Mage 0.0168 (about 59.5), Warlock 0.0165 (about 60.6), Druid 0.0167 (about 59.9). — [wowsims/classic sim/core/base_stats.go](https://github.com/wowsims/classic/blob/master/sim/core/base_stats.go)
- [Era/vanilla] "For a mage at level 60, the rate is 1% per 59.5 points of intellect." — [warcraft.wiki.gg Attributes (pre-6.0)](https://warcraft.wiki.gg/wiki/Attributes_(pre-6.0))
- [Era] Warlock: 60.6 Int = 1% spell crit at 60. — [Wowhead Classic warlock stat priority](https://cn.classic.wowhead.com/guides/warlock-dps-stat-priority-classic-wow) (seen as a search summary)
- **Conflicting table:** the warcraft.wiki.gg "Spell critical strike" page has a "Level 60" Int-per-crit column of Druid 60.98, Mage 69.88, Paladin 54.07, Priest 66.45, Shaman 57.16, Warlock 60.61. Its class constants come from later expansions, so its patch version is unclear and Mage 69.88 contradicts the 59.5 above. — [warcraft.wiki.gg Spell critical strike](https://warcraft.wiki.gg/wiki/Spell_critical_strike)
- [Forever] Int to crit and mana:

| Class/spec | Mana per Int | Int per 1% crit | Source |
|---|---|---|---|
| Mage (Fire/Arcane/Frost) | 15 | 54 | [Icy Veins Forever Fire](https://www.icy-veins.com/wow-forever/fire-mage-ranged-dps-pve-stat-priority), [Arcane](https://www.icy-veins.com/wow-forever/arcane-mage-ranged-dps-pve-stat-priority), [Frost](https://www.icy-veins.com/wow-forever/frost-mage-ranged-dps-pve-stat-priority) |
| Holy Paladin | 15 | 54 | [Icy Veins Forever Holy Paladin](https://www.icy-veins.com/wow-forever/holy-paladin-healer-pve-stat-priority) |
| Priest | 15 | 59.2 (Icy Veins, timesaver Shadow); "about 59" (timesaver Holy/Disc) | [Icy Veins Forever Holy Priest](https://www.icy-veins.com/wow-forever/holy-priest-healer-pve-stat-priority), [timesaver Shadow](https://timesaver.gg/guides/wow-forever/priest/shadow/stats) |
| Druid | 15 | 60 ("0.017%" per Int) | [Icy Veins Forever Balance](https://www.icy-veins.com/wow-forever/balance-druid-ranged-dps-pve-stat-priority), [timesaver Balance](https://timesaver.gg/guides/wow-forever/druid/balance/stats) |
| Warlock | 15 | "about 60" (Icy Veins); 60.5 (timesaver Affliction) | [Icy Veins Forever Affliction](https://www.icy-veins.com/wow-forever/affliction-warlock-ranged-dps-pve-stat-priority), [timesaver Affliction](https://timesaver.gg/guides/wow-forever/warlock/affliction/stats) |
| Shaman | 15 | **54** (Icy Veins) vs **"about 59"** (timesaver) | [Icy Veins Forever Elemental](https://www.icy-veins.com/wow-forever/elemental-shaman-ranged-dps-pve-stat-priority), [Icy Veins Resto Shaman](https://www.icy-veins.com/wow-forever/restoration-shaman-healer-pve-stat-priority) vs [timesaver Elemental](https://timesaver.gg/guides/wow-forever/shaman/elemental/stats), [timesaver Resto Shaman](https://timesaver.gg/guides/wow-forever/shaman/restoration/stats) |

- [Era] Spirit regen in the wowsims/classic code:
  - Default for "All classes except Priest and Mage": "15 + Spirit/5 every 2s tick" (7.5 + Spirit/10 per second). — [wowsims/classic sim/core/mana.go](https://github.com/wowsims/classic/blob/master/sim/core/mana.go)
  - Mage and Priest: "Set mana regen to 12.5 + Spirit/4 each 2s tick". — [sim/mage/mage.go](https://github.com/wowsims/classic/blob/master/sim/mage/mage.go), [sim/priest/priest.go](https://github.com/wowsims/classic/blob/master/sim/priest/priest.go)
  - MP5 = MP5/5 per second. — [mana.go](https://github.com/wowsims/classic/blob/master/sim/core/mana.go)
- [Forever] Priest regen per 2-second tick: "5-Second Rule Inactive: 12.5 + (Spirit/4) + (MP5/2.5)"; "Active, Without Meditation: MP5/2.5"; "Active, With Meditation: (12.5 + (Spirit/4)) * 0.50 + (MP5/2.5)". "Casters in WoW Forever regenerate mana every 2 seconds." — [Icy Veins Forever Holy Priest](https://www.icy-veins.com/wow-forever/holy-priest-healer-pve-stat-priority), [Icy Veins Forever Disc](https://www.icy-veins.com/wow-forever/discipline-priest-healer-pve-stat-priority)
- [Forever] Shaman Spirit is "About 0.125 mana per second per point". — [timesaver Resto Shaman](https://timesaver.gg/guides/wow-forever/shaman/restoration/stats)
- [Forever] Mage: "Fire Mage receives the Arcane Meditation talent which allows 50% of your Mana regeneration to continue while casting in addition to Mage Armor which is now buffed and gives another 50% Mana regeneration." — [Icy Veins Forever Fire Mage](https://www.icy-veins.com/wow-forever/fire-mage-ranged-dps-pve-stat-priority)
- [Forever] Warlock Spirit and Life Tap: "Before talents, each additional point of Spirit adds 1 mana to Life Tap and 1 health to its cost. Two points in Improved Life Tap increase the mana gained by 20%, bringing the bonus from 100 additional Spirit to 120 mana per tap." "Spell Power doesn't improve Life Tap in Forever." — [Icy Veins Forever Affliction](https://www.icy-veins.com/wow-forever/affliction-warlock-ranged-dps-pve-stat-priority)
- [Forever] Five-second rule: "Whenever you cast a spell, your Mana regeneration will stop for 5 full seconds. After the 5 seconds, it will begin again regenerating an amount based on your Spirit." MP5 "is not impacted by casting spells. You always gain the full amount of MP5." — [Icy Veins Forever Fire Mage](https://www.icy-veins.com/wow-forever/fire-mage-ranged-dps-pve-stat-priority)
- [Forever] Stamina: "Stamina provides 15 health per additional point before buffs". — [Icy Veins Forever Affliction](https://www.icy-veins.com/wow-forever/affliction-warlock-ranged-dps-pve-stat-priority). "15 health per point above the first 20". — [timesaver Holy Paladin](https://timesaver.gg/guides/wow-forever/paladin/holy/stats)

### Inferences
- 0.125 mana per second per Spirit equals Spirit/4 per 2-second tick. That suggests Forever Shamans use the Mage/Priest Spirit/4 coefficient rather than Era's Spirit/5. This rests on a single source and is unverified.
- Forever Mage/Paladin crit per Int (54) is lower than Era (about 59.5), so Int carries slightly more crit value in Forever.

### Gaps
- Era mana per Int, and the "first 20 Int" rule, were not verified in this pass. The figure of 15 comes from Forever sources.
- No Forever source gives Spirit-regen formulas for Druid, Paladin or Warlock base regen.
- The Shaman Int-per-crit conflict (54 vs 59) is unresolved.

---

## 6. What the major sims and calculators use

### Takeaway
wowsims/classic and wowsims/sod use per-1% EPs normalized to SP = 1; only the DPS specs are actually simulated. timesaver.gg (Forever) uses rounded per-1% weights normalized to SP = 1 or Healing = 1, with hit scored only up to the cap and level-bracket scaling. Icy Veins (Classic and Forever) gives ordered priorities only. I did not retrieve sixtyupgrades, Pawn strings or the spreadsheets.

### Cited Findings
- wowsims: 1 rating = 1% (`SPELL_HIT_RATING_PER_HIT_CHANCE = 1`, `SPELL_CRIT_RATING_PER_CRIT_CHANCE = 1`, `HASTE_RATING_PER_HASTE_PERCENT = 1`). — [wowsims/classic mechanics.ts](https://github.com/wowsims/classic/blob/master/ui/core/constants/mechanics.ts). The core also has `SpellCritRatingPerCritChance = 1`. — [base_stats_auto_gen.go](https://github.com/wowsims/classic/blob/master/sim/core/base_stats_auto_gen.go)
- wowsims labels these weights "Default EP weights for sorting gear in the gear picker". — [wowsims/classic ui/mage/sim.ts](https://github.com/wowsims/classic/blob/master/ui/mage/sim.ts)
- timesaver: weights are "Worth in Spell Power" or "Worth in Healing", per 1% for hit and crit. "Generic weights fit an average set. At level 60, sim your own WoW Forever character". — [timesaver Frost](https://timesaver.gg/guides/wow-forever/mage/frost/stats)
- Icy Veins Classic points to a Reddit table of spell coefficients by u/RobertVests for exact numbers. — [Icy Veins Classic Mage](https://www.icy-veins.com/wow-classic/mage-dps-pve-stat-priority) (seen as a search summary)

### Inferences
- For an addon that reads hit/crit as percentages from 1.12-style tooltips ("Improves your chance to hit with spells by 1%"), both numeric sources already use per-1% units, so no rating conversion is needed.

### Gaps
- sixtyupgrades.com, Classic Pawn scale strings, Magey/Zephan spreadsheets, the "Shadow Priest Classic" Discord compendium and Elitist Jerks archives were not reached within this task's tool budget.

---

## 7. Talent-dependent weights

### Takeaway
Many talents change what a stat is worth: Int multipliers, max-mana multipliers, regen-while-casting, Spirit-to-power conversion, school-limited hit and crit, and doubled crit damage. **The talents differ sharply between Era/1.12 and Forever.** For example, Arcane Mind and Mental Strength are +10% max mana in 1.12 but +10% Intellect in Forever. Meditation, Arcane Meditation and Reflection keep 15% of regen while casting in 1.12 but 50% in Forever. Hit talents are 2%/rank and school-limited in 1.12, but mostly 1–2%/rank and all-spell in Forever. An addon should apply talent modifiers per character, not bake them into one fixed weight.

### Cited Findings

Sources for this section:
- **[Era]** talent text: Wowhead Classic tooltips (spell IDs from the wowsims/classic talent trees). Note that Wowhead's "classic" database shows SoD "S03 tuning" text on a few talents; those are marked. Effects are cross-checked against the wowsims/classic talents.go code.
- **[Forever]** talent text: timesaver.gg talent-data blocks ("Talent data, patch 1.60.1"), plus Icy Veins Forever pages.

**Mage**

| Talent (tree, max) | [Era] effect at max rank | [Forever] effect at max rank | Weight effect |
|---|---|---|---|
| Arcane Mind (Arcane, 5) | "Increases your maximum Mana by 10%" ([Wowhead 12503](https://www.wowhead.com/classic/spell=12503)); wowsims applies Mana × (1 + 0.02/rank) ([mage/talents.go](https://github.com/wowsims/classic/blob/master/sim/mage/talents.go)) | "Increases your Intellect by 10% and increases the critical strike damage bonus of your Arcane spells by 100%" ([timesaver Arcane](https://timesaver.gg/guides/wow-forever/mage/arcane/stats)) | Era: raises the mana part of Int (and mana from Int) by 10%. Forever: every Int point counts as 1.1 Int for both mana and crit, and Arcane crit is worth more. |
| Arcane Meditation (Arcane, 3) | "Allows 15% of your Mana regeneration to continue while casting" ([Wowhead 18464](https://www.wowhead.com/classic/spell=18464)); wowsims 0.05/rank | "Allows 50% of your Mana regeneration to continue while casting"; Mage Armor gives another 50% ([timesaver Fire](https://timesaver.gg/guides/wow-forever/mage/fire/stats), [Icy Veins Forever Fire](https://www.icy-veins.com/wow-forever/fire-mage-ranged-dps-pve-stat-priority)) | In-combat Spirit value is multiplied by the in-cast fraction (0.15 Era, 0.5–1.0 Forever). |
| Arcane Focus (Arcane, 5) | "Reduces the chance that the opponent can resist your Arcane spells by 10%" ([Wowhead 12842](https://www.wowhead.com/classic/spell=12842)); wowsims +2% Arcane hit/rank | n/a; Forever uses Precision | Era: lowers the Arcane hit needed from gear by up to 10%. |
| Elemental Precision (Frost, 3) | "Reduces the chance that the opponent can resist your Frost and Fire spells by 6%" ([Wowhead 29440](https://www.wowhead.com/classic/spell=29440)); wowsims +2%/rank | n/a | Era: Fire/Frost hit needed from gear is 10% instead of 16% ([Icy Veins Classic Mage](https://www.icy-veins.com/wow-classic/mage-dps-pve-stat-priority)). |
| Precision ([Forever], 3) | n/a | "Improves your chance to hit with all spells by 6%" (2/4/6%) ([timesaver Frost](https://timesaver.gg/guides/wow-forever/mage/frost/stats), [Icy Veins Forever Fire](https://www.icy-veins.com/wow-forever/fire-mage-ranged-dps-pve-stat-priority)) | Hit needed from gear is 11% at 3/3 and 13% at 2/3. |
| Arcane Instability (Arcane, 3) | "Increases your spell damage and critical strike chance by 3%" ([Wowhead 15060](https://www.wowhead.com/classic/spell=15060)) | "+3% damage and +3% crit" ([timesaver Arcane](https://timesaver.gg/guides/wow-forever/mage/arcane/stats)) | Small increase to the value of SP and crit. |
| Critical Mass (Fire, 3) | "+6% crit chance of your Fire spells" ([Wowhead 11368](https://www.wowhead.com/classic/spell=11368)) | Same, +6% ([timesaver Fire](https://timesaver.gg/guides/wow-forever/mage/fire/stats)) | A higher crit base raises the value of Ignite but slightly lowers the marginal value of crit. |
| Ignite (Fire, 5) | Fire crits burn for an additional 40% (rank 5; wowsims implements it) | "Your critical strikes from Fire damage spells cause the target to burn for an additional 40%" ([timesaver Fire](https://timesaver.gg/guides/wow-forever/mage/fire/stats)) | The reason Fire values crit at 12 vs Frost/Arcane at 10 (timesaver). |
| Ice Shards (Frost, 5) | Frost crit damage bonus +100% (wowsims applies it) | "Increases the critical strike damage bonus of your Frost spells by 100%" ([timesaver Frost](https://timesaver.gg/guides/wow-forever/mage/frost/stats)) | Crit is worth more for Frost; without it, Frost crit is worth less. |
| Incineration, Shatter, Heating Up, Arcane Blast ([Forever]) | n/a | Incineration: +10% crit on Fire Blast/Ice Lance/Arcane Blast/Scorch. Shatter: +50% crit vs Frozen. Arcane Blast: "you gain 12% of your Intellect as Spell Damage", stacking 4 times. Arcane Wrath "gains additional Spell Damage equal to 5% of your maximum Mana" ([timesaver Arcane](https://timesaver.gg/guides/wow-forever/mage/arcane/stats), [Icy Veins Forever Fire](https://www.icy-veins.com/wow-forever/fire-mage-ranged-dps-pve-stat-priority)) | **Int converts to SP**: up to 48% of Int with 4 Arcane Blast stacks, plus Arcane Wrath's 5% of max mana, so Int is worth much more to Arcane builds. This is why timesaver gives Arcane Int 0.55 vs 0.40. |

**Priest**

| Talent (tree, max) | [Era] | [Forever] | Weight effect |
|---|---|---|---|
| Meditation (Disc, 3) | "Allows 15% of your Mana regeneration to continue while casting" ([Wowhead 14777](https://www.wowhead.com/classic/spell=14777)). **wowsims/classic codes 0.17/0.33/0.50** ([priest/talents.go](https://github.com/wowsims/classic/blob/master/sim/priest/talents.go)), which contradicts the 1.12 tooltip and looks like an SoD carry-over. | "Allows 50% of your Mana regeneration to continue while casting" ([timesaver Holy](https://timesaver.gg/guides/wow-forever/priest/holy/stats)); formula ×0.50 ([Icy Veins Forever Holy Priest](https://www.icy-veins.com/wow-forever/holy-priest-healer-pve-stat-priority)) | In-combat Spirit value is multiplied by 0.15 (Era) or 0.50 (Forever). Without it, Spirit counts only outside the 5-second rule. |
| Mental Strength (Disc, 5) | "Increases your maximum Mana by 10%" ([Wowhead 18555](https://www.wowhead.com/classic/spell=18555)); wowsims instead models Int × (1 + 0.02/rank) | "Increases your total Intellect by 10%" ([timesaver Disc](https://timesaver.gg/guides/wow-forever/priest/discipline/stats)) | Era: +10% to Int's mana value and to MP from Int. Forever: Int is effectively ×1.1. |
| Spiritual Guidance (Holy, 5) | "Increases spell damage and healing by up to 25% of your total Spirit" ([Wowhead 15031](https://www.wowhead.com/classic/spell=15031)); wowsims adds Spirit → SpellPower at 0.05/rank | "Increases your spell healing by up to 25% of your total Spirit and your spell damage by up to 8% of your total Spirit" ([timesaver Holy](https://timesaver.gg/guides/wow-forever/priest/holy/stats)) | **Spirit converts to power.** Era: +0.25 SP_BOTH per Spirit at 5/5. Forever: +0.25 healing and +0.08 damage per Spirit. Without the talent, remove this from Spirit's weight. |
| Spirit of Redemption (Holy, 1) | Era tooltip text (retrieved, truncated) shows only the death-form effect ([Wowhead 20711](https://www.wowhead.com/classic/spell=20711)) | not found | The tooltip text I got did not include the commonly cited Spirit bonus, so I am **not reporting a % here** (see Gaps). |
| Holy Specialization (Holy, 5) | "+5% critical effect chance of your Holy spells" ([Wowhead 15011](https://www.wowhead.com/classic/spell=15011)) | Same, +5% ([timesaver Holy](https://timesaver.gg/guides/wow-forever/priest/holy/stats)) | Raises the crit base. |
| Spiritual Healing ([Forever] Holy, 3) | n/a in this pass | "+10% healing from your spells" ([timesaver Holy](https://timesaver.gg/guides/wow-forever/priest/holy/stats)) | Scales the value of healing power by 1.1. |
| Divine Aegis, Renewed Hope, Inner Focus ([Forever] Disc) | n/a | Divine Aegis: 15% absorb on non-periodic crit heals, up to 1,200. Renewed Hope: +10% crit on Weakened Soul targets ([timesaver Disc](https://timesaver.gg/guides/wow-forever/priest/discipline/stats)) | Raises the value of crit for Disc (timesaver crit 7 vs Holy 6). |
| Inspiration (Holy, 3) | not retrieved | "non-periodic critical heals increase your target's Armor by 25%" ([timesaver data](https://timesaver.gg/guides/wow-forever/priest/holy/stats)) | Small crit value. |
| Shadow Focus (Shadow, 5) | "Reduces your target's chance to resist your Shadow spells by" 4% at rank 2 and 6% at rank 3 ([Wowhead 15327](https://www.wowhead.com/classic/spell=15327), [15328](https://www.wowhead.com/classic/spell=15328)); wowsims +2%/rank, 10% at 5/5 | "Improves your chance to hit with Shadow spells by 5%" (1%/rank) ([timesaver Shadow](https://timesaver.gg/guides/wow-forever/priest/shadow/stats)) | Era: gear hit needed is 6% instead of 16%. Forever: 12% instead of 17%. |
| Spirit Tap (Shadow, 5) | "100% bonus to your Spirit after killing a target that yields experience… your Mana will regenerate at a 50% rate while casting. Lasts 15 sec." ([Wowhead 15338](https://www.wowhead.com/classic/spell=15338)) | Same idea: "increase your Spirit by 100% for 15 sec after killing a non-trivial target… 50% of your Mana regeneration will continue while casting" ([timesaver Shadow](https://timesaver.gg/guides/wow-forever/priest/shadow/stats)) | Doubles Spirit's value while leveling or in trash-heavy content; little effect on bosses. timesaver: "Spirit Tap doubles your Spirit for 15 seconds after each kill, so Spirit gear pays back on every mob." |
| Shadowform (Shadow, 1) | Era behavior not retrieved here | "+10% Shadow damage… increasing the critical strike damage bonus of your Shadow spells by 100%" ([timesaver Shadow](https://timesaver.gg/guides/wow-forever/priest/shadow/stats)) | Forever: Shadow crit worth 10 (timesaver) vs Era 5.99 (wowsims). |
| Force of Will (Disc, 5) | "+5% spell damage and +5% crit of your offensive spells" ([Wowhead 18550](https://www.wowhead.com/classic/spell=18550)) | not found | Small increase to SP and crit. |

**Warlock**

| Talent (tree, max) | [Era] | [Forever] | Weight effect |
|---|---|---|---|
| Suppression (Affl, 5) | "Reduces the chance for enemies to resist your Affliction spells by 10%" ([Wowhead 18178](https://www.wowhead.com/classic/spell=18178)); wowsims +2%/rank, Affliction only ([warlock/talents.go](https://github.com/wowsims/classic/blob/master/sim/warlock/talents.go)) | "Improves your chance to hit by 5% and reduces all threat you generate by 20%" (all spells) ([timesaver Demonology](https://timesaver.gg/guides/wow-forever/warlock/demonology/stats)) | Era: only Affliction spells benefit, so Shadow Bolt still needs 16% from gear. Forever: 12% from gear for every spell. |
| Demonic Embrace (Demo, 5) | "Increases your total Stamina by 15% but reduces your total Spirit by 5%" ([Wowhead 18701](https://www.wowhead.com/classic/spell=18701)); wowsims Sta +3%/rank, Spi −1%/rank | "Increases your total Stamina by 15%" (no Spirit penalty in the text) ([timesaver data](https://timesaver.gg/guides/wow-forever/warlock/demonology/stats)) | Stamina value ×1.15; Era Spirit value ×0.95. |
| Fel Intellect (Demo, 5) | "Increases the maximum Mana of your Imp, Voidwalker, Succubus, Incubus, and Felhunter by 15%" ([Wowhead 18746](https://www.wowhead.com/classic/spell=18746)) | not found | Pet only; no change to player weights. |
| Fel Stamina (Demo, 5) | Pet max health +3%/rank (rank-1 tooltip "3%", [Wowhead 18748](https://www.wowhead.com/classic/spell=18748); wowsims 0.03/rank) | not found | Pet only. |
| Fel Vitality ([Forever] Demo, 3) | n/a | "increases your maximum mana by 15%" (Demonic Sacrifice build only) ([Icy Veins Forever Destruction](https://www.icy-veins.com/wow-forever/destruction-warlock-ranged-dps-pve-stat-priority)) | Raises Int's mana value by 15%. |
| Improved Life Tap (Affl, 2) | "Increases the amount of Mana awarded by your Life Tap spell by 20%" ([Wowhead 18183](https://www.wowhead.com/classic/spell=18183)) | Same 20%. Spirit adds 1 mana per tap per point, which becomes 1.2 with the talent ([Icy Veins Forever Affliction](https://www.icy-veins.com/wow-forever/affliction-warlock-ranged-dps-pve-stat-priority)) | Forever: Spirit is worth more to warlocks (timesaver Spirit 0.30). |
| Devastation (Destro, 5) | "+5% crit chance of your Destruction spells" ([Wowhead 18134](https://www.wowhead.com/classic/spell=18134)) | not found in Forever data | Raises the crit base. |
| Ruin (Destro; Era 1 rank, Forever 5 ranks) | "+100% crit damage bonus of your Destruction spells" ([Wowhead 17959](https://www.wowhead.com/classic/spell=17959)) | Same +100% at 5/5; Ruin "doesn't increase the critical damage of Affliction spells" ([timesaver Destruction](https://timesaver.gg/guides/wow-forever/warlock/destruction/stats), [Icy Veins Forever Destruction](https://www.icy-veins.com/wow-forever/destruction-warlock-ranged-dps-pve-stat-priority)) | Without Ruin, Destruction crit is worth much less. |
| Pandemic ([Forever] Affl, 3) | n/a | "+100% crit damage bonus" on Corruption, Bane of Agony and other DoTs and drains ([timesaver data](https://timesaver.gg/guides/wow-forever/warlock/affliction/stats)) | Crit matters for Affliction in Forever. |
| Malevolence ([Forever] Affl, 5) | n/a | "+5% crit effect chance of your Shadow spells" ([timesaver data](https://timesaver.gg/guides/wow-forever/warlock/affliction/stats)) | Raises the crit base. |
| Demonic Knowledge ([Forever] Demo, 3) | n/a | "adds spell damage equal to your character level… 60 Spell Power at Level 60… adding Stamina or Intellect doesn't increase it" ([Icy Veins Forever Demonology](https://www.icy-veins.com/wow-forever/demonology-warlock-ranged-dps-pve-stat-priority)) | Flat bonus, no stat conversion. |
| Shadow Mastery (Affl, 5) | "+10% damage of your Shadow spells" ([Wowhead 18275](https://www.wowhead.com/classic/spell=18275)) | not found | Shadow damage is worth more relative to Fire. |

**Druid**

| Talent (tree, max) | [Era] | [Forever] | Weight effect |
|---|---|---|---|
| Heart of the Wild (Feral, 5) | "Increases your Intellect by 20%" ([Wowhead 24894](https://www.wowhead.com/classic/spell=24894)); wowsims 0.04/rank | "Increases your Intellect by 10%" ([timesaver Resto Druid](https://timesaver.gg/guides/wow-forever/druid/restoration/stats)) | Int ×1.2 (Era) or ×1.1 (Forever) when taken. |
| Reflection (Resto, 3) | "Allows 15% of your Mana regeneration to continue while casting" ([Wowhead 17108](https://www.wowhead.com/classic/spell=17108)); wowsims 0.05/rank | "Allows 50%…" ([timesaver Balance](https://timesaver.gg/guides/wow-forever/druid/balance/stats)) | In-cast Spirit fraction 0.15 or 0.5. |
| Living Spirit ([Forever] Resto, 3) | n/a | "Increases your Spirit by 15%" ([timesaver Resto Druid](https://timesaver.gg/guides/wow-forever/druid/restoration/stats)) | Spirit ×1.15. |
| Bloom ([Forever] Resto, 1) | n/a | Rejuvenation/Regrowth expiry "heal for an amount equal to 100% of your Spirit" ([timesaver Resto Druid](https://timesaver.gg/guides/wow-forever/druid/restoration/stats)) | **Spirit converts to healing**, which is why timesaver's Resto Druid Spirit weight is 1.0. Without Bloom, Spirit should drop to about 0.4 (timesaver's sub-20 bracket value of 0.40, an inference). |
| Nature's Reach (Balance, 2) | Range +20% only ([Wowhead 16820](https://www.wowhead.com/classic/spell=16820)) | "+20% range… and improves your chance to hit by 4%" ([timesaver Balance](https://timesaver.gg/guides/wow-forever/druid/balance/stats)) | Forever: 13% hit from gear. Era: no talent hit for Balance in the data I retrieved. |
| Vengeance (Balance, 5) | "+100% crit damage bonus of your Starfire, Moonfire, and Wrath" ([Wowhead 16913](https://www.wowhead.com/classic/spell=16913)) | "+100%… Arcane and Nature spells" ([timesaver Balance](https://timesaver.gg/guides/wow-forever/druid/balance/stats)) | Crit is worth more. |
| Nature's Majesty, Improved Regrowth, Gift of Nature, Genesis ([Forever]) | Gift of Nature (Era): "+10% all healing" ([Wowhead 24946](https://www.wowhead.com/classic/spell=24946)) | Nature's Majesty +4% spell crit; Improved Regrowth +50% Regrowth crit; Gift of Nature +10% healing; Genesis +10% periodic ([timesaver Resto Druid](https://timesaver.gg/guides/wow-forever/druid/restoration/stats)) | Healing ×1.1; crit base raised. "HoTs can crit in Forever." |
| Nature's Grace (Balance, 1) | "All spell criticals… reducing the casting time of your next spell by 0.5 sec" ([Wowhead 16880](https://www.wowhead.com/classic/spell=16880)) | "+10% spellcasting speed… for 3 sec" on non-periodic crits ([timesaver data](https://timesaver.gg/guides/wow-forever/druid/balance/stats)) | Crit becomes worth more. |

**Shaman**

| Talent (tree, max) | [Era] | [Forever] | Weight effect |
|---|---|---|---|
| Ancestral Knowledge (Enh, 5) | "Increases your maximum Mana by 5%" ([Wowhead 17489](https://www.wowhead.com/classic/spell=17489)); wowsims Mana +1%/rank | "Increases your Intellect by 10%" ([timesaver Resto Shaman](https://timesaver.gg/guides/wow-forever/shaman/restoration/stats)) | Era: Int's mana value ×1.05. Forever: Int ×1.1. |
| Nature's Guidance (Resto, 3) | "Increases your chance to hit with melee attacks and spells by 1%/2%/3%" ([Wowhead 16180](https://www.wowhead.com/classic/spell=16180), [16196](https://www.wowhead.com/classic/spell=16196), [16198](https://www.wowhead.com/classic/spell=16198)) | not found | Era: gear hit needed is 13% instead of 16%. |
| Tidal Focus (Resto, 5) | "Reduces the Mana cost of your healing spells by 5%" ([Wowhead 16217](https://www.wowhead.com/classic/spell=16217)) | "Reduces the Mana cost of your healing spells by 10% and improves your chance to hit by 5%" ([timesaver Elemental](https://timesaver.gg/guides/wow-forever/shaman/elemental/stats)) | Forever: 12% hit from gear for Elemental. |
| Mindfulness ([Forever] Resto, 3) | n/a | "Allows 50% of your Mana regeneration to continue while casting" ([timesaver Resto Shaman](https://timesaver.gg/guides/wow-forever/shaman/restoration/stats)) | In-cast Spirit ×0.5; Era Shamans have no equivalent. |
| Tidal Mastery (Resto, 5) | "+5% crit chance of your healing and lightning spells" ([Wowhead 16221](https://www.wowhead.com/classic/spell=16221)) | "+5% crit chance on healing spells" ([timesaver Resto Shaman](https://timesaver.gg/guides/wow-forever/shaman/restoration/stats)) | Raises the crit base. |
| Thundering Strikes (Enh, 5) | "Improves your chance to get a critical strike with your weapon attacks by 5%" (melee only, [Wowhead 16305](https://www.wowhead.com/classic/spell=16305)) | "+5% crit with all spells and attacks" ([timesaver Resto Shaman](https://timesaver.gg/guides/wow-forever/shaman/restoration/stats)) | Forever: +5% spell crit. |
| Call of Thunder (Ele; Era 5 ranks, Forever 1) | "+6% crit of Lightning Bolt and Chain Lightning" ([Wowhead 16120](https://www.wowhead.com/classic/spell=16120)) | "+5% crit… and reduces their Mana cost by 50%" ([timesaver Elemental](https://timesaver.gg/guides/wow-forever/shaman/elemental/stats)) | Raises the crit base. |
| Elemental Fury (Ele; Era 1, Forever 5) | "+100% crit damage bonus… Fire, Frost, and Nature spells" ([Wowhead 16089](https://www.wowhead.com/classic/spell=16089)) | Same +100% ([timesaver Elemental](https://timesaver.gg/guides/wow-forever/shaman/elemental/stats)) | Crit is worth more. |
| Water Shield, Purification, Healing Way ([Forever]) | n/a | Water Shield: 2% max mana on spell crit. Purification: +10% healing. Healing Way: +25% Healing Wave ([timesaver Resto Shaman](https://timesaver.gg/guides/wow-forever/shaman/restoration/stats)) | Crit has a mana value (Resto Shaman crit weight 10); healing ×1.1. |

**Paladin (Holy)**

| Talent (tree, max) | [Era] | [Forever] | Weight effect |
|---|---|---|---|
| Divine Intellect (Holy, 5) | "Increases your total Intellect by 10%" ([Wowhead 20261](https://www.wowhead.com/classic/spell=20261)); wowsims Int × (1 + 0.02/rank) ([paladin/talents.go](https://github.com/wowsims/classic/blob/master/sim/paladin/talents.go)) | Same 10% ([timesaver Holy Paladin](https://timesaver.gg/guides/wow-forever/paladin/holy/stats)) | Int ×1.1 in both. |
| Illumination (Holy, 5) | "…gives you a 100% chance to gain Mana equal to the base cost of the spell" on crit ([Wowhead 20215](https://www.wowhead.com/classic/spell=20215)) | "…Mana equal to 70% of the base cost of the spell" ([timesaver data](https://timesaver.gg/guides/wow-forever/paladin/holy/stats)) | Crit has a mana value, a bit less in Forever (70%). |
| Holy Power (Holy, 5) | "+5% critical effect chance of your Holy spells" ([Wowhead 25829](https://www.wowhead.com/classic/spell=25829)) | "Increases the critical strike healing bonus of your Holy spells by 50%" ([timesaver data](https://timesaver.gg/guides/wow-forever/paladin/holy/stats)) | Different mechanic. In Forever, crit heals for 200%, which pushes crit's value up (timesaver 8). |
| Reverence ([Forever] Holy, 2) | n/a | "Allows 30% of your Mana regeneration to continue while casting" ([timesaver data](https://timesaver.gg/guides/wow-forever/paladin/holy/stats)) | In-cast Spirit ×0.3; Era paladins have none. |
| Conviction ([Forever] Ret, 3), Healing Light, Infusion of Light, Divine Favor, Boundless Light | n/a in this pass | Conviction: "+6% crit chance with all spells and attacks". Healing Light: +12% to HL/FoL/Holy Shock. Infusion of Light: HL cast time −1.0 s after Holy Shock/FoL crit ([timesaver Holy Paladin](https://timesaver.gg/guides/wow-forever/paladin/holy/stats)) | Raises the crit base and crit payoff; healing ×1.12. |

### Inferences
- The addon's preset weights should be "baseline + talent modifiers". Suggested modifier types (inference):
  1. **Int multiplier**: Forever Arcane Mind, Mental Strength, Heart of the Wild, Ancestral Knowledge, Divine Intellect; Era Heart of the Wild and Divine Intellect. The Int weight scales by the same factor.
  2. **Max-mana multiplier**: Era Arcane Mind, Mental Strength, Ancestral Knowledge; Forever Fel Vitality. Only the mana part of Int scales.
  3. **In-cast regen fraction**: Meditation, Arcane Meditation, Reflection (Era 0.15 / Forever 0.5), Mindfulness 0.5, Reverence 0.3, Mage Armor +0.5 (Forever). The in-combat Spirit weight scales roughly with this fraction.
  4. **Spirit-to-power conversion**: Spiritual Guidance (+0.25 per Spirit) and Forever Bloom.
  5. **Talent hit**: subtract from the hit cap. Era hit talents are school-limited.
  6. **Crit-damage doublers**: Ice Shards, Ruin, Vengeance, Elemental Fury, Shadowform, Arcane Mind, Pandemic and Forever Holy Power. Without them, crit is worth roughly half as much above base, per timesaver's reasoning for Shadow.
- Without the talents, crit weights should drop toward the "no-doubler" level. No source gives exact "without talent" numbers. wowsims' Era Shadow Priest crit (5.99, no Shadowform crit doubling in Era) vs timesaver Forever Shadow (10) roughly illustrates the gap, but the two differ in more than talents.
- The wowsims/classic Meditation coding (0.17/0.33/0.50) conflicts with the 1.12 tooltip (15%). Use the tooltip for Era.

### Gaps
- Spirit of Redemption's Spirit bonus (if any) was not shown in the tooltip text I retrieved, so it is not reported.
- Forever talent data was available only for talents in timesaver's builds. Forever versions of Elemental Precision, Arcane Focus, Fel Intellect/Stamina, Devastation and Force of Will were not found and may have been removed or renamed.
- No source gives numeric "with vs without talent" weight pairs. All such adjustments above are inferences from the talent effects.
- Wowhead's "classic" tooltip database shows SoD ("S03 Tuning and Overrides") text for Natural Weapons, Moonfury and Paladin Vengeance, so Era tooltips for those talents are not reported.
