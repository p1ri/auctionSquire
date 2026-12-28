# auctionSquire

## Unreleased

- **Best deal**: the upgrade list marks the one item with the most upgrade % for each gold paid over its
  vendor price (or disenchant value, with Disenchant on).
- **Enchants**: a new view lists your worn gear without an enchant and the best enchant for each, by your
  spec's stat weights, within a max cost for the materials you set. Click an item for all its enchants.
  Material prices come from Auctionator or TradeSkillMaster, or press Check prices to look them up on the
  auction house. Enchants your character knows are marked.
- Enchants also lists items that enchant gear when you use them: leatherworking armor kits (Forever's
  Mystic and Forceful ones too), engineering scopes, and blacksmithing shield spikes, spurs and weapon
  chains, priced by the item itself.
- The addon is now called auctionSquire. Its settings start fresh once.

## 0.1.0-alpha

First alpha. Not yet tested widely in game: please report Lua errors and odd results.

- A **Squire** tab in the auction house finds gear upgrades without scanning the whole auction house:
  it only asks for gear your class can wear, in the level range you pick.
- Paper doll of your gear: slots with an upgrade on the auction house glow green with the gain.
  Click a slot to list its upgrades, right-click to search only that slot.
- **Item levels** from 10 below yours up to your level by default; change both ends with the +/- buttons
  (shift-click for 5), also above your level to find gear to grow into.
- **Spec buttons** pick preset stat weights from WoW Forever simulations; every weight can be edited.
- **Price limit**: show items costing at most their vendor price plus an amount you choose, or their
  disenchant value with Auctionator or TradeSkillMaster installed.
- Click an upgrade to open it in the auction house to buy it.
- `/squire` opens the tab, `/squire stats` prints what it reads from your gear.
