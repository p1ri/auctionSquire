-- Class rules, search filters, stat reading and scoring. No auction house traffic in this file.
local _, S = ...

local Armor, Weapon, Inv = Enum.ItemArmorSubclass, Enum.ItemWeaponSubclass, Enum.InventoryType
local ARMOR, WEAPON = Enum.ItemClass.Armor, Enum.ItemClass.Weapon

---------------------------------------------------------------------------
-- What each class can use. { armor before 40, armor from 40 }
---------------------------------------------------------------------------
local AXE, AXE2, MACE, MACE2 = Weapon.Axe1H, Weapon.Axe2H, Weapon.Mace1H, Weapon.Mace2H
local SWORD, SWORD2, DAGGER, FIST = Weapon.Sword1H, Weapon.Sword2H, Weapon.Dagger, Weapon.Unarmed
local STAFF, POLE, BOW, GUN = Weapon.Staff, Weapon.Polearm, Weapon.Bows, Weapon.Guns
local XBOW, THROWN, WAND = Weapon.Crossbow, Weapon.Thrown, Weapon.Wand

S.CLASSES = {
    WARRIOR = { armor = { Armor.Mail, Armor.Plate }, shield = true, dual = 20, pole = 20,
        melee = { AXE, AXE2, MACE, MACE2, SWORD, SWORD2, DAGGER, FIST, STAFF, POLE }, ranged = { BOW, GUN, XBOW, THROWN } },
    PALADIN = { armor = { Armor.Mail, Armor.Plate }, shield = true, relic = Armor.Libram, pole = 20,
        melee = { AXE, AXE2, MACE, MACE2, SWORD, SWORD2, POLE }, ranged = {} },
    HUNTER = { armor = { Armor.Leather, Armor.Mail }, dual = 20, pole = 20,
        melee = { AXE, AXE2, SWORD, SWORD2, DAGGER, FIST, STAFF, POLE }, ranged = { BOW, GUN, XBOW, THROWN } },
    SHAMAN = { armor = { Armor.Leather, Armor.Mail }, shield = true, relic = Armor.Totem, -- no dual wield in Forever (user, 2026-12-29)
        melee = { AXE, AXE2, MACE, MACE2, DAGGER, FIST, STAFF }, ranged = {} },
    ROGUE = { armor = { Armor.Leather, Armor.Leather }, dual = 10,
        melee = { AXE, MACE, SWORD, DAGGER, FIST }, ranged = { BOW, GUN, XBOW, THROWN } },
    DRUID = { armor = { Armor.Leather, Armor.Leather }, relic = Armor.Idol, pole = 20,
        melee = { MACE, MACE2, DAGGER, FIST, STAFF, POLE }, ranged = {} },
    MAGE = { armor = { Armor.Cloth, Armor.Cloth }, melee = { SWORD, DAGGER, STAFF }, ranged = { WAND } },
    PRIEST = { armor = { Armor.Cloth, Armor.Cloth }, melee = { MACE, DAGGER, STAFF }, ranged = { WAND } },
    WARLOCK = { armor = { Armor.Cloth, Armor.Cloth }, melee = { SWORD, DAGGER, STAFF }, ranged = { WAND } },
}

-- Slots in display order. ids = character slots, inv = auction house slot filters.
S.SLOTS = {
    { key = "HEAD", label = "Head", ids = { 1 }, inv = { Inv.IndexHeadType } },
    { key = "NECK", label = "Neck", ids = { 2 }, sub = Armor.Generic, inv = { Inv.IndexNeckType } },
    { key = "SHOULDER", label = "Shoulder", ids = { 3 }, inv = { Inv.IndexShoulderType } },
    { key = "BACK", label = "Back", ids = { 15 }, sub = Armor.Cloth, inv = { Inv.IndexCloakType } },
    { key = "CHEST", label = "Chest", ids = { 5 }, inv = { Inv.IndexChestType, Inv.IndexRobeType } },
    { key = "WRIST", label = "Wrist", ids = { 9 }, inv = { Inv.IndexWristType } },
    { key = "HANDS", label = "Hands", ids = { 10 }, inv = { Inv.IndexHandType } },
    { key = "WAIST", label = "Waist", ids = { 6 }, inv = { Inv.IndexWaistType } },
    { key = "LEGS", label = "Legs", ids = { 7 }, inv = { Inv.IndexLegsType } },
    { key = "FEET", label = "Feet", ids = { 8 }, inv = { Inv.IndexFeetType } },
    { key = "FINGER", label = "Ring", ids = { 11, 12 }, sub = Armor.Generic, inv = { Inv.IndexFingerType } },
    { key = "TRINKET", label = "Trinket", ids = { 13, 14 }, sub = Armor.Generic, inv = { Inv.IndexTrinketType } },
    { key = "MAINHAND", label = "Main hand", ids = { 16 } },
    { key = "OFFHAND", label = "Off hand", ids = { 17 } },
    { key = "RANGED", label = "Ranged/relic", ids = { 18 } },
}
S.SLOT = {}
for _, slot in ipairs(S.SLOTS) do S.SLOT[slot.key] = slot end

local LOC_SLOT = {
    INVTYPE_HEAD = "HEAD", INVTYPE_NECK = "NECK", INVTYPE_SHOULDER = "SHOULDER", INVTYPE_CLOAK = "BACK",
    INVTYPE_CHEST = "CHEST", INVTYPE_ROBE = "CHEST", INVTYPE_WRIST = "WRIST", INVTYPE_HAND = "HANDS",
    INVTYPE_WAIST = "WAIST", INVTYPE_LEGS = "LEGS", INVTYPE_FEET = "FEET", INVTYPE_FINGER = "FINGER",
    INVTYPE_TRINKET = "TRINKET", INVTYPE_WEAPON = "MAINHAND", INVTYPE_WEAPONMAINHAND = "MAINHAND",
    INVTYPE_2HWEAPON = "MAINHAND", INVTYPE_WEAPONOFFHAND = "OFFHAND", INVTYPE_SHIELD = "OFFHAND",
    INVTYPE_HOLDABLE = "OFFHAND", INVTYPE_RANGED = "RANGED", INVTYPE_RANGEDRIGHT = "RANGED",
    INVTYPE_THROWN = "RANGED", INVTYPE_RELIC = "RANGED",
}
S.LOC_SLOT = LOC_SLOT

-- Armor types this class can wear at this level, best first (for example mail, leather, cloth).
function S.ArmorTypes(class, level)
    local best = S.CLASSES[class].armor[level >= 40 and 2 or 1]
    local types = {}
    for sub = best, Armor.Cloth, -1 do types[#types + 1] = sub end
    return types
end

S.MAX_LEVEL = 60 -- Forever's level cap

-- The level range searched and shown: `below` levels under yours up to `above` levels over it (default 10 and 0),
-- kept within 1 and the level cap.
function S.LevelRange(level, below, above)
    local low = math.max(1, math.min(level - below, S.MAX_LEVEL))
    return low, math.max(low, math.min(level + (above or 0), S.MAX_LEVEL))
end

-- Saves a range picked with the +/- buttons, as levels below and above yours, so it follows you as you level.
function S.SetLevelRange(low, high)
    local level = UnitLevel("player")
    low = math.max(1, math.min(low, S.MAX_LEVEL))
    high = math.max(low, math.min(high, S.MAX_LEVEL))
    S.db.band, S.db.above = level - low, high - level
end

-- An item's required level is in the range. Items with none (0) came back from a search in the range, so they stay.
function S.InLevelRange(item, low, high)
    local need = item.minLevel or 0
    return need == 0 or (need >= low and need <= high)
end

-- Auction house class filters for one slot, or for everything when slotKey is nil.
function S.BuildFilters(class, level, slotKey)
    local rules, out = S.CLASSES[class], {}
    local function add(classID, sub, inv)
        out[#out + 1] = { classID = classID, subClassID = sub, inventoryType = inv }
    end
    local function weapons(list)
        for _, sub in ipairs(list) do
            if sub ~= POLE or level >= (rules.pole or 1) then add(WEAPON, sub) end
        end
    end

    if not slotKey then
        -- Whole armor types instead of one filter per slot: far fewer filters for the same items.
        for _, sub in ipairs(S.ArmorTypes(class, level)) do add(ARMOR, sub) end
        for _, key in ipairs({ "NECK", "FINGER", "TRINKET" }) do
            add(ARMOR, Armor.Generic, S.SLOT[key].inv[1])
        end
    end
    local slot = slotKey and S.SLOT[slotKey]
    if slot and slot.inv then
        local types = slot.sub and { slot.sub } or S.ArmorTypes(class, level)
        for _, sub in ipairs(types) do
            for _, inv in ipairs(slot.inv) do add(ARMOR, sub, inv) end
        end
    end
    if not slotKey or slotKey == "MAINHAND" then weapons(rules.melee) end
    if not slotKey or slotKey == "OFFHAND" then
        add(ARMOR, Armor.Generic, Inv.IndexHoldableType)
        if rules.shield then add(ARMOR, Armor.Shield) end
        if slotKey and rules.dual and level >= rules.dual then
            for _, sub in ipairs({ AXE, MACE, SWORD, DAGGER, FIST }) do
                if tContains(rules.melee, sub) then add(WEAPON, sub, Inv.IndexWeaponoffhandType) end
            end
        end
    end
    if not slotKey or slotKey == "RANGED" then
        weapons(rules.ranged)
        if rules.relic then add(ARMOR, rules.relic) end
    end
    return out
end

---------------------------------------------------------------------------
-- Stats and default weights
---------------------------------------------------------------------------
-- Hit, crit and haste are one shared pool in Forever: the same stat counts for melee, ranged and spells.
-- Stats marked % are counted in percent, as tooltips print them ("by 1.0%"); see RATING_PER_PERCENT.
S.STATS = {
    { "STR", "Strength" }, { "AGI", "Agility" }, { "STA", "Stamina" }, { "INT", "Intellect" }, { "SPI", "Spirit" },
    { "AP", "Attack power" }, { "RAP", "Ranged attack power" }, { "FAP", "Attack power in forms" },
    { "DPS", "Weapon DPS" }, { "ODPS", "Off-hand weapon DPS" }, { "RDPS", "Ranged weapon DPS" },
    { "HIT", "Hit %" }, { "CRIT", "Crit %" }, { "HASTE", "Haste %" }, { "EXP", "Expertise %" }, { "ARP", "Armor penetration" },
    { "SP", "Spell damage" }, { "HEAL", "Healing" }, { "MP5", "Mana per 5 sec" }, { "SPEN", "Spell penetration" },
    { "FIRE", "Fire damage" }, { "FROST", "Frost damage" }, { "ARCANE", "Arcane damage" },
    { "SHADOW", "Shadow damage" }, { "NATURE", "Nature damage" }, { "HOLY", "Holy damage" },
    { "ARMOR", "Armor" }, { "DEF", "Defense" }, { "DODGE", "Dodge %" }, { "PARRY", "Parry %" },
    { "BLOCK", "Block chance %" }, { "BLOCKV", "Block value" },
}

-- Rating for 1% at level 60 (WoWSims Forever, from the game's CombatRatings table). Item stat tables and
-- tooltips that print a plain number give ratings; they are divided by this so every item uses percent.
-- Whether a rating is worth more below 60 is not known (sources disagree), so the level-60 values are used.
S.RATING_PER_PERCENT = { HIT = 10, CRIT = 14, HASTE = 10, EXP = 10, DODGE = 12, PARRY = 15, BLOCK = 5 }

-- Preset weights, from reports/WoW Forever stat weights by spec.md (2026-12-28): WoWSims Forever master
-- (2026-12-27) where it has a preset, else ForeverSim (DoesItDiePlus), Bisbeard, timesaver.gg.
-- Units: the % stats per 1%, DEF per defense point, DPS/ODPS/RDPS per weapon DPS, the rest per point.
-- 1 = AP (melee), AGI (hunters), STA (tanks), SP (casters), HEAL (healers).
-- HIT is its value below the cap (8% melee and ranged, 17% spells, vs level 63 bosses); past it, hit is worth
-- almost nothing, which these flat weights don't know yet. Talents in [brackets] are what the sim assumed.
-- Changed from the report (see CLAUDE.md): Protection Warrior and Bear avoidance on the survival scale,
-- and healer Intellect 0.8 and mana per 5 sec 1.5, the low end of the simulated range.
S.SPECS = {
    WARRIOR = {
        { "Arms", { STR = 2.2, AGI = 1.76, STA = 0.25, AP = 1, HIT = 50, CRIT = 32.5, HASTE = 12.9, EXP = 15.7, ARP = 0.46, DPS = 16.7, ARMOR = 0.01 } },
        { "Fury", { STR = 2.2, AGI = 1.7, STA = 0.25, AP = 1, HIT = 50, CRIT = 31.6, HASTE = 17.6, EXP = 23.5, ARP = 0.39, DPS = 12.6, ODPS = 2.7, ARMOR = 0.01 } },
        -- Pawn Forever's survival scale, not WoWSims' threat blend (dodge 2.1, parry 2.9, block 0)
        { "Protection", { STA = 1, STR = 0.55, AGI = 0.5, AP = 0.235, HIT = 5.2, CRIT = 5.2, HASTE = 2.3, EXP = 17.9, ARP = 0.1,
            DEF = 0.94, DODGE = 8.7, PARRY = 10, BLOCK = 0.67, BLOCKV = 0.78, ARMOR = 0.067, DPS = 1.2 } },
    },
    PALADIN = {
        { "Retribution", { STR = 2.4, AGI = 1.79, INT = 1.11, STA = 0.25, AP = 1, SP = 1.46, HOLY = 1.46, HIT = 67, CRIT = 34.4,
            HASTE = 20.7, EXP = 53, ARP = 0.25, MP5 = 0.03, DPS = 14.25, ARMOR = 0.01 } }, -- [Champion of the Light: INT 0.15 without]
        { "Protection", { STA = 1, STR = 0.2, AGI = 0.25, INT = 0.05, SP = 0.5, HOLY = 0.5, HIT = 10.5, CRIT = 6, DEF = 0.75,
            DODGE = 7.5, PARRY = 7.5, BLOCK = 4, BLOCKV = 0.15, ARMOR = 0.025, DPS = 1.5 } }, -- timesaver, not simulated
        { "Holy", { HEAL = 1, INT = 0.8, SPI = 0.3, MP5 = 1.5, CRIT = 8, STA = 0.25 } },
    },
    HUNTER = {
        { "Ranged", { AGI = 1, INT = 0.81, SPI = 0.21, STA = 0.1, RAP = 0.34, HIT = 13.2, CRIT = 12.2, HASTE = 8.4, ARP = 0.12,
            MP5 = 0.66, RDPS = 3.3, ARMOR = 0.003 } }, -- [Careful Aim 5: INT 0.47 without]
        { "Melee", { AGI = 1, STR = 0.38, INT = 0.69, STA = 0.1, AP = 0.34, RAP = 0.14, HIT = 23.2, CRIT = 15.8, HASTE = 11.4,
            EXP = 18.4, ARP = 0.15, MP5 = 0.22, DPS = 2.28, ODPS = 1.11, RDPS = 0.06, ARMOR = 0.003 } }, -- [Careful Aim 5]
    },
    ROGUE = {
        { "Combat", { AGI = 1.96, STR = 1.1, STA = 0.25, AP = 1, HIT = 24.2, CRIT = 23.8, HASTE = 17.2, EXP = 25.5, ARP = 0.41,
            DPS = 10.6, ODPS = 2.9, ARMOR = 0.01 } },
        { "Assassination", { AGI = 2.06, STR = 1.1, STA = 0.25, AP = 1, HIT = 28, CRIT = 28.3, HASTE = 19.3, EXP = 27.7, ARP = 0.4,
            DPS = 8.4, ODPS = 4.2, ARMOR = 0.01 } },
        { "Subtlety", { AGI = 1.93, STR = 1.1, STA = 0.25, AP = 1, HIT = 21.2, CRIT = 22.8, HASTE = 14.3, EXP = 24.2, ARP = 0.33,
            DPS = 10.5, ODPS = 2.3, ARMOR = 0.01 } },
    },
    SHAMAN = {
        { "Enhancement", { STR = 2.2, AGI = 1.54, INT = 2.21, SPI = 0.28, STA = 0.25, AP = 1, SP = 1.38, FIRE = 0.69, NATURE = 0.69,
            HIT = 77, CRIT = 40.7, HASTE = 25.2, EXP = 50.2, ARP = 0.39, SPEN = 3.09, DPS = 14.4, ARMOR = 0.01 },
            { twoHand = true } }, -- two-handers only, nothing in the off hand. [Mental Dexterity 3: INT about 1.1 without]
        { "Elemental", { SP = 1, NATURE = 0.69, FIRE = 0.31, HIT = 11.8, CRIT = 8.5, HASTE = 12.3, SPEN = 1.81, INT = 0.4, SPI = 0.25,
            MP5 = 1, STA = 0.25, ARMOR = 0.002 } },
        { "Restoration", { HEAL = 1, INT = 0.8, SPI = 0.3, MP5 = 1.5, CRIT = 10, STA = 0.25 } },
    },
    DRUID = {
        { "Cat", { STR = 2.44, AGI = 2.77, INT = 0.21, SPI = 0.09, STA = 0.25, AP = 1, FAP = 1, HIT = 23.5, CRIT = 30.3, HASTE = 8.5,
            EXP = 22.5, ARP = 0.34, MP5 = 0.29, DPS = 8.9, ARMOR = 0.01 } }, -- [Heart of the Wild 5]
        -- dodge on the survival scale like Protection Warrior (WoWSims: 2.41); DEF stays high, Thick Hide turns it into armor
        { "Bear", { STA = 1, STR = 0.41, AGI = 0.4, AP = 0.19, FAP = 0.19, HIT = 6.6, CRIT = 4.35, HASTE = 1.34, EXP = 19.3, ARP = 0.07,
            DEF = 1.68, DODGE = 8.7, ARMOR = 0.18, DPS = 2.63 } }, -- [Heart of the Wild 5, Thick Hide 3]
        { "Balance", { SP = 1, ARCANE = 0.62, NATURE = 0.38, HIT = 11.5, CRIT = 10.1, HASTE = 10, SPEN = 1.94, INT = 0.4, SPI = 0.25,
            MP5 = 1, STA = 0.25, ARMOR = 0.002 } },
        { "Restoration", { HEAL = 1, INT = 0.8, SPI = 1, MP5 = 1.5, CRIT = 10, STA = 0.25 } }, -- [Bloom: SPI 0.4 without]
    },
    MAGE = {
        { "Frost", { SP = 1, FROST = 1, HIT = 16.3, CRIT = 10.2, HASTE = 9.7, SPEN = 2.25, INT = 0.4, SPI = 0.25, MP5 = 1, STA = 0.25,
            RDPS = 2, ARMOR = 0.002 } },
        { "Fire", { SP = 1, FIRE = 0.88, ARCANE = 0.12, HIT = 14.9, CRIT = 14, HASTE = 8.4, SPEN = 2.39, INT = 0.72, SPI = 0.43, MP5 = 1,
            STA = 0.25, RDPS = 2, ARMOR = 0.002 } },
        { "Arcane", { SP = 1, ARCANE = 0.89, FIRE = 0.11, HIT = 15.5, CRIT = 9.7, HASTE = 7.3, SPEN = 2.66, INT = 0.9, SPI = 0.25, MP5 = 1,
            STA = 0.25, RDPS = 2, ARMOR = 0.002 } },
    },
    PRIEST = {
        { "Shadow", { SP = 1, SHADOW = 1, HIT = 12, CRIT = 13.9, SPEN = 2.49, INT = 0.45, SPI = 0.4, MP5 = 1, STA = 0.25, RDPS = 3,
            ARMOR = 0.002 } },
        { "Holy", { HEAL = 1, INT = 0.8, SPI = 0.4, MP5 = 1.5, CRIT = 6, HASTE = 4.8, STA = 0.25, RDPS = 1 } }, -- [Spiritual Guidance 5]
        { "Discipline", { HEAL = 1, INT = 0.8, SPI = 0.5, MP5 = 1.5, CRIT = 7, HASTE = 1, STA = 0.25, RDPS = 2 } },
    },
    WARLOCK = {
        { "Affliction", { SP = 1, SHADOW = 1, HIT = 5.9, CRIT = 10.4, HASTE = 4.2, INT = 0.4, SPI = 0.3, MP5 = 1, STA = 0.3, RDPS = 2,
            ARMOR = 0.002 } },
        { "Demonology", { SP = 1, SHADOW = 0.91, FIRE = 0.09, HIT = 13.3, CRIT = 9.8, HASTE = 8.7, SPEN = 1.4, INT = 0.4, SPI = 0.3,
            MP5 = 1, STA = 0.35, RDPS = 2, ARMOR = 0.002 } },
        { "Destruction", { SP = 1, FIRE = 0.65, SHADOW = 0.35, HIT = 10.7, CRIT = 9.8, HASTE = 7.9, SPEN = 1.43, INT = 0.4, SPI = 0.3,
            MP5 = 1, STA = 0.25, RDPS = 2, ARMOR = 0.002 } },
    },
}
-- Saved weights are copies of these presets; when this number changes, saved weights and the chosen spec
-- are reset once, so changed presets reach players.
S.WEIGHTS_VERSION = 3 -- 3: Enhancement lost its off-hand weapon weight

-- The game's stat names -> ours. Two targets when one stat feeds both (spell power).
local MOD = {
    STRENGTH = "STR", AGILITY = "AGI", STAMINA = "STA", INTELLECT = "INT", SPIRIT = "SPI",
    ATTACK_POWER = "AP", MELEE_ATTACK_POWER = "AP", RANGED_ATTACK_POWER = "RAP", FERAL_ATTACK_POWER = "FAP",
    DAMAGE_PER_SECOND = "DPS",
    HIT_RATING = "HIT", HIT_MELEE_RATING = "HIT", HIT_RANGED_RATING = "HIT", HIT_SPELL_RATING = "HIT",
    CRIT_RATING = "CRIT", CRIT_MELEE_RATING = "CRIT", CRIT_RANGED_RATING = "CRIT", CRIT_SPELL_RATING = "CRIT",
    HASTE_RATING = "HASTE", EXPERTISE_RATING = "EXP", ARMOR_PENETRATION_RATING = "ARP",
    SPELL_DAMAGE_DONE = "SP", SPELL_HEALING_DONE = "HEAL", SPELL_POWER = { "SP", "HEAL" },
    POWER_REGEN0 = "MP5", MANA_REGENERATION = "MP5",
    FIRE_DAMAGE_DONE = "FIRE", FROST_DAMAGE_DONE = "FROST", ARCANE_DAMAGE_DONE = "ARCANE",
    SHADOW_DAMAGE_DONE = "SHADOW", NATURE_DAMAGE_DONE = "NATURE", HOLY_DAMAGE_DONE = "HOLY",
    DEFENSE_SKILL_RATING = "DEF", DODGE_RATING = "DODGE", PARRY_RATING = "PARRY",
    BLOCK_RATING = "BLOCK", BLOCK_VALUE = "BLOCKV", SPELL_PENETRATION = "SPEN",
}
local BY_KEY, BY_NAME = { RESISTANCE0_NAME = "ARMOR" }, {}
for mod, stat in pairs(MOD) do
    local key = "ITEM_MOD_" .. mod .. "_SHORT"
    BY_KEY[key] = stat
    if _G[key] then BY_NAME[_G[key]:lower()] = stat end
end
BY_NAME[(RESISTANCE0_NAME or "Armor"):lower()] = "ARMOR"
for name, stat in pairs({
    ["healing spells"] = "HEAL", ["healing"] = "HEAL", ["damage and healing spells"] = { "SP", "HEAL" },
    ["mana every 5 sec"] = "MP5", ["mana per 5 sec"] = "MP5", ["fire spell damage"] = "FIRE", ["frost spell damage"] = "FROST",
    ["arcane spell damage"] = "ARCANE", ["shadow spell damage"] = "SHADOW", ["nature spell damage"] = "NATURE",
    ["holy spell damage"] = "HOLY", ["critical strike rating"] = "CRIT", ["hit rating"] = "HIT", ["haste rating"] = "HASTE",
    ["expertise rating"] = "EXP", ["defense rating"] = "DEF", ["dodge rating"] = "DODGE", ["parry rating"] = "PARRY",
    ["block rating"] = "BLOCK", ["armor penetration rating"] = "ARP",
}) do BY_NAME[name] = stat end

-- A rating in percent, for the stats counted in percent; other stats as they are.
local function toPercent(stat, value)
    local per = type(stat) == "string" and S.RATING_PER_PERCENT[stat]
    return per and value / per or value
end

local function addStat(stats, stat, value)
    if type(stat) == "table" then
        for _, one in ipairs(stat) do stats[one] = (stats[one] or 0) + value end
    else
        stats[stat] = (stats[stat] or 0) + value
    end
end

-- Turns one of the game's text formats, such as "Increases your hit by %s." or "%c%s Strength", into a pattern
-- for the lowercased tooltip line. It captures the number, which may be followed by "%" ("1%"), and the sign.
local function formatPattern(format)
    local p = strtrim(format:lower()):gsub("%.$", "")
    p = p:gsub("%%%%", "\3"):gsub("%%%d%$[sd]", "\1"):gsub("%%%.?%d?[sdf]", "\1"):gsub("%%c", "\2")
    p = p:gsub("[%^%$%(%)%.%[%]%*%+%-%?%%]", "%%%0")
    p = p:gsub("\1", "([%%d%%.]+)%%%%?"):gsub("\2", "([%%+%%-]?)"):gsub("\3", "%%%%")
    return "^" .. p .. "%.?$"
end

-- The signed number a game-format rule finds in a line; nil when the line doesn't match.
local function ruleValue(low, pattern)
    local caps = { low:match(pattern) }
    if caps[1] == nil then return nil end
    local value, sign = nil, 1
    for _, cap in ipairs(caps) do
        if cap == "-" then sign = -1
        elseif not value then value = tonumber((cap:gsub("%.$", ""))) end
    end
    return value and value * sign
end

-- The game's own wording, built from its text strings, so it matches what Forever's tooltips print, in any
-- language. Tried on every line; anchored at the start, so "Set:" and "Use:" lines never match.
local GAME_RULES = {}
local function addGameRule(format, stat)
    if type(format) ~= "string" or not format:find("%", 1, true) then return end
    local pattern = formatPattern(format)
    if pcall(string.match, "", pattern) then GAME_RULES[#GAME_RULES + 1] = { pattern, stat } end
end
addGameRule(SHIELD_BLOCK_TEMPLATE, "BLOCKV") -- "39 Block" on a shield is its block value, not block chance
addGameRule(DPS_TEMPLATE, "DPS")
local mods = {}
for mod in pairs(MOD) do mods[#mods + 1] = mod end
table.sort(mods)
for _, mod in ipairs(mods) do addGameRule(_G["ITEM_MOD_" .. mod], MOD[mod]) end

-- Older English wording, from the spell effects on vanilla-style items. Only tried on "Equip:" lines.
local SENTENCES = {
    { "improves your chance to hit .-by ([%d%.]+)%%", "HIT" }, -- "1.0%"; "with spells" too, as hit is shared
    { "improves your chance to get a critical strike .-by ([%d%.]+)%%", "CRIT" },
    { "increases your attack speed and casting speed by ([%d%.]+)%%", "HASTE" }, -- Forever's own wording
    { "reduces chance to be dodged or parried by ([%d%.]+)%%", "EXP" },
    { "increases your chance to dodge an attack by ([%d%.]+)%%", "DODGE" },
    { "increases your chance to parry an attack by ([%d%.]+)%%", "PARRY" },
    { "increases your chance to block attacks with a shield by ([%d%.]+)%%", "BLOCK" },
    { "increased defense %+(%d+)", "DEF" },
    { "damage and healing done by magical spells and effects by up to (%d+)", { "SP", "HEAL" } },
    { "increases healing done by .-up to (%d+)", "HEAL" },
    { "increases spell power by (%d+)", { "SP", "HEAL" } },
    { "damage done by fire .-up to (%d+)", "FIRE" }, { "damage done by frost .-up to (%d+)", "FROST" },
    { "damage done by arcane .-up to (%d+)", "ARCANE" }, { "damage done by shadow .-up to (%d+)", "SHADOW" },
    { "damage done by nature .-up to (%d+)", "NATURE" }, { "damage done by holy .-up to (%d+)", "HOLY" },
    { "restores (%d+) mana per 5 sec", "MP5" },
    { "^%+?(%d+) attack power in cat", "FAP" }, { "increases attack power by (%d+) in cat", "FAP" },
    { "increases ranged attack power by (%d+)", "RAP" }, { "increases attack power by (%d+)%.?$", "AP" },
    { "block value of your shield by (%d+)", "BLOCKV" },
    { "decreases the magical resistances of your spell targets by (%d+)", "SPEN" },
    { "your spells pierce (%d+) magical resistance", "SPEN" },
}

-- Adds one tooltip line to stats. Returns true when the line is an effect we could not score.
function S.ParseLine(text, stats)
    text = text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("(%d),(%d%d%d)", "%1%2")
    local equip = ITEM_SPELL_TRIGGER_ONEQUIP or "Equip:"
    local isEquip = text:sub(1, #equip) == equip
    if isEquip then text = text:sub(#equip + 1) end
    text = strtrim(text)
    local low = text:lower()
    local percent = low:find("%", 1, true) ~= nil -- "by 1.0%" is a percent, "by 14" or "+14 Crit" a rating
    local function add(stat, value) addStat(stats, stat, percent and value or toPercent(stat, value)) end
    for _, rule in ipairs(GAME_RULES) do
        local value = ruleValue(low, rule[1])
        if value then add(rule[2], value) return false end
    end
    local dps = low:match("([%d%.]+) damage per second")
    if dps then addStat(stats, "DPS", tonumber(dps) or 0) return false end
    local value, name = text:match("^%+?(%d+) (.-)%.?$")
    local stat = name and BY_NAME[name:lower()]
    if stat then add(stat, tonumber(value)) return false end
    if isEquip then
        for _, rule in ipairs(SENTENCES) do
            local n = low:match(rule[1])
            if n then add(rule[2], tonumber(n)) return false end
        end
        return true
    end
    local use, proc = ITEM_SPELL_TRIGGER_ONUSE or "Use:", ITEM_SPELL_TRIGGER_ONPROC or "Chance on hit:"
    return text:sub(1, #use) == use or text:sub(1, #proc) == proc
end

-- Reads an item's stats from its tooltip and from the game's stat table. Both are in the same units (the table's
-- ratings are turned into percent). Percent stats come from the tooltip when it has them, since it shows the
-- value for the player's level; for the rest the higher number wins, as either source may miss a stat.
-- Returns nil while the item is still loading, false when it can't be read or this class can't use it.
function S.ReadItem(link, itemKey)
    local data
    if link then
        data = C_TooltipInfo.GetHyperlink(link)
    else
        data = C_TooltipInfo.GetItemKey(itemKey.itemID, itemKey.itemLevel or 0, itemKey.itemSuffix or 0)
    end
    if not data or not data.lines or #data.lines < 2 then return nil end
    local stats, special = {}, false
    local classes = ITEM_CLASSES_ALLOWED and ITEM_CLASSES_ALLOWED:gsub("%%s", "")
    for _, line in ipairs(data.lines) do
        local text = line.leftText
        if text and text ~= "" then
            if text == RETRIEVING_ITEM_INFO then return nil end
            if ITEM_RANDOM_ENCHANT and text:find(ITEM_RANDOM_ENCHANT, 1, true) then return false, "suffix" end
            if classes and text:sub(1, #classes) == classes and not text:find((UnitClass("player")), 1, true) then
                return false, "class"
            end
            if S.ParseLine(text, stats) then special = true end
        end
    end
    local official = link and C_Item.GetItemStats(link)
    if official then
        local fromGame = {}
        for key, value in pairs(official) do
            local stat = BY_KEY[key]
            for _, one in ipairs(type(stat) == "table" and stat or { stat }) do
                fromGame[one] = math.max(fromGame[one] or 0, toPercent(one, value))
            end
        end
        for stat, value in pairs(fromGame) do
            if not (S.RATING_PER_PERCENT[stat] and stats[stat]) then stats[stat] = math.max(stats[stat] or 0, value) end
        end
    end
    if not link and (itemKey.itemSuffix or 0) ~= 0 then
        local any = false
        for stat in pairs(stats) do if stat ~= "ARMOR" and stat ~= "DPS" then any = true end end
        if not any then return false, "suffix" end
    end
    return stats, special
end

---------------------------------------------------------------------------
-- Scoring
---------------------------------------------------------------------------
function S.Weights()
    local db, spec = S.db, S.db.spec
    db.weights[spec] = db.weights[spec] or CopyTable(S.SPECS[S.class][spec][2])
    return db.weights[spec]
end

function S.ResetWeights()
    S.db.weights[S.db.spec] = nil
end

function S.Score(stats, slotKey)
    local weights, total = S.Weights(), 0
    for stat, value in pairs(stats) do
        local weight = weights[stat] or 0
        if stat == "DPS" and slotKey == "RANGED" then weight = weights.RDPS or 0 end
        if stat == "DPS" and slotKey == "OFFHAND" then weight = weights.ODPS or 0 end
        total = total + value * weight
    end
    return total
end

-- Removes the enchant, so enchanted gear is compared fairly with unenchanted auctions.
function S.StripEnchant(link)
    return (link:gsub("(item:%d+):%d+", "%1:", 1))
end

-- Reads worn gear: S.worn[slotId] = { link, loc, stats }
function S.ReadWorn()
    S.worn, S.wornIncomplete = {}, false
    for _, slot in ipairs(S.SLOTS) do
        for _, id in ipairs(slot.ids) do
            local link = GetInventoryItemLink("player", id)
            if link then
                local stats = S.ReadItem(S.StripEnchant(link))
                if not stats then S.wornIncomplete = true end
                local _, _, _, loc = C_Item.GetItemInfoInstant(link)
                S.worn[id] = { link = link, loc = loc, stats = stats }
            end
        end
    end
end

-- Score of what an item would replace. nil = can't be compared.
function S.Baseline(slotKey, loc)
    local function worn(id, key)
        local item = S.worn[id]
        if not item then return 0 end
        return item.stats and S.Score(item.stats, key)
    end
    local ids = S.SLOT[slotKey].ids
    if slotKey == "MAINHAND" then
        local main = worn(16, "MAINHAND")
        if loc == "INVTYPE_2HWEAPON" then
            local off = worn(17, "OFFHAND")
            return main and off and main + off
        end
        return main
    elseif slotKey == "OFFHAND" then
        if S.worn[16] and S.worn[16].loc == "INVTYPE_2HWEAPON" then return nil end
        return worn(17, "OFFHAND")
    end
    local lowest
    for _, id in ipairs(ids) do
        local score = worn(id, slotKey)
        if not score then return nil end
        if not lowest or score < lowest then lowest = score end
    end
    return lowest
end

---------------------------------------------------------------------------
-- Price: what an item sells to a vendor for, plus what the player will pay on top of that
---------------------------------------------------------------------------
-- Which installed addon gives disenchant values, or nil when none does.
function S.DisenchantSource()
    local atr = Auctionator and Auctionator.API and Auctionator.API.v1
    if atr and atr.GetDisenchantPriceByItemID then return "Auctionator" end
    if TSM_API and TSM_API.GetCustomPriceValue and TSM_API.ToItemString then return "TradeSkillMaster" end
end

-- About what an item's disenchanting materials sell for on the auction house, by that addon's prices.
-- Auctionator first (it prices from your own scans), then TradeSkillMaster's "Destroy" value.
-- nil when no addon knows a value. Errors in the other addons are caught.
function S.DisenchantValue(itemID)
    local atr = Auctionator and Auctionator.API and Auctionator.API.v1
    if atr and atr.GetDisenchantPriceByItemID then
        local ok, value = pcall(atr.GetDisenchantPriceByItemID, "auctionSquire", itemID)
        if ok and type(value) == "number" and value > 0 then return value end
    end
    if TSM_API and TSM_API.GetCustomPriceValue and TSM_API.ToItemString then
        local ok, value = pcall(function()
            return TSM_API.GetCustomPriceValue("Destroy", TSM_API.ToItemString("item:" .. itemID))
        end)
        if ok and type(value) == "number" and value > 0 then return value end
    end
end

-- What an item is worth to you without wearing it: the vendor price, or the disenchant value when that
-- setting is on and the value is higher.
function S.BasePrice(item)
    local base = item.vendor or 0
    if S.db.disenchant and item.de and item.de > base then base = item.de end
    return base
end

-- The most an item may cost to be shown: its base price plus the "above vendor price" setting. nil = no limit.
function S.PriceLimit(item)
    local above = S.db.aboveVendor
    return above and S.BasePrice(item) + above or nil
end

-- Whether this spec would use the item in this slot. A spec marked twoHand (Enhancement) only wields two-handers:
-- no one-handers, and nothing in the off hand.
function S.SpecUses(slotKey, loc)
    local rules = S.SPECS[S.class][S.db.spec][3]
    if not (rules and rules.twoHand) then return true end
    if slotKey == "OFFHAND" then return false end
    return slotKey ~= "MAINHAND" or loc == "INVTYPE_2HWEAPON"
end

-- The best deal in a list of upgrades: the most upgrade % for each copper paid over the item's base price (its
-- vendor price, or its disenchant value with that setting on). Paying no more than the base price counts as 1 copper,
-- so such an item wins unless another one also does and gains more. Upgrades for an empty slot have no %, so they
-- are left out. nil when none qualifies.
function S.BestDeal(list)
    local best, bestRatio
    for _, up in ipairs(list) do
        if up.percent then
            local ratio = up.percent / math.max(up.item.price - S.BasePrice(up.item), 1)
            if not bestRatio or ratio > bestRatio then best, bestRatio = up, ratio end
        end
    end
    return best
end

-- Upgrades for a slot (or the best one per slot when slotKey is nil), using items already found.
function S.Upgrades(slotKey)
    local db, out = S.db, {}
    local low, high = S.LevelRange(UnitLevel("player"), db.band, db.above) -- a narrower range needs no new search
    local function better(a, b)
        if db.sort == "value" and a.value ~= b.value then return a.value > b.value end
        if a.gain ~= b.gain then return a.gain > b.gain end
        return a.item.price < b.item.price
    end
    for _, slot in ipairs(S.SLOTS) do
        if not slotKey or slot.key == slotKey then
            local list = {}
            for _, item in pairs(S.items[slot.key] or {}) do
                local base, limit = S.Baseline(slot.key, item.loc), S.PriceLimit(item)
                if base and (not limit or item.price <= limit) and S.InLevelRange(item, low, high) and S.SpecUses(slot.key, item.loc) then
                    local gain = S.Score(item.stats, slot.key) - base
                    local percent = base > 0 and gain / base * 100 or nil
                    if gain > 0 and (not percent or percent >= db.minGain) then
                        list[#list + 1] = { item = item, slot = slot, gain = gain, percent = percent, value = gain / math.max(item.price, 100) }
                    end
                end
            end
            table.sort(list, better)
            for i = 1, slotKey and #list or math.min(1, #list) do out[#out + 1] = list[i] end
        end
    end
    if not slotKey then table.sort(out, better) end
    return out
end

---------------------------------------------------------------------------
-- Settings
---------------------------------------------------------------------------
function S.Load()
    auctionSquireDB = auctionSquireDB or {}
    local db = auctionSquireDB
    db.weights = db.weights or {}
    if db.weightsVersion ~= S.WEIGHTS_VERSION then -- the presets or the spec list changed
        db.weights, db.spec, db.weightsVersion = {}, 1, S.WEIGHTS_VERSION
    end
    db.spec = db.spec or 1
    db.band = db.band or 10 -- levels below yours
    db.above = db.above or 0 -- levels above yours
    if db.aboveVendor == nil then db.aboveVendor = 5000 end -- copper on top of the base price, false = no limit
    if db.enchantMax == nil then db.enchantMax = 100000 end -- an enchant's materials may cost this much (copper), false = any
    if db.disenchant == nil then db.disenchant = false end -- base price may be the disenchant value
    db.minGain = db.minGain or 5
    db.sort = db.sort or "gain"
    if db.whites == nil then db.whites = false end
    S.db, S.items = db, {}
    S.class = select(2, UnitClass("player"))
    if not S.SPECS[S.class][db.spec] then db.spec = 1 end
end
