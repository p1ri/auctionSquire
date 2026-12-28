-- Enchants: which worn items lack one, which enchants fit them, what each is worth to your spec and what its
-- materials cost. The enchants and their materials are in EnchantData.lua (from the game's own data): enchanting
-- recipes, and items that enchant gear when used (armor kits, scopes, shield spikes: enchant.item, its only material).
local _, S = ...

-- The game's inventory type numbers, which the enchant data's slot masks use
local INVTYPE = {
    INVTYPE_HEAD = 1, INVTYPE_NECK = 2, INVTYPE_SHOULDER = 3, INVTYPE_BODY = 4, INVTYPE_CHEST = 5, INVTYPE_WAIST = 6,
    INVTYPE_LEGS = 7, INVTYPE_FEET = 8, INVTYPE_WRIST = 9, INVTYPE_HAND = 10, INVTYPE_FINGER = 11, INVTYPE_TRINKET = 12,
    INVTYPE_WEAPON = 13, INVTYPE_SHIELD = 14, INVTYPE_RANGED = 15, INVTYPE_CLOAK = 16, INVTYPE_2HWEAPON = 17,
    INVTYPE_TABARD = 19, INVTYPE_ROBE = 20, INVTYPE_WEAPONMAINHAND = 21, INVTYPE_WEAPONOFFHAND = 22,
    INVTYPE_HOLDABLE = 23, INVTYPE_THROWN = 25, INVTYPE_RANGEDRIGHT = 26, INVTYPE_RELIC = 28,
}

-- Weapon speed when the tooltip doesn't say: a typical one-hander and two-hander
local DEFAULT_SPEED = { one = 2.4, two = 3.3 }

S.matPrices = {} -- itemID -> lowest price per item from the auction house, this session (Check prices)

-- A mask from the game data: bit n set = type or subclass n fits. 0 = anything fits.
local function fits(mask, n)
    return mask == 0 or (n ~= nil and math.floor(mask / 2 ^ n) % 2 == 1)
end

-- The enchant on an item link (its second number), 0 when there is none.
function S.EnchantOf(link)
    return tonumber(link and link:match("item:%-?%d+:(%-?%d*)") or "") or 0
end

-- Enchants that fit an item: { item class, subclass, inventory type }
function S.EnchantsFor(classID, subclassID, invType)
    local list = {}
    for _, enchant in ipairs(S.ENCHANTS) do
        if enchant.class == classID and fits(enchant.inv, invType) and fits(enchant.sub, subclassID) then
            list[#list + 1] = enchant
        end
    end
    return list
end

-- What one of a material costs, and where that price is from. Prices checked on the auction house this session
-- come first, then Auctionator's (from your own scans), then TradeSkillMaster's lowest buyout. nil = unknown.
function S.MaterialPrice(itemID)
    if S.matPrices[itemID] then return S.matPrices[itemID], "auction house" end
    local atr = Auctionator and Auctionator.API and Auctionator.API.v1
    if atr and atr.GetAuctionPriceByItemID then
        local ok, value = pcall(atr.GetAuctionPriceByItemID, "auctionSquire", itemID)
        if ok and type(value) == "number" and value > 0 then return value, "Auctionator" end
    end
    if TSM_API and TSM_API.GetCustomPriceValue and TSM_API.ToItemString then
        local ok, value = pcall(function()
            return TSM_API.GetCustomPriceValue("DBMinBuyout", TSM_API.ToItemString("item:" .. itemID))
        end)
        if ok and type(value) == "number" and value > 0 then return value, "TradeSkillMaster" end
    end
end

-- All materials of an enchant: total cost (nil if any price is unknown) and how many prices are missing.
function S.EnchantCost(enchant)
    local total, missing = 0, 0
    for _, mat in ipairs(enchant.mats) do
        local price = S.MaterialPrice(mat[1])
        if price then total = total + price * mat[2] else missing = missing + 1 end
    end
    return missing == 0 and total or nil, missing
end

-- The worn weapon's speed, from its tooltip ("Speed 2.60"); a typical speed when the tooltip can't be read.
local function weaponSpeed(slotId, invType)
    local info = C_TooltipInfo and C_TooltipInfo.GetInventoryItem and C_TooltipInfo.GetInventoryItem("player", slotId)
    local word = SPEED or "Speed"
    for _, line in ipairs(info and info.lines or {}) do
        for _, text in ipairs({ line.leftText or "", line.rightText or "" }) do
            local speed = text:match(word .. " ([%d%.,]+)")
            if speed then return tonumber((speed:gsub(",", "."))) end
        end
    end
    return invType == INVTYPE.INVTYPE_2HWEAPON and DEFAULT_SPEED.two or DEFAULT_SPEED.one
end

-- What an enchant's stats are worth on that item for your spec. Weapon damage per hit counts as weapon DPS
-- (S.Score counts it as ranged weapon DPS on a ranged weapon: scopes).
local function enchantScore(enchant, slotKey, speed)
    local stats = enchant.stats
    if enchant.damage then
        stats = CopyTable(enchant.stats)
        stats.DPS = (stats.DPS or 0) + enchant.damage / speed
    end
    return S.Score(stats, slotKey)
end

-- Worn items without an enchant that one can go on: { slot, id (inventory slot), link, enchants, speed, score }
function S.UnenchantedGear()
    if not S.worn then S.ReadWorn() end
    local out = {}
    for _, slot in ipairs(S.SLOTS) do
        for _, id in ipairs(slot.ids) do
            local item = S.worn[id]
            if item and S.EnchantOf(item.link) == 0 then
                local _, _, _, loc, _, classID, subclassID = C_Item.GetItemInfoInstant(item.link)
                local invType = INVTYPE[loc or ""]
                local enchants = classID and S.EnchantsFor(classID, subclassID, invType) or {}
                if #enchants > 0 then
                    out[#out + 1] = { slot = slot, id = id, link = item.link, enchants = enchants,
                        speed = classID == 2 and weaponSpeed(id, invType) or nil,
                        score = item.stats and S.Score(item.stats, slot.key) or 0 }
                end
            end
        end
    end
    return out
end

-- Every material the unenchanted gear's enchants need, for Check prices.
function S.EnchantMaterials()
    local seen, list = {}, {}
    for _, gear in ipairs(S.UnenchantedGear()) do
        for _, enchant in ipairs(gear.enchants) do
            for _, mat in ipairs(enchant.mats) do
                if not seen[mat[1]] then seen[mat[1]], list[#list + 1] = true, mat[1] end
            end
        end
    end
    return list
end

local function knows(spell)
    local ok, known = pcall(IsPlayerSpell, spell)
    return ok and known or false
end

-- Enchant options for one inventory slot id (all of them), or the best one per unenchanted item (id nil).
-- An option: { gear, enchant, gain, percent, value, cost, missing, known }. Shown when it is worth something to your
-- spec (or has an effect we can't score: special, listed after) and its materials cost at most the max price.
-- Options with a missing material price are listed in a slot's own list, after the priced ones.
function S.EnchantOptions(slotId)
    local db, out = S.db, {}
    local function better(a, b)
        if (a.cost ~= nil) ~= (b.cost ~= nil) then return a.cost ~= nil end -- priced first
        if (a.gain > 0) ~= (b.gain > 0) then return a.gain > 0 end -- scored before effects
        if db.sort == "value" and a.value ~= b.value then return a.value > b.value end
        if a.gain ~= b.gain then return a.gain > b.gain end
        return (a.cost or 0) < (b.cost or 0)
    end
    for _, gear in ipairs(S.UnenchantedGear()) do
        if not slotId or gear.id == slotId then
            local list = {}
            for _, enchant in ipairs(gear.enchants) do
                local gain = enchantScore(enchant, gear.slot.key, gear.speed)
                local cost, missing = S.EnchantCost(enchant)
                local affordable = cost == nil or db.enchantMax == false or cost <= db.enchantMax
                if (gain > 0 or enchant.special) and affordable then
                    list[#list + 1] = { gear = gear, enchant = enchant, gain = gain, cost = cost, missing = missing,
                        percent = gear.score > 0 and gain / gear.score * 100 or nil, known = not enchant.item and knows(enchant.spell),
                        value = gain / math.max(cost or math.huge, 100) }
                end
            end
            table.sort(list, better)
            if slotId then
                for _, option in ipairs(list) do out[#out + 1] = option end
            elseif list[1] and list[1].cost and list[1].gain > 0 then
                out[#out + 1] = list[1] -- the best priced one that your spec values
            end
        end
    end
    if not slotId then table.sort(out, better) end
    return out
end

-- The enchant's bonus as text, in the stat list's order, e.g. "+7 Spirit" or "+30 Spell power" (spell damage and
-- healing alike)
function S.EnchantText(enchant)
    local stats, parts = enchant.stats, {}
    local power = stats.SP and stats.SP == stats.HEAL
    for _, stat in ipairs(S.STATS) do
        local key, value = stat[1], stats[stat[1]]
        if value and not (power and key == "HEAL") then
            parts[#parts + 1] = ("+%s %s"):format(value, power and key == "SP" and "Spell power" or stat[2])
        end
    end
    if enchant.damage then parts[#parts + 1] = ("+%d weapon damage"):format(enchant.damage) end
    if enchant.special then parts[#parts + 1] = "an effect not scored" end
    return table.concat(parts, ", ")
end
