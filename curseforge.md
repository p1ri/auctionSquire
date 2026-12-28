# CurseForge project text

Paste into the project's settings on CurseForge. Keep it in step with the addon when features change.

## Summary

Finds gear upgrades on the WoW Forever auction house. Searches only gear your class can wear near your level and ranks it by your spec's stat weights.

## Description

**auctionSquire** finds gear upgrades for your character on the auction house, without scanning the whole auction house.

Most upgrade finders read every auction on the server and sort it out afterwards. auctionSquire asks the auction house only for what you can use: the armor types your class can wear, the weapons it can wield, and items in the level range you choose. Fewer items to fetch means a faster search, and every result is something you can actually equip.

Made for **WoW Forever**.

### How it works

Open the auction house and click the **Squire** tab. You see your character and gear, laid out like the character window. Press **Scan all slots**, and every slot with a better item on the auction house glows green and shows how much better it is.

- **Click a slot** to list all of its upgrades, best first.
- **Right-click a slot** to search only that slot.
- **Click an upgrade** to open it in the auction house and buy it there.

### Features

- **Only gear you can use.** Detects your class and level, and searches every armor type you can wear (a Shaman gets mail, leather and cloth) plus the weapons your class can use.
- **Choose the level range.** By default it searches from 10 levels below yours up to your level. Change both ends with the + and − buttons (shift-click for 5 levels). Go above your level to find gear to grow into; those items are marked with the level they need.
- **Stat weights for your spec.** Pick your spec with one click. The preset weights come from WoW Forever simulations and guides, not from Classic. Every weight can be edited on the Stat weights page, and upgrades re-rank right away without a new search.
- **Sensible prices.** Shows items that cost at most their vendor price plus an amount you choose (50 silver by default), or tick "No limit". With **Auctionator** or **TradeSkillMaster** installed, it can use an item's disenchant value instead.
- **Enchants.** A second view lists your gear that has no enchant and the best enchant for each piece, by
  your spec's stat weights, within the most you want to spend on materials. Prices come from Auctionator or
  TradeSkillMaster, or press **Check prices** to look every material up on the auction house in one go. Click
  an item to see all its enchants; the ones your character knows are marked. Anyone who knows an enchant can
  put it on, so all of them are listed. Armor kits, scopes, shield spikes and the like are listed too: you buy
  and use those yourself.
- **Sort by gain or by value**: the biggest upgrade, or the most upgrade for each gold spent.
- **Minimum gain** setting to hide tiny upgrades, and an option to include white items.
- Plays well with Auctionator's and TradeSkillMaster's auction house tabs.

### Commands

- `/squire` (or `/auctionsquire`) opens the Squire tab while the auction house is open.
- `/squire stats` prints the stats auctionSquire reads from your worn gear.

### Good to know

This is an **alpha**. Please report problems in the comments, with any Lua error you see (`/console scriptErrors 1` shows them).

- Hit is valued as if you are below the hit cap, so a capped character is still shown hit items.
- Talents are not read: the weights assume the talents the simulations used.
- "Use:" and "Chance on hit:" effects are not scored; those items are marked with `*`. Set bonuses are ignored.
- One-handed weapons are compared with your main hand only; dual-wield pairs are not worked out.
- Some random-suffix items ("of the Bear") may not be readable during a search; the status line tells you how many.
