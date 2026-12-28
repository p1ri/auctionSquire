-- Talks to the auction house: one filtered item list, loaded page by page, then read in small slices.
local _, S = ...

local BUDGET_MS = 4      -- reading time per frame, keeps the game smooth
local ANSWER_TIMEOUT = 20
local LOAD_TIMEOUT = 6

local frame = CreateFrame("Frame")
local scan, ownCall
local cache = {} -- item key text -> { stats, special } or false; valid for the whole session
S.scanFrame = frame

local function keyText(key)
    return key.itemID .. ":" .. (key.itemLevel or 0) .. ":" .. (key.itemSuffix or 0)
end

function S.IsScanning() return scan ~= nil end

local function finish(message)
    frame:SetScript("OnUpdate", nil)
    scan = nil
    S.status = message
    if S.Refresh then S.Refresh() end
end

function S.StopScan(message)
    if scan then finish(message or "Stopped.") end
end

local function qualityFilters()
    local F = Enum.AuctionHouseFilter
    local list = { F.UncommonQuality, F.RareQuality, F.EpicQuality, F.LegendaryQuality }
    if S.db.whites then tinsert(list, 1, F.CommonQuality) end
    return list
end

local function send()
    ownCall = true
    if scan.keys then -- a price check: every material in one request
        C_AuctionHouse.SearchForItemKeys(scan.keys, { { sortOrder = Enum.AuctionHouseSortOrder.Price, reverseSort = false } })
    elseif scan.requests == 0 then
        C_AuctionHouse.SendBrowseQuery(scan.query)
    else
        C_AuctionHouse.RequestMoreBrowseResults()
    end
    ownCall = false
    scan.requests = scan.requests + 1
    scan.phase, scan.since = "wait", GetTime()
end

-- A price check's answer: the lowest price of each material on the auction house.
local function readPrices()
    local found = 0
    for _, result in ipairs(C_AuctionHouse.GetBrowseResults()) do
        if (result.minPrice or 0) > 0 and (result.totalQuantity or 0) > 0 then
            S.matPrices[result.itemKey.itemID] = result.minPrice
            found = found + 1
        end
    end
    local text = ("Prices of %d enchanting materials from the auction house."):format(found)
    local absent = #scan.keys - found
    if absent > 0 then text = text .. (" %d not for sale there, priced from your addons if they know them."):format(absent) end
    finish(text)
end

local function startReading(partial)
    scan.fetched = GetTime() - scan.started
    scan.results = C_AuctionHouse.GetBrowseResults()
    scan.phase, scan.index, scan.pending, scan.partial = "read", 1, {}, partial
    scan.kept, scan.unread = 0, 0
    -- Replace old finds only now that new ones have arrived.
    if scan.slot then S.items[scan.slot] = {} else S.items = {} end
end

-- Returns false when the item's data has not reached the client yet.
local function readResult(result)
    local key = result.itemKey
    local _, _, _, loc, icon = C_Item.GetItemInfoInstant(key.itemID)
    local slotKey = S.LOC_SLOT[loc or ""]
    if not slotKey or (scan.slot and slotKey ~= scan.slot) then return true end

    local id = keyText(key)
    local known = cache[id]
    if known == nil then
        local name, _, quality, _, minLevel, _, _, _, _, _, sellPrice = C_Item.GetItemInfo(key.itemID)
        if not name then
            C_Item.RequestLoadItemDataByID(key.itemID)
            return false
        end
        local link = C_AuctionHouse.GetItemKeySampleLink(key)
        if not link and (key.itemSuffix or 0) == 0 then link = "item:" .. key.itemID end
        local stats, note = S.ReadItem(link, key)
        if stats == nil then return false end
        if stats == false then
            if note == "suffix" then scan.unread = scan.unread + 1 return true end -- may work next scan, not cached
            known = false
        else
            local shown = link and link:match("%[(.-)%]") or (C_AuctionHouse.GetItemKeyInfo(key) or {}).itemName or name
            known = { stats = stats, special = note, name = shown, quality = quality, minLevel = minLevel or 0, link = link, icon = icon,
                vendor = sellPrice or 0 }
        end
        cache[id] = known
    end
    if known and known.minLevel <= scan.maxLevel then -- above your level only when the range reaches there
        S.items[slotKey] = S.items[slotKey] or {}
        -- The disenchant value is read on every scan, since the other addon's prices change; it is kept even
        -- while the setting is off, so turning it on needs no new search.
        S.items[slotKey][id] = { key = key, price = result.minPrice, vendor = known.vendor, de = S.DisenchantValue(key.itemID),
            loc = loc, stats = known.stats, minLevel = known.minLevel,
            special = known.special, name = known.name, quality = known.quality, link = known.link, icon = known.icon }
        scan.kept = scan.kept + 1
    end
    return true
end

local function done()
    local text = ("%d items in %d request%s, %.1f s (%.1f s waiting for the auction house)."):format(
        #scan.results, scan.requests, scan.requests == 1 and "" or "s", GetTime() - scan.started, scan.fetched)
    if scan.partial then text = text .. " The list was cut short, try again." end
    local missed = scan.unread + #scan.pending
    if missed > 0 then text = text .. (" %d could not be read."):format(missed) end
    finish(text)
end

local function onUpdate()
    if scan.phase == "send" then
        if C_AuctionHouse.IsThrottledMessageSystemReady() then
            send()
        elseif GetTime() - scan.since > ANSWER_TIMEOUT then
            if scan.keys then return finish("The auction house is busy. Try again in a moment.") end
            if scan.requests > 0 then startReading(true) else finish("The auction house is busy. Try again in a moment.") end
        end
    elseif scan.phase == "wait" then
        if GetTime() - scan.since > ANSWER_TIMEOUT then
            if scan.keys then return finish("The auction house did not answer.") end
            if scan.requests > 1 then startReading(true) else finish("The auction house did not answer.") end
        end
    elseif scan.phase == "read" then
        local start = debugprofilestop()
        while scan.index <= #scan.results do
            local result = scan.results[scan.index]
            scan.index = scan.index + 1
            -- Every priced item is kept: the price limit depends on the vendor price and is applied when
            -- results are shown, so changing it needs no new search.
            if (result.minPrice or 0) > 0 and (result.totalQuantity or 0) > 0 then
                if not readResult(result) then scan.pending[#scan.pending + 1] = result end
            end
            if debugprofilestop() - start > BUDGET_MS then return end
        end
        scan.phase, scan.since, scan.next = "load", GetTime(), 0
    elseif scan.phase == "load" then
        if #scan.pending == 0 or GetTime() - scan.since > LOAD_TIMEOUT then return done() end
        if GetTime() < scan.next then return end
        local start = debugprofilestop()
        scan.cursor = math.min(scan.cursor or #scan.pending, #scan.pending)
        while scan.cursor > 0 do
            if readResult(scan.pending[scan.cursor]) then tremove(scan.pending, scan.cursor) end
            scan.cursor = scan.cursor - 1
            if debugprofilestop() - start > BUDGET_MS then return end
        end
        scan.cursor, scan.next = nil, GetTime() + 0.2
    end
end

-- Looks up the lowest auction house price of every material the unenchanted gear's enchants need, in one
-- request (at most 100 items, more than any gear needs). Shares the scan's state machine and result list.
function S.CheckMaterialPrices()
    if scan then return end
    if not (AuctionHouseFrame and AuctionHouseFrame:IsShown()) then
        S.status = "Open the auction house first."
        if S.Refresh then S.Refresh() end
        return
    end
    local keys = {}
    for _, itemID in ipairs(S.EnchantMaterials()) do
        if #keys < 100 then keys[#keys + 1] = { itemID = itemID, itemLevel = 0, itemSuffix = 0, battlePetSpeciesID = 0 } end
    end
    if #keys == 0 then
        S.status = "Nothing to price: every item that can have an enchant has one."
        if S.Refresh then S.Refresh() end
        return
    end
    scan = { keys = keys, started = GetTime(), since = GetTime(), requests = 0, phase = "send" }
    S.status = ("Checking the prices of %d materials..."):format(#keys)
    frame:SetScript("OnUpdate", onUpdate)
    if C_AuctionHouse.IsThrottledMessageSystemReady() then send() end
    if S.Refresh then S.Refresh() end
end

-- slotKey nil = every slot in one query. Class and level are read fresh each time.
function S.StartScan(slotKey)
    if scan then return end
    if not (AuctionHouseFrame and AuctionHouseFrame:IsShown()) then
        S.status = "Open the auction house first."
        if S.Refresh then S.Refresh() end
        return
    end
    local level = UnitLevel("player")
    local minLevel, maxLevel = S.LevelRange(level, S.db.band, S.db.above)
    S.ReadWorn()
    scan = {
        slot = slotKey, level = level, maxLevel = maxLevel, started = GetTime(), since = GetTime(), requests = 0, phase = "send",
        query = {
            searchString = "", minLevel = minLevel, maxLevel = maxLevel,
            filters = qualityFilters(), itemClassFilters = S.BuildFilters(S.class, level, slotKey),
            sorts = {
                { sortOrder = Enum.AuctionHouseSortOrder.Price, reverseSort = false },
                { sortOrder = Enum.AuctionHouseSortOrder.Name, reverseSort = false },
            },
        },
    }
    S.status = ("Searching level %d-%d gear..."):format(minLevel, maxLevel)
    frame:SetScript("OnUpdate", onUpdate)
    if C_AuctionHouse.IsThrottledMessageSystemReady() then send() end -- right on the click when possible
    if S.Refresh then S.Refresh() end
end

frame:RegisterEvent("AUCTION_HOUSE_BROWSE_RESULTS_UPDATED")
frame:RegisterEvent("AUCTION_HOUSE_BROWSE_RESULTS_ADDED")
frame:RegisterEvent("AUCTION_HOUSE_BROWSE_FAILURE")
frame:RegisterEvent("AUCTION_HOUSE_CLOSED")
frame:SetScript("OnEvent", function(_, event)
    if not scan then return end
    if event == "AUCTION_HOUSE_CLOSED" then return finish("Stopped: the auction house was closed.") end
    if scan.phase ~= "wait" then return end
    if event == "AUCTION_HOUSE_BROWSE_FAILURE" then
        if scan.keys then return finish("The auction house refused the price check.") end
        if scan.requests > 1 then return startReading(true) end
        return finish("The auction house refused the search.")
    end
    if scan.keys then return readPrices() end
    if C_AuctionHouse.HasFullBrowseResults() then return startReading() end
    scan.phase, scan.since = "send", GetTime()
end)

-- A search by the player or another addon replaces our list, so stop instead of mixing the two.
local function foreignSearch()
    if scan and not ownCall and scan.phase ~= "read" and scan.phase ~= "load" then
        finish("Stopped: another search was started.")
    end
end
hooksecurefunc(C_AuctionHouse, "SendBrowseQuery", foreignSearch)
if C_AuctionHouse.SearchForItemKeys then hooksecurefunc(C_AuctionHouse, "SearchForItemKeys", foreignSearch) end
