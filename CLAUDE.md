# auctionSquire: handover

WoW Forever addon that finds gear upgrades on the auction house. Written 2026-12-28 in a Claude chat.
Shown in game, folder and code name: `auctionSquire` (renamed everywhere on 2026-12-29 at the user's request; saved settings
moved to `auctionSquireDB`). CurseForge project 1912967 still has the slug `auction-squire`. Earlier names:
Auction Squire / `AuctionSquire` (0.1.0-alpha on CurseForge), and on 2026-12-28 SlotScout (the original `slotscout-project.zip` still has it), then AH Squire (`AHSquire`).
**Status: 0.1.0, never run in the real game.** It passes `tests/`, which use a simulated auction house.

## Why it exists

The user found the addon Cheap Upgrades slow because it scans the whole auction house. auctionSquire asks
the server only for gear the character can use.

What the user asked for:
1. Detect the character's class and level first, and use them to decide which gear is usable.
2. Search by slot across every wearable armor type, in a level range below the character's level.
   Examples: a shaman searches 50-60 mail, leather and cloth head; a level 30 paladin sees mail,
   leather and cloth for 20-30.
3. Stat weight settings.

## First thing to do

Nothing below is confirmed in game yet. Ask the user for:
- the output of `/squire stats`, compared with their gear's tooltips
- the status line after "Scan all slots" (items, requests, seconds, how many could not be read)
- any Lua error (`/console scriptErrors 1` shows them)
- their class, spec and level (asked in the chat, not answered yet)

## Layout

| Path | What it does |
|---|---|
| `auctionSquire/Core.lua` | Class rules, search filters, stat reading, preset weights, scoring, settings |
| `auctionSquire/Scan.lua` | All auction house traffic: a state machine (send, wait, read, load) driven by OnUpdate |
| `auctionSquire/UI.lua` | The Squire tab in the auction house (character-window style: paper doll, upgrade list, views), slash commands, events |
| `tests/` | `python3 tests/run.py` (needs `pip install lupa`). Runs twice, with and without a fake LibAHTab; prints `ALL OK` after each |

Install: `./addonPush.sh` copies the `auctionSquire` folder to `World of Warcraft/_forever_/Interface/AddOns/`
(`-n` dry run, `-t` tests first). After an edit, `/reload` in game; restart it if files or the `.toc` changed. Commands: `/squire` or `/auctionsquire` opens the Squire tab (the auction house must be open), `/squire stats` prints worn stats.
Settings are per character, in `auctionSquireDB`.

**Releases** (GitHub `p1ri/auctionSquire`, private): `.github/workflows/release.yml` runs the tests on every
push, then BigWigs' packager (`.pkgmeta`: only the `auctionSquire/` folder goes in the zip). On `main` it
only builds the zip (a download on the workflow run). An annotated tag `v*` uploads to CurseForge and
makes a GitHub release; "alpha" or "beta" in the tag sets the release type. The packager reads interface
16001 as the "forever" flavour. Needs the secret `CF_API_TOKEN` and `## X-Curse-Project-ID` in the `.toc`.
Bump `## Version` in the `.toc` with the tag.

## Client facts

- WoW Forever is 1.60.1, interface **16001**, level cap 60, Lua 5.1. It runs the **modern** UI code and
  `C_AuctionHouse`, not Classic's `QueryAuctionItems`.
- Blizzard's UI source: `Gethe/wow-ui-source`, branch `forever` (read at 1.60.1.71619). Look in
  `Blizzard_APIDocumentationGenerated` for APIs and `Blizzard_AuctionHouseUI/Camelot` for categories.
- Enums and text: `Ketho/BlizzardInterfaceResources`, branch `forever`.
- `TylerHampton/aux-forever`, `docs/forever-auction-house.md`, is the best source on how the server
  behaves. Its measurements: full scan 220,508 auctions in 48.5 s; whole item list 25,706 items in
  37.7 s over 52 requests (about 500 items and 0.73 s each).
- A browse query takes `minLevel`, `maxLevel`, quality filters and a list of class filters. Each result
  has only an item key, lowest price and quantity.
- `ReplicateItems` (the full scan) takes no filters. `SendSearchQuery` is limited to 100 calls a minute.
  `SearchForItemKeys` looks up at most 100 items per call.

## Design decisions

- **One query carries all armor types**, instead of one search per type as the user described. Same
  items, fewer requests. "All slots" uses whole armor types rather than a filter per slot, to keep the
  filter list short.
- **Level range** (user's request, 2026-12-28): required level from level minus `db.band` (default 10) to
  level plus `db.above` (default 0), within 1 and `S.MAX_LEVEL` (60). Set with +/- buttons on the main
  page's header ("Item levels 50 to 60", shift-click = 5 levels); stored as offsets so it follows you as
  you level. It moved there from the Settings view. A range above your level lists gear to grow into,
  marked "(level 62)" in orange. The range also filters what is shown (`S.InLevelRange`; items with no
  required level stay), so narrowing it needs no new search, widening it does.
- **Price limit is relative, per item** (the user's request): an item is shown if it costs at most its
  base price plus "Above vendor price" (`db.aboveVendor`, copper, default 50s; `false` = no limit,
  the "No limit" checkbox). The base price is the vendor sell price (`C_Item.GetItemInfo`'s 11th value, `sellPrice`).
  With the **Disenchant** button on (`db.disenchant`), it is the disenchant value instead when that is
  higher, since you would vendor an item worth more to a vendor. It is typed into three boxes at the top right of the Upgrades tab,
  gold, silver and copper, with coin icons like the game's money fields (Tab moves between them);
  a "No limit" checkbox beside them stores `false` and greys the boxes out, keeping the amount.
- **Disenchant values come from other addons**: `Auctionator.API.v1.GetDisenchantPriceByItemID` first
  (Forever loads Auctionator's `Source_Classic/Enchant`, odds tables times the material prices from the
  user's own Auctionator scans), then TradeSkillMaster's `TSM_API.GetCustomPriceValue("Destroy", ...)`.
  Both calls are wrapped in `pcall`. Auctionator returns 0 when it knows no material prices; that
  counts as no value. The button is greyed out when neither addon is loaded.
- **Price filters apply when results are shown**, not during the scan, so changing the allowance or the
  Disenchant button needs no new search. So every page is loaded and every priced item is read. Vendor
  prices are cached with the stats; disenchant values are read again on every scan.
- **Cheap checks first** (slot), then stats. Reading is limited to 4 ms per frame.
- **Stats are cached for the session** by item ID, item level and suffix. Changing weights, spec or gear
  re-ranks without a new search.
- **Stats come from both the tooltip and `C_Item.GetItemStats`**, in one set of units. Hit, crit,
  haste, expertise, dodge, parry and block are counted **in percent**, as Forever's tooltips print them
  ("by 1.0%"). The stat table and any tooltip line without a "%" give ratings, which are divided by
  `S.RATING_PER_PERCENT` (level 60: 10 hit, 14 crit, 10 haste, 10 expertise, 12 dodge, 15 parry,
  5 block). For those stats the tooltip wins when it has one; for the rest the higher number wins,
  since either source may miss a stat. (Before 2026-12-28 the higher number always won, which mixed 1.0
  and 14 for the same crit depending on how the item was read.) Enchants are stripped from worn gear.
- **Tooltip lines are read with the game's own wording**: at load, `Core.lua` turns the client's
  `ITEM_MOD_*` strings (e.g. "Increases your critical strike by %s."), `SHIELD_BLOCK_TEMPLATE` and
  `DPS_TEMPLATE` into anchored patterns (`GAME_RULES`), so it works in any client language and never
  matches "Set:" or "Use:" lines. The number may print as "1%" or "14"; signs are kept ("-5 Agility").
  Older vanilla wording ("Improves your chance to hit by 1%.") is a fallback, English only, for "Equip:"
  lines. A shield's "39 Block" is block value; "+5 Block" is 5 block chance rating (1%).
  Spell penetration (`SPEN`) is read from "Increases spell piercing by" and the older "Decreases the
  magical resistances of your spell targets by".
- **Hit, crit and haste are one shared stat each**, for melee, ranged and spells, as in Forever (no item
  says "with spells"; research, 2026-12-28). Feral attack power ("in Cat, Bear... forms") is `FAP`.
  Forever's own lines "attack speed and casting speed" (haste) and "chance to be Dodged or Parried"
  (expertise) are read, and percents may have a decimal ("1.0%").
- **It is a tab in the auction house** (user's request, 2026-12-28), not a window of its own: "Squire",
  after Buy, Sell and Auctions. Its panel covers the auction house below the title bar, down to the gold
  strip. With LibAHTab loaded (Auctionator and TSM bring it) the tab joins their shared row, as Cheap
  Upgrades does, so addon tabs don't overlap; that library sets the display mode to `{}`, which taints it.
  Without the library, our own tab overlays Blizzard's view and never sets the display mode. Any switch to
  a Blizzard view (`SetDisplayMode` hook), including opening an item from our list, hides the panel. The
  auction house still opens on Buy. The Upgrades / Stat weights / Settings views are buttons at the bottom
  right (the shown one greyed out), since the auction house's tabs hang below the frame.
- **The panel looks like the character window** and reuses its art (`UI-Character-Info-*` atlases,
  the race backdrop). The paper doll shows worn
  gear; a slot with an upgrade glows green with its gain beside it (rings and trinkets: on the weaker
  one). Click a slot to list its upgrades, right-click to search only it. Missing atlases fall back to
  plain dark textures, and the character model is skipped if `DressUpModel` can't be made.
- **Preset weights are sourced** (2026-12-28), from `reports/WoW Forever stat weights by spec.md`
  (see "Stat weights" below). Off-hand weapons use their own weight `ODPS`, not half of `DPS`. Enhancement wields two-handers only
  (user, 2026-12-29): its spec has `{ twoHand = true }`, and `S.SpecUses` hides one-handers and off-hands for it
  when results are shown, so switching spec needs no new search.
  Saved weights are copies of the presets, so `S.WEIGHTS_VERSION` resets them, and the chosen spec,
  once when the presets change. Bump it whenever `S.SPECS` changes.
- **A search by the player or another addon stops our scan**, since both share one result list.
- Buying is left to Blizzard's window: clicking a row opens the item there.

## Unverified, most likely to break

1. **Random suffixes** ("of the Bear"). `GetItemKeySampleLink` may return nil during a browse; aux's
   author could not confirm it. The fallback is `C_TooltipInfo.GetItemKey`, which may lack suffix stats.
   Those items are skipped and counted as "could not be read". If the count is high, open the
   individual items with `SendSearchQuery`, only for promising ones because of the rate limit.
2. **Percent or rating.** That tooltips print percents and `GetItemStats` gives ratings comes from
   research (other addons and a Wowhead audit), not from the game. Ratings below level 60 may be worth
   more percent than the level-60 table says; the sources disagree. If `/squire stats` shows crit
   around 14 instead of 1, the reader is wrong. Every one of Forever's `ITEM_MOD_*` formats was checked
   to read back as its own stat, but no real in-game tooltip has been seen.
3. **Disenchant values on Forever.** Auctionator's Classic odds tables are for the original game and
   may not match Forever's. TSM's "Destroy" value follows its own price source setting, which may need
   TSM's desktop app data that Forever servers may not have. Random-suffix items are assumed to sell
   to a vendor for the same as the base item.
4. **The filter list for "All slots"** (under 30 entries): a server limit on its length is not known.
5. **The level filter** should use required level. Items with no required level may be left out.
6. **Opening an item** through `AuctionHouseFrame:SelectBrowseResult` from addon code, then buying it.
7. **Panel layout and the tab** have never been seen on screen. The tab row may be too wide with
   Auctionator's four tabs and Cheap Upgrades' tab as well. The atlas names and slot positions are copied from
   Forever's `Blizzard_UIPanels_Game/Camelot/PaperDollFrame.xml`; sizes are guesses.

## Known gaps

- One-handed weapons are compared only with the main hand. Dual wield pairs are not considered, and
  off-hand items are skipped while a two-hander is worn.
- A one-hander is compared with a worn two-hander alone, without an off-hand to go with it.
- Weapon types come from a class table (from a guide site), not from skills the character has trained.
  Druid polearms from 20 are unconfirmed there. Shamans can't dual wield in Forever (user, 2026-12-29).
- "Use:", "Chance on hit:" and unknown "Equip:" effects are not scored; those items are marked `*`.
  Set bonuses are ignored with no mark.
- **Hit has one flat weight**, its value below the cap. Past 8% (melee, ranged) or 17% (spells) against
  level 63 bosses it is worth almost nothing, so a capped character is told hit items are upgrades.
  The fix: add up worn hit and talent hit, and use the past-cap weight beyond the cap.
- **Weights assume the sim's talents and a level 60 raid** (see "Stat weights"). Talents are not read,
  and nothing changes for levelling.
- The spec is picked by hand, not detected: buttons after "Level 60 Shaman" in the main view's header (one per
  spec, 2-4) and the same ones on the Stat weights view; the chosen one is greyed out.

## Stat weights (research 2026-12-28)

Full report: `reports/WoW Forever stat weights by spec.md`, notes in `research_notes/`.

- **Sources.** WoWSims Forever (release v1.0.156, master 2026-12-27) has presets for 18 of 28 specs.
  Mage, Warlock, Holy and Protection Paladin, Restoration Shaman and Druid come from ForeverSim rows in
  the installed DoesItDiePlus addon (folder UsefulPlatesAndTooltips), Bisbeard, Swing Timer and
  timesaver.gg. Classic Era numbers are not used: Forever differs (17% spell hit cap, 15 health per
  Stamina, rebuilt talents).
- **Changed from the report, after a critical review:**
  - Protection Warrior uses Pawn Forever's survival scale (dodge 8.7, parry 10, block 0.67, defense 0.94
    Stamina per 1% or point). The report's default, WoWSims' threat blend, gave dodge 2.1, parry 2.9 and
    block 0. A sanity check (about 7,000 health, 15 per Stamina, 25-30% avoidance) puts 1% dodge near 6-7
    Stamina. CheapUpgrades' tank sim, a third source, gives 5.5 and 5.8.
  - Bear dodge raised from 2.41 to 8.7 the same way. Bear defense stays 1.68, as Thick Hide turns it
    into armor in Forever.
  - Healer Intellect 0.8 and mana per 5 sec 1.5 (timesaver: 0.4-0.6 and 0.8-1.2, not simulated). Every
    simulated or modelled source rates them higher: Intellect 0.73-2.5.
- **Weakest numbers left:**
  - Hunter bow DPS 3.3 Agility is the report's own arithmetic. It is about 10 ranged attack power per
    weapon DPS, below the usual 14, so bows may be undervalued.
  - Mana per 5 sec = 1 spell power for damage casters is a rule (the higher of sim and timesaver), not
    measured; the sims say 0.01-0.69.
  - Shadow Priest haste 0 (Mind Flay is a channel and should gain from it).
  - Fire Mage Intellect 0.72, an outlier against 0.19-0.55.
  - Protection Paladin is timesaver only.
- **Talents that change weights most** (not read yet): Careful Aim (hunter Intellect 0.81, or 0.47
  without), Mental Dexterity (Enhancement Intellect 2.21, about half without), Champion of the Light
  (Ret Intellect 1.11, 0.15 without), Bloom (Restoration Druid Spirit 1.0, 0.4 without). The report
  has the trait IDs and a `C_Traits` sketch for reading them (untested). The old `GetTalentInfo` is
  probably not loaded on Forever's client.

## Ideas discussed, not built

- Quick refresh of known upgrades with `SearchForItemKeys`.
- Scan the weakest slots first, with a scan time per slot.
- Import Pawn weight strings.
