-- The Squire tab in the auction house, laid out like the character window: your gear on a paper doll around your
-- character, each slot marked with its best upgrade, the list of upgrades beside it, and views for stat weights and
-- settings.
local ADDON, S = ...

local LEFT_W = 370 -- the paper doll pane; the upgrade list takes the rest of the auction house's width
local TITLE_H = 22 -- the auction house's title bar (its name, close button): our panel's background starts below it
local ROWS, ROW_H = 9, 38
local TABS = { "Upgrades", "Enchants", "Stat weights", "Settings" }
local ENCHANTS, WEIGHTS, SETTINGS = 2, 3, 4 -- view numbers
local win, ahTab, model, rows, dollSlots, specButtons, pages, pageBoxes = nil, nil, nil, {}, {}, {}, {}, {}
local selected, offset, tab = nil, 0, 1
local enchSlot, enchOffset, enchRows = nil, 0, {} -- Enchants view: the inventory slot listed (nil = best per item)

-- The character window's slots: two columns, weapons below. Shirt and tabard are shown but never searched.
local DOLL_LEFT = { "HeadSlot", "NeckSlot", "ShoulderSlot", "BackSlot", "ChestSlot", "ShirtSlot", "TabardSlot", "WristSlot" }
local DOLL_RIGHT = { "HandsSlot", "WaistSlot", "LegsSlot", "FeetSlot", "Finger0Slot", "Finger1Slot", "Trinket0Slot", "Trinket1Slot" }
local DOLL_BOTTOM = { "MainHandSlot", "SecondaryHandSlot", "RangedSlot" }
local KEY_BY_ID = {}
for _, slot in ipairs(S.SLOTS) do for _, id in ipairs(slot.ids) do KEY_BY_ID[id] = slot.key end end

local function label(parent, text, font)
    local fs = parent:CreateFontString(nil, "ARTWORK", font or "GameFontHighlightSmall")
    fs:SetText(text or "")
    fs:SetJustifyH("LEFT")
    return fs
end

local function button(parent, text, width, onClick)
    local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    b:SetSize(width, 22)
    b:SetText(text)
    b:SetScript("OnClick", onClick)
    return b
end

local function tooltip(owner, title, text)
    owner:SetScript("OnEnter", function()
        GameTooltip:SetOwner(owner, "ANCHOR_BOTTOM")
        GameTooltip:SetText(title, 1, 1, 1)
        GameTooltip:AddLine(text, 1, 0.82, 0, true)
        GameTooltip:Show()
    end)
    owner:SetScript("OnLeave", GameTooltip_Hide)
end

-- A texture from the game's own art (an atlas), or a plain dark one if this client lacks that atlas.
local function art(parent, layer, atlas, useSize)
    local t = parent:CreateTexture(nil, layer)
    local found = C_Texture and C_Texture.GetAtlasInfo and C_Texture.GetAtlasInfo(atlas)
    if found then t:SetAtlas(atlas, useSize) else t:SetColorTexture(0, 0, 0, 0.35) end
    return t, found
end

-- The colored frame item buttons get from their quality, from green items up.
local function qualityBorder(parent, icon)
    local border = parent:CreateTexture(nil, "OVERLAY")
    border:SetTexture("Interface\\Common\\WhiteIconFrame")
    border:SetAllPoints(icon)
    return border
end

local function paintBorder(border, quality)
    local color = quality and quality >= 2 and ITEM_QUALITY_COLORS[quality] or nil
    border:SetShown(color ~= nil)
    if color and color.r then border:SetVertexColor(color.r, color.g, color.b) end
end

-- Text box that saves on Enter or when it loses focus. read turns the text into a value (nil = not understood,
-- the old value stays), show turns a value into text.
local function inputBox(parent, width, get, set, read, show)
    local box = CreateFrame("EditBox", nil, parent, "InputBoxTemplate")
    box:SetSize(width, 20)
    box:SetAutoFocus(false)
    box:SetMaxLetters(12)
    box.Load = function() box:SetText(show(get())) box:SetCursorPosition(0) end
    box:SetScript("OnEnterPressed", box.ClearFocus)
    box:SetScript("OnEscapePressed", function() box.Load() box:ClearFocus() end)
    box:SetScript("OnEditFocusLost", function()
        local value = read(box:GetText())
        if value ~= nil and value ~= get() then set(value) S.Refresh() end
        box.Load()
    end)
    return box
end

local function numberBox(parent, width, get, set)
    return inputBox(parent, width, get, set, function(text) return tonumber((text:gsub(",", "."))) end, tostring)
end

-- Gold, silver and copper boxes with their coin icons, like the game's own money fields, and a "No limit" box.
-- get and set use copper; false means no limit. While there is no limit the boxes are greyed out but keep the
-- amount, so unticking "No limit" brings it back.
local COINS = {
    { "gold", 10000, 46, 6, "Interface\\MoneyFrame\\UI-GoldIcon" },
    { "silver", 100, 26, 2, "Interface\\MoneyFrame\\UI-SilverIcon" },
    { "copper", 1, 26, 2, "Interface\\MoneyFrame\\UI-CopperIcon" },
}
local function moneyInput(parent, get, set, tip)
    local money = CreateFrame("Frame", nil, parent)
    money.tip = tip
    money:SetSize(260, 22)
    money.coins = {}
    local function typed()
        local copper = 0
        for _, box in ipairs(money.coins) do copper = copper + (tonumber(box:GetText()) or 0) * box.unit end
        return copper
    end
    local last
    for i, coin in ipairs(COINS) do
        local box = CreateFrame("EditBox", nil, money, "InputBoxTemplate")
        box.coin, box.unit = coin[1], coin[2]
        box:SetSize(coin[3], 20)
        box:SetAutoFocus(false)
        box:SetNumeric(true)
        box:SetMaxLetters(coin[4])
        box:SetJustifyH("RIGHT")
        if last then box:SetPoint("LEFT", last, "RIGHT", 10, 0) else box:SetPoint("LEFT", 6, 0) end
        local icon = money:CreateTexture(nil, "ARTWORK")
        icon:SetTexture(coin[5])
        icon:SetSize(13, 13)
        icon:SetPoint("LEFT", box, "RIGHT", 2, 0)
        box:SetScript("OnEnterPressed", box.ClearFocus)
        box:SetScript("OnEscapePressed", function() money.Load() box:ClearFocus() end)
        box:SetScript("OnTabPressed", function() money.coins[i % #COINS + 1]:SetFocus() end)
        if money.tip then tooltip(box, money.tip[1], money.tip[2]) end
        box:SetScript("OnEditFocusLost", function()
            if get() ~= false and typed() ~= get() then set(typed()) S.Refresh() end
            money.Load()
        end)
        money.coins[i], last = box, icon
    end
    money.any = CreateFrame("CheckButton", nil, money, "UICheckButtonTemplate")
    money.any:SetSize(24, 24)
    money.any:SetPoint("LEFT", last, "RIGHT", 14, 0)
    label(money, "No limit"):SetPoint("LEFT", money.any, "RIGHT", 2, 0)
    if tip then tooltip(money.any, tip[1], tip[2]) end
    money.any:SetScript("OnClick", function()
        set(not money.any:GetChecked() and typed())
        money.Load()
        S.Refresh()
    end)
    function money.Load()
        local value = get()
        if value then money.shown = value end
        local copper = money.shown or 5000
        local parts = { math.floor(copper / 10000), math.floor(copper / 100) % 100, copper % 100 }
        for i, box in ipairs(money.coins) do
            box:SetText(tostring(parts[i]))
            box:SetEnabled(value ~= false)
            local shade = value == false and 0.5 or 1
            box:SetTextColor(shade, shade, shade)
        end
        money.any:SetChecked(value == false)
    end
    function money.HasFocus()
        for _, box in ipairs(money.coins) do if box:HasFocus() then return true end end
        return false
    end
    return money
end

local function gainText(up)
    return up.percent and ("+%.0f%%"):format(up.percent) or "empty slot"
end

-- The worn slot an upgrade would replace: for rings and trinkets, the weaker of the two (an empty one first).
local function replacedId(slot)
    local id, low
    for _, each in ipairs(slot.ids) do
        local item = S.worn and S.worn[each]
        local score = not item and 0 or item.stats and S.Score(item.stats, slot.key) or math.huge
        if not low or score < low then id, low = each, score end
    end
    return id
end

---------------------------------------------------------------------------
-- Paper doll
---------------------------------------------------------------------------
local function paintSlot(b, best)
    local texture = GetInventoryItemTexture("player", b.id)
    b.icon:SetTexture(texture or b.empty)
    paintBorder(b.border, texture and GetInventoryItemQuality("player", b.id))
    b.up = b.key and best[b.key]
    local marked = b.up ~= nil and replacedId(S.SLOT[b.key]) == b.id
    b.glow:SetShown(marked)
    b.badge:SetText(marked and (b.up.percent and gainText(b.up) or "new") or "")
    b.chosen:SetShown(b.key ~= nil and b.key == selected)
end

local function slotButton(parent, slotName, side)
    local id, empty = GetInventorySlotInfo(slotName)
    local b = CreateFrame("Button", nil, parent)
    b:SetSize(37, 37)
    b.id, b.key, b.empty = id, KEY_BY_ID[id], empty
    local frame, found = art(b, "BACKGROUND", "UI-Character-Info-GearSlot", true) -- the character window's slot frame
    frame:SetPoint("CENTER")
    if not found then frame:SetSize(41, 41) end
    b.icon = b:CreateTexture(nil, "BORDER")
    b.icon:SetAllPoints()
    b.border = qualityBorder(b, b.icon)
    b.glow = b:CreateTexture(nil, "OVERLAY") -- an upgrade for this slot is on the auction house
    b.glow:SetTexture("Interface\\Buttons\\UI-ActionButton-Border")
    b.glow:SetBlendMode("ADD")
    b.glow:SetVertexColor(0.3, 1, 0.3)
    b.glow:SetSize(68, 68)
    b.glow:SetPoint("CENTER")
    b.chosen = b:CreateTexture(nil, "OVERLAY") -- the slot whose upgrades are listed
    b.chosen:SetTexture("Interface\\Buttons\\CheckButtonHilight")
    b.chosen:SetBlendMode("ADD")
    b.chosen:SetAllPoints()
    b:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
    b.badge = b:CreateFontString(nil, "OVERLAY", "NumberFontNormal")
    b.badge:SetTextColor(0.3, 1, 0.3)
    if side == "LEFT" then b.badge:SetPoint("LEFT", b, "RIGHT", 6, 0) -- toward the character
    elseif side == "RIGHT" then b.badge:SetPoint("RIGHT", b, "LEFT", -6, 0)
    else b.badge:SetPoint("BOTTOM", b, "TOP", 0, 5) end
    if not b.key then b.icon:SetDesaturated(true) b:SetAlpha(0.6) end

    b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    b:SetScript("OnClick", function(_, mouse)
        local link = GetInventoryItemLink("player", b.id)
        if link and IsModifiedClick() and HandleModifiedItemClick(link) then return end
        if not b.key then return end
        offset, tab = 0, 1
        if mouse == "RightButton" then
            selected = b.key
            if not S.IsScanning() then S.StartScan(b.key) end
        else
            selected = selected ~= b.key and b.key or nil
        end
        S.Refresh()
    end)
    b:SetScript("OnEnter", function()
        GameTooltip:SetOwner(b, side == "RIGHT" and "ANCHOR_LEFT" or "ANCHOR_RIGHT")
        if not GameTooltip:SetInventoryItem("player", b.id) then
            GameTooltip:SetText(_G[slotName:upper()] or (b.key and S.SLOT[b.key].label) or slotName, 1, 1, 1)
        end
        if not b.key then
            GameTooltip:AddLine("Not searched: this slot has no stats.", 0.6, 0.6, 0.6, true)
        else
            if b.up then
                local color = ITEM_QUALITY_COLORS[b.up.item.quality or 1] or ITEM_QUALITY_COLORS[1]
                GameTooltip:AddLine(" ")
                GameTooltip:AddLine("Best upgrade: " .. color.hex .. b.up.item.name .. "|r", 1, 0.82, 0, true)
                GameTooltip:AddLine(gainText(b.up) .. " for " .. GetMoneyString(b.up.item.price), 0.3, 1, 0.3)
            end
            GameTooltip:AddLine(" ")
            GameTooltip:AddLine("Click to list its upgrades. Right-click to search the auction house for this slot.",
                0.5, 0.8, 1, true)
        end
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", GameTooltip_Hide)
    dollSlots[#dollSlots + 1] = b
    return b
end

-- The race backdrop the character window shows behind the character, in its four pieces.
local function raceBackdrop(stage)
    local _, race = UnitRace("player")
    if not (race and DressUpTexturePath) then return end
    local path = DressUpTexturePath(race)
    local function piece(n, l, r, t, bottom)
        local tex = stage:CreateTexture(nil, "BACKGROUND")
        tex:SetTexture(path .. n)
        tex:SetTexCoord(l, r, t, bottom)
        return tex
    end
    local tl = piece(1, 0.171875, 1, 0.0392, 1)
    tl:SetPoint("TOPLEFT") tl:SetPoint("BOTTOMRIGHT", -79, 129)
    local tr = piece(2, 0, 0.296875, 0.0392, 1)
    tr:SetPoint("TOPLEFT", tl, "TOPRIGHT") tr:SetPoint("BOTTOMRIGHT", 0, 129)
    local bl = piece(3, 0.171875, 1, 0, 0.62)
    bl:SetPoint("TOPLEFT", tl, "BOTTOMLEFT") bl:SetPoint("BOTTOMRIGHT", -79, 0)
    local br = piece(4, 0, 0.296875, 0, 0.62)
    br:SetPoint("TOPLEFT", tl, "BOTTOMRIGHT") br:SetPoint("BOTTOMRIGHT")
    local shade = stage:CreateTexture(nil, "BORDER") -- darker, so the slot labels stand out
    shade:SetAllPoints()
    shade:SetColorTexture(0, 0, 0, 0.45)
end

local function refreshModel()
    if model then model:SetUnit("player") end
end

local function buildDoll(page)
    local doll = CreateFrame("Frame", nil, page)
    doll:SetPoint("TOPLEFT")
    doll:SetPoint("BOTTOMLEFT")
    doll:SetWidth(LEFT_W)
    art(doll, "BACKGROUND", "UI-Character-Info-General-BG"):SetAllPoints()

    local stage = CreateFrame("Frame", nil, doll)
    stage:SetPoint("TOPLEFT", 56, -8)
    stage:SetPoint("BOTTOMRIGHT", -56, 56)
    raceBackdrop(stage)
    local ok, frame = pcall(CreateFrame, "DressUpModel", nil, stage)
    if ok and frame then
        model = frame
        model:SetAllPoints()
        model:EnableMouse(true) -- drag to turn the character around
        model:SetScript("OnMouseDown", function() model.dragX = GetCursorPosition() end)
        model:SetScript("OnMouseUp", function() model.dragX = nil end)
        model:SetScript("OnUpdate", function()
            if not model.dragX then return end
            local x = GetCursorPosition()
            model.facing = (model.facing or 0) + (x - model.dragX) * 0.015
            model.dragX = x
            model:SetFacing(model.facing)
        end)
    end

    -- Slots go on a layer above the character, so their gain labels, which reach over it, stay visible.
    -- It takes no mouse clicks itself, so dragging the character still turns it.
    local front = CreateFrame("Frame", nil, doll)
    front:SetAllPoints()
    front:SetFrameLevel(stage:GetFrameLevel() + 10)
    for i, name in ipairs(DOLL_LEFT) do slotButton(front, name, "LEFT"):SetPoint("TOPLEFT", 12, -10 - (i - 1) * 43) end
    for i, name in ipairs(DOLL_RIGHT) do slotButton(front, name, "RIGHT"):SetPoint("TOPRIGHT", -12, -10 - (i - 1) * 43) end
    for i, name in ipairs(DOLL_BOTTOM) do slotButton(front, name, "BOTTOM"):SetPoint("BOTTOM", (i - 2) * 43, 12) end
    return doll
end

---------------------------------------------------------------------------
-- Upgrade list
---------------------------------------------------------------------------
-- deal: this row is the list's best deal (S.BestDeal)
local DEAL_ICON = "|TInterface\\TargetingFrame\\UI-RaidTargetingIcon_1:12|t"
local function paintRow(row, up, deal)
    row.up, row.deal = up, deal
    row:SetShown(up ~= nil)
    if not up then return end
    row.dealTint:SetShown(deal)
    local item = up.item
    local color = ITEM_QUALITY_COLORS[item.quality or 1] or ITEM_QUALITY_COLORS[1]
    row.icon:SetTexture(item.icon)
    paintBorder(row.border, item.quality)
    row.name:SetText(color.hex .. item.name .. "|r" .. (item.special and " *" or ""))
    local need = item.minLevel or 0
    row.slot:SetText(up.slot.label .. (need > UnitLevel("player") and (" |cffff8040(level " .. need .. ")|r") or ""))
    row.gain:SetText(gainText(up) .. (deal and ("  " .. DEAL_ICON .. " |cffffd100Best deal|r") or ""))
    row.price:SetText(GetMoneyString(item.price))
end

local function buildRow(list, i)
    local row = CreateFrame("Button", nil, list)
    row:SetHeight(ROW_H - 2)
    row:SetPoint("TOPLEFT", 8, -58 - (i - 1) * ROW_H)
    row:SetPoint("RIGHT", -8, 0)
    if i % 2 == 0 then
        local stripe = row:CreateTexture(nil, "BACKGROUND")
        stripe:SetAllPoints()
        stripe:SetColorTexture(1, 1, 1, 0.04)
    end
    row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
    row.icon = row:CreateTexture(nil, "ARTWORK")
    row.icon:SetSize(30, 30)
    row.icon:SetPoint("LEFT", 3, 0)
    row.border = qualityBorder(row, row.icon)
    row.name = label(row, "", "GameFontHighlight")
    row.name:SetPoint("TOPLEFT", 40, -4)
    row.name:SetPoint("RIGHT", -4, 0)
    row.name:SetWordWrap(false)
    row.slot = label(row, "", "GameFontNormalSmall")
    row.slot:SetPoint("BOTTOMLEFT", 40, 5)
    row.gain = label(row, "", "GameFontGreenSmall")
    row.gain:SetPoint("LEFT", row.slot, "RIGHT", 6, 0)
    row.price = label(row)
    row.price:SetPoint("BOTTOMRIGHT", -4, 5)
    row.price:SetJustifyH("RIGHT")
    row.dealTint = row:CreateTexture(nil, "BACKGROUND", nil, 1) -- a gold glow behind the best deal
    row.dealTint:SetAllPoints()
    row.dealTint:SetColorTexture(1, 0.82, 0, 0.12)
    row.dealTint:Hide()
    row:SetScript("OnEnter", function()
        local item = row.up.item
        GameTooltip:SetOwner(row, "ANCHOR_RIGHT")
        if item.link then GameTooltip:SetHyperlink(item.link)
        else GameTooltip:SetItemKey(item.key.itemID, item.key.itemLevel or 0, item.key.itemSuffix or 0) end
        GameTooltip:AddLine((item.vendor or 0) > 0 and "Vendor price: " .. GetMoneyString(item.vendor) or "Can't be sold to a vendor.", 1, 1, 1)
        if item.de then GameTooltip:AddLine("Disenchant value: about " .. GetMoneyString(item.de), 1, 1, 1) end
        local limit = S.PriceLimit(item)
        if limit then GameTooltip:AddLine("Your price limit for it: " .. GetMoneyString(limit), 1, 1, 1) end
        if item.special then GameTooltip:AddLine("* Has an effect that is not part of the score.", 1, 0.8, 0, true) end
        if row.deal then
            GameTooltip:AddLine(DEAL_ICON .. " Best deal: the most upgrade % for each gold paid over its "
                .. (S.db.disenchant and "vendor or disenchant value" or "vendor price") .. " in this list.", 1, 0.82, 0, true)
        end
        GameTooltip:AddLine("Click to open it in the auction house.", 0.5, 0.8, 1, true)
        GameTooltip:Show()
    end)
    row:SetScript("OnLeave", GameTooltip_Hide)
    row:SetScript("OnClick", function()
        local item = row.up.item
        if item.link and IsModifiedClick() and HandleModifiedItemClick(item.link) then return end
        if not (AuctionHouseFrame and AuctionHouseFrame:IsShown()) then return end
        if C_AuctionHouse.GetItemKeyInfo(item.key) then -- the item page needs this to be loaded
            AuctionHouseFrame:SelectBrowseResult({ itemKey = item.key, minPrice = item.price })
        else
            S.status = "That item is still loading, click it again."
            S.Refresh()
        end
    end)
    rows[i] = row
end

local function buildList(page, doll)
    local list = CreateFrame("Frame", nil, page)
    list:SetPoint("TOPLEFT", doll, "TOPRIGHT")
    list:SetPoint("BOTTOMRIGHT")
    art(list, "BACKGROUND", "UI-Character-Info-Stat-BG"):SetAllPoints()
    local divider, found = art(list, "OVERLAY", "common-framedivider")
    divider:SetPoint("TOPLEFT", -6, 0)
    divider:SetPoint("BOTTOMLEFT", -6, 0)
    divider:SetWidth(found and 11 or 1)
    list:EnableMouseWheel(true)
    list:SetScript("OnMouseWheel", function(_, delta) offset = offset - delta * 3 S.Refresh() end)

    win.listTitle = label(list, "", "GameFontNormal")
    win.listTitle:SetPoint("TOPLEFT", 12, -10)
    win.allSlots = button(list, "All slots", 76, function() selected = nil offset = 0 S.Refresh() end)
    win.allSlots:SetHeight(20)
    win.allSlots:SetPoint("TOPRIGHT", -8, -6)
    win.sort = button(list, "", 116, function()
        S.db.sort = S.db.sort == "gain" and "value" or "gain"
        S.Refresh()
    end)
    win.sort:SetHeight(20)
    win.sort:SetPoint("TOPLEFT", 8, -30)
    tooltip(win.sort, "Sort", "Biggest gain first, or value: the most gain for each gold spent.")
    win.de = button(list, "", 130, function()
        S.db.disenchant = not S.db.disenchant
        S.Refresh()
    end)
    win.de:SetHeight(20)
    win.de:SetPoint("LEFT", win.sort, "RIGHT", 6, 0)
    win.de:SetMotionScriptsWhileDisabled(true) -- the tooltip explains why it is greyed out
    win.de:SetScript("OnEnter", function()
        local source = S.DisenchantSource()
        GameTooltip:SetOwner(win.de, "ANCHOR_BOTTOM")
        GameTooltip:SetText("Disenchant value", 1, 1, 1)
        GameTooltip:AddLine("When on, an item's price limit starts from what its disenchanting materials sell for on "
            .. "the auction house, if that is more than its vendor price. \"Above vendor price\" is added on top.", 1, 0.82, 0, true)
        GameTooltip:AddLine(source and ("Prices from " .. source .. ".") or "Needs Auctionator or TradeSkillMaster.",
            source and 0.5 or 1, source and 0.8 or 0.3, source and 1 or 0.3, true)
        GameTooltip:Show()
    end)
    win.de:SetScript("OnLeave", GameTooltip_Hide)

    for i = 1, ROWS do buildRow(list, i) end
    win.empty = label(list, "", "GameFontDisable")
    win.empty:SetPoint("TOPLEFT", 14, -70)
    win.empty:SetPoint("RIGHT", -14, 0)
    win.more = label(list, "", "GameFontDisableSmall")
    win.more:SetPoint("BOTTOMRIGHT", -10, 6)
end

---------------------------------------------------------------------------
-- Stat weights and settings tabs
---------------------------------------------------------------------------
local function buildWeights(page)
    label(page, "Spec:", "GameFontNormal"):SetPoint("TOPLEFT", 14, -16)
    for i, spec in ipairs(S.SPECS[S.class]) do
        local b = button(page, spec[1], 100, function() S.db.spec = i S.Refresh() end)
        b:SetPoint("TOPLEFT", 56 + (i - 1) * 104, -10)
        b.spec = i
        specButtons[#specButtons + 1] = b
    end
    button(page, "Reset", 80, function() S.ResetWeights() S.Refresh() end):SetPoint("TOPRIGHT", -10, -10)
    local hint = label(page, "Points per 1% for stats marked %, per point for the rest. Hit is valued as if you are "
        .. "under its cap. Upgrades re-rank as soon as you change one.", "GameFontDisableSmall")
    hint:SetPoint("TOPLEFT", 14, -38)
    hint:SetPoint("RIGHT", -14, 0)
    local perColumn = math.ceil(#S.STATS / 3)
    for i, stat in ipairs(S.STATS) do
        local key, col, line = stat[1], math.floor((i - 1) / perColumn), (i - 1) % perColumn
        local x, y = 16 + col * 220, -66 - line * 30
        if line % 2 == 0 and col == 0 then
            local stripe = page:CreateTexture(nil, "BACKGROUND")
            stripe:SetPoint("TOPLEFT", 8, y + 5)
            stripe:SetPoint("RIGHT", -8, 0)
            stripe:SetHeight(30)
            stripe:SetColorTexture(1, 1, 1, 0.03)
        end
        label(page, stat[2], "GameFontHighlight"):SetPoint("TOPLEFT", x, y - 4)
        local box = numberBox(page, 50, function() return S.Weights()[key] or 0 end, function(v) S.Weights()[key] = v end)
        box:SetPoint("TOPLEFT", x + 150, y)
        pageBoxes[WEIGHTS][#pageBoxes[WEIGHTS] + 1] = box
    end
end

local function buildSettings(page)
    local y = -18
    local function setting(text, control, help)
        label(page, text, "GameFontNormal"):SetPoint("TOPLEFT", 20, y)
        control:SetPoint("TOPLEFT", 190, y + 4)
        local fs = label(page, help)
        fs:SetPoint("TOPLEFT", 20, y - 20)
        fs:SetPoint("RIGHT", -30, 0)
        y = y - 72
    end
    local function box(text, control, help)
        control.Load()
        pageBoxes[SETTINGS][#pageBoxes[SETTINGS] + 1] = control
        setting(text, control, help)
    end
    box("Minimum gain %", numberBox(page, 34, function() return S.db.minGain end, function(v) S.db.minGain = math.max(0, v) end),
        "Hides upgrades that raise the slot's score by less than this.")
    local whites = CreateFrame("CheckButton", nil, page, "UICheckButtonTemplate")
    whites:SetSize(24, 24)
    whites:SetChecked(S.db.whites)
    whites:SetScript("OnClick", function(self) S.db.whites = self:GetChecked() and true or false end)
    setting("White items", whites, "Also searches common (white) items. They are left out unless this is on, since they are "
        .. "rarely upgrades after the first levels.")
end

---------------------------------------------------------------------------
-- Enchants
---------------------------------------------------------------------------
local function costText(option)
    if option.cost then return GetMoneyString(option.cost) end
    return ("%d price%s unknown"):format(option.missing, option.missing == 1 and "" or "s")
end

local function paintEnchantRow(row, option)
    row.option = option
    row:SetShown(option ~= nil)
    if not option then return end
    local enchant = option.enchant
    row.icon:SetTexture(GetInventoryItemTexture("player", option.gear.id))
    local note = option.known and "  |cff40ff40(you know it)|r"
        or enchant.item and ("  |cff999999(" .. (enchant.source or "item") .. ")|r") or ""
    row.name:SetText(enchant.name .. (enchant.special and " *" or "") .. note)
    row.slot:SetText(option.gear.slot.label .. ": " .. S.EnchantText(enchant))
    row.gain:SetText(option.gain > 0 and (option.percent and ("+%.0f%%"):format(option.percent) or ("+%.1f"):format(option.gain)) or "")
    row.price:SetText(costText(option))
end

local function buildEnchantRow(page, i)
    local row = CreateFrame("Button", nil, page)
    row:SetHeight(ROW_H - 2)
    row:SetPoint("TOPLEFT", 8, -58 - (i - 1) * ROW_H)
    row:SetPoint("RIGHT", -8, 0)
    if i % 2 == 0 then
        local stripe = row:CreateTexture(nil, "BACKGROUND")
        stripe:SetAllPoints()
        stripe:SetColorTexture(1, 1, 1, 0.04)
    end
    row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
    row.icon = row:CreateTexture(nil, "ARTWORK")
    row.icon:SetSize(30, 30)
    row.icon:SetPoint("LEFT", 3, 0)
    row.name = label(row, "", "GameFontHighlight")
    row.name:SetPoint("TOPLEFT", 40, -4)
    row.name:SetPoint("RIGHT", -160, 0)
    row.name:SetWordWrap(false)
    row.slot = label(row, "", "GameFontNormalSmall")
    row.slot:SetPoint("BOTTOMLEFT", 40, 5)
    row.slot:SetWordWrap(false)
    row.gain = label(row, "", "GameFontGreenSmall")
    row.gain:SetPoint("LEFT", row.slot, "RIGHT", 6, 0)
    row.price = label(row)
    row.price:SetPoint("RIGHT", -6, 0)
    row.price:SetJustifyH("RIGHT")
    row:SetScript("OnEnter", function()
        local option = row.option
        GameTooltip:SetOwner(row, "ANCHOR_RIGHT")
        if option.enchant.item then
            GameTooltip:SetItemByID(option.enchant.item) -- an armor kit, scope and the like: the item's own tooltip
        else
            GameTooltip:SetSpellByID(option.enchant.spell) -- the recipe's own tooltip, when the game knows the spell
        end
        if (GameTooltip:NumLines() or 0) == 0 then GameTooltip:SetText(option.enchant.name, 1, 1, 1) end
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine("Materials:", 1, 0.82, 0)
        for _, mat in ipairs(option.enchant.mats) do
            local name = C_Item.GetItemInfo(mat[1]) or ("item " .. mat[1])
            local price, source = S.MaterialPrice(mat[1])
            GameTooltip:AddDoubleLine(mat[2] .. " x " .. name,
                price and (GetMoneyString(price * mat[2]) .. " (" .. source .. ")") or "no price", 1, 1, 1, 1, 1, 1)
        end
        GameTooltip:AddDoubleLine("Total", costText(option), 1, 0.82, 0, 1, 1, 1)
        GameTooltip:AddLine(option.enchant.item and "Buy it and use it on the item yourself; no profession needed."
            or option.known and "Your character knows this enchant." or "Ask an enchanter who knows it.", 0.5, 0.8, 1, true)
        if option.enchant.special then GameTooltip:AddLine("* Has an effect that is not part of the score.", 1, 0.8, 0, true) end
        if not enchSlot then GameTooltip:AddLine("Click to list every enchant for this item.", 0.5, 0.8, 1, true) end
        GameTooltip:Show()
    end)
    row:SetScript("OnLeave", GameTooltip_Hide)
    row:SetScript("OnClick", function()
        local link = GetInventoryItemLink("player", row.option.gear.id)
        if link and IsModifiedClick() and HandleModifiedItemClick(link) then return end
        enchSlot, enchOffset = row.option.gear.id, 0
        S.Refresh()
    end)
    enchRows[i] = row
end

local function buildEnchants(page)
    art(page, "BACKGROUND", "UI-Character-Info-Stat-BG"):SetAllPoints()
    page:EnableMouseWheel(true)
    page:SetScript("OnMouseWheel", function(_, delta) enchOffset = enchOffset - delta * 3 S.Refresh() end)
    win.enchTitle = label(page, "", "GameFontNormal")
    win.enchTitle:SetPoint("TOPLEFT", 12, -12)
    win.enchAll = button(page, "All items", 80, function() enchSlot, enchOffset = nil, 0 S.Refresh() end)
    win.enchAll:SetHeight(20)
    win.enchAll:SetPoint("LEFT", win.enchTitle, "RIGHT", 10, 0)
    win.enchMoney = moneyInput(page, function() return S.db.enchantMax end, function(v) S.db.enchantMax = v end,
        { "Max cost", "Shows enchants whose materials cost at most this much in all. Tick No limit to show them at any "
        .. "price. Prices come from Check prices, then Auctionator or TradeSkillMaster." })
    win.enchMoney:SetPoint("TOPRIGHT", -10, -12)
    label(win.enchMoney, "Max cost of materials:", "GameFontNormalSmall"):SetPoint("BOTTOMLEFT", win.enchMoney, "TOPLEFT", 6, 1)
    win.enchMoney.Load()
    local hint = label(page, "Your worn gear without an enchant, and the enchants your spec values most for it. "
        .. "Cost is the materials; anyone who knows the enchant can put it on. Armor kits, scopes and the like "
        .. "you use yourself.", "GameFontDisableSmall")
    hint:SetPoint("TOPLEFT", 12, -36)
    hint:SetPoint("RIGHT", win.enchMoney, "LEFT", -12, 0)
    for i = 1, ROWS do buildEnchantRow(page, i) end
    win.enchEmpty = label(page, "", "GameFontDisable")
    win.enchEmpty:SetPoint("TOPLEFT", 14, -70)
    win.enchEmpty:SetPoint("RIGHT", -14, 0)
    win.enchMore = label(page, "", "GameFontDisableSmall")
    win.enchMore:SetPoint("BOTTOMRIGHT", -10, 6)
end

local function paintEnchants()
    if not win.enchMoney.HasFocus() then win.enchMoney.Load() end
    local scanning = S.IsScanning()
    local list = scanning and {} or S.EnchantOptions(enchSlot)
    local name = enchSlot and S.SLOT[S.worn and S.worn[enchSlot] and S.LOC_SLOT[S.worn[enchSlot].loc or ""] or ""]
    win.enchTitle:SetText(enchSlot and ((name and name.label or "Item") .. " enchants") or "Best enchant per item")
    win.enchAll:SetShown(enchSlot ~= nil)
    enchOffset = math.max(0, math.min(enchOffset, #list - ROWS))
    for i = 1, ROWS do paintEnchantRow(enchRows[i], list[i + enchOffset]) end
    win.enchEmpty:SetShown(#list == 0 and not scanning)
    win.enchEmpty:SetText(#S.UnenchantedGear() == 0 and "Every item that can have an enchant has one."
        or "No enchant within your max cost that your spec values. Raise the max cost, or Check prices if materials have no price.")
    win.enchMore:SetText(#list > ROWS and ("%d-%d of %d, scroll for more"):format(enchOffset + 1, enchOffset + ROWS, #list) or "")
end

---------------------------------------------------------------------------
-- Window
---------------------------------------------------------------------------
function S.Refresh()
    if not win or not win:IsShown() then return end
    if S.wornIncomplete or not S.worn then S.ReadWorn() end
    local level = UnitLevel("player")
    local low, high = S.LevelRange(level, S.db.band, S.db.above)
    local names = {}
    for _, sub in ipairs(S.ArmorTypes(S.class, level)) do
        names[#names + 1] = (C_Item.GetItemSubClassInfo(Enum.ItemClass.Armor, sub))
    end
    win.who:SetText(("Level %d %s"):format(level, (UnitClass("player"))))
    win.low:SetText(tostring(low))
    win.high:SetText(tostring(high))
    win.high:SetTextColor(1, high > level and 0.5 or 1, high > level and 0.25 or 1) -- orange: above your level
    win.lowMinus:SetEnabled(low > 1)
    win.lowPlus:SetEnabled(low < high)
    win.highMinus:SetEnabled(high > low)
    win.highPlus:SetEnabled(high < S.MAX_LEVEL)
    win.range:SetText(table.concat(names, ", "))
    win.status:SetText(S.status or (tab == ENCHANTS and "Check prices looks up every material on the auction house."
        or "Right-click a slot to search it, or search every slot at once."))
    win.scan:SetText(S.IsScanning() and "Stop" or tab == ENCHANTS and "Check prices"
        or selected and ("Scan " .. S.SLOT[selected].label) or "Scan all slots")
    win.sort:SetText(S.db.sort == "value" and "Sort: value" or "Sort: gain")
    win.de:SetText(S.db.disenchant and "Disenchant: on" or "Disenchant: off")
    win.de:SetEnabled(S.DisenchantSource() ~= nil)
    for i, page in ipairs(pages) do page:SetShown(i == tab) end
    for i, b in ipairs(win.views) do b:SetEnabled(i ~= tab) end -- the view shown is the greyed-out one, like the spec buttons
    for _, b in ipairs(specButtons) do b:SetEnabled(b.spec ~= S.db.spec) end -- the chosen spec is greyed out
    for _, box in ipairs(pageBoxes[tab] or {}) do if not box:HasFocus() then box.Load() end end
    win.money:SetShown(tab == 1)
    if tab == 1 and not win.money.HasFocus() then win.money.Load() end
    if tab == ENCHANTS then return paintEnchants() end
    if tab ~= 1 then return end

    local scanning = S.IsScanning()
    local all, best = scanning and {} or S.Upgrades(), {}
    for _, up in ipairs(all) do best[up.slot.key] = up end
    for _, b in ipairs(dollSlots) do paintSlot(b, best) end
    local list = selected and not scanning and S.Upgrades(selected) or all
    win.listTitle:SetText(selected and (S.SLOT[selected].label .. " upgrades") or "Best upgrade per slot")
    win.allSlots:SetShown(selected ~= nil)
    offset = math.max(0, math.min(offset, #list - ROWS))
    local deal = S.BestDeal(list)
    for i = 1, ROWS do paintRow(rows[i], list[i + offset], list[i + offset] ~= nil and list[i + offset] == deal) end
    win.empty:SetShown(#list == 0 and not scanning)
    win.empty:SetText(next(S.items) == nil and "Nothing searched yet. Press Scan all slots, or right-click a slot."
        or "No upgrades found here with these settings.")
    win.more:SetText(#list > ROWS and ("%d-%d of %d, scroll for more"):format(offset + 1, offset + ROWS, #list) or "")
end

-- The panel covers the auction house below its title bar, down to the strip with your gold, the same area
-- Blizzard's own views use.
local function build()
    win = CreateFrame("Frame", "auctionSquireFrame", AuctionHouseFrame)
    win:SetPoint("TOPLEFT", AuctionHouseFrame, "TOPLEFT", 4, 0)
    win:SetPoint("BOTTOMRIGHT", AuctionHouseFrame, "BOTTOMRIGHT", -4, 27)
    win:SetFrameLevel(AuctionHouseFrame:GetFrameLevel() + 10)
    win:EnableMouse(true) -- clicks don't fall through to Blizzard's view underneath
    win:SetHitRectInsets(0, 0, TITLE_H, 0) -- ...but the title bar is still the auction house's, to drag or close it
    local bg = win:CreateTexture(nil, "BACKGROUND", nil, -8)
    bg:SetPoint("TOPLEFT", 0, -TITLE_H)
    bg:SetPoint("BOTTOMRIGHT")
    bg:SetColorTexture(0.05, 0.05, 0.05, 1)

    -- Beside the auction house's portrait: who is searching, and for what
    win.who = label(win, "", "GameFontNormal")
    win.who:SetPoint("TOPLEFT", 64, -27)
    -- Item levels: [-] 50 [+] to [-] 60 [+], then the armor types searched. Shift-click moves 5 levels.
    local levels = label(win, "Item levels", "GameFontNormalSmall")
    levels:SetPoint("TOPLEFT", 64, -47)
    local function stepper(anchor, gap, which)
        local function step(sign)
            return function()
                local low, high = S.LevelRange(UnitLevel("player"), S.db.band, S.db.above)
                local by = sign * (IsShiftKeyDown() and 5 or 1)
                if which == "low" then S.SetLevelRange(low + by, high) else S.SetLevelRange(low, high + by) end
                S.Refresh()
            end
        end
        local minus = button(win, "-", 20, step(-1))
        minus:SetHeight(18)
        minus:SetPoint("LEFT", anchor, "RIGHT", gap, 0)
        local value = label(win, "", "GameFontHighlight")
        value:SetWidth(22)
        value:SetJustifyH("CENTER")
        value:SetPoint("LEFT", minus, "RIGHT", 1, 0)
        local plus = button(win, "+", 20, step(1))
        plus:SetHeight(18)
        plus:SetPoint("LEFT", value, "RIGHT", 1, 0)
        local what = which == "low" and "lowest" or "highest"
        for _, b in ipairs({ minus, plus }) do
            tooltip(b, "Item levels", "The " .. what .. " required level searched and shown. Shift-click for 5 levels. "
                .. "Raising the range above your level lists gear to grow into; lowering it needs a new search to find more.")
        end
        return minus, value, plus
    end
    win.lowMinus, win.low, win.lowPlus = stepper(levels, 6, "low")
    local to = label(win, "to")
    to:SetPoint("LEFT", win.lowPlus, "RIGHT", 5, 0)
    win.highMinus, win.high, win.highPlus = stepper(to, 5, "high")
    win.range = label(win)
    win.range:SetPoint("LEFT", win.highPlus, "RIGHT", 8, 0)

    -- Top right, above the upgrade list: how much over an item's vendor price you will pay. Upgrades view only.
    win.money = moneyInput(win, function() return S.db.aboveVendor end, function(v) S.db.aboveVendor = v end,
        { "Above vendor price", "Shows items that cost at most their vendor sell price plus this much. With 50 "
        .. "silver, an item that sells to a vendor for 1 gold is shown if it costs up to 1 gold 50 silver. With "
        .. "Disenchant on, the disenchant value is used instead when it is higher. Tick No limit to show items at any price." })
    win.money:SetPoint("TOPRIGHT", -10, -36)
    label(win.money, "Above vendor price:", "GameFontNormalSmall"):SetPoint("BOTTOMLEFT", win.money, "TOPLEFT", 6, 1)
    win.money.Load()
    -- The text on the left stops before the money boxes; a long list of armor types is cut short with "..."
    win.range:SetPoint("RIGHT", win.money, "LEFT", -12, 0)
    win.range:SetWordWrap(false)

    -- After "Level 60 Shaman": one button per spec, which picks the stat weights upgrades are scored with. The same
    -- buttons are on the Stat weights view; both show the chosen spec greyed out.
    local last = win.who
    for i, spec in ipairs(S.SPECS[S.class]) do
        local b = button(win, spec[1], math.max(48, 16 + 7 * #spec[1]), function() S.db.spec = i S.Refresh() end)
        b:SetHeight(18)
        b:SetPoint("LEFT", last, "RIGHT", last == win.who and 10 or 2, 0)
        b:SetMotionScriptsWhileDisabled(true)
        tooltip(b, spec[1], "Scores upgrades with this spec's stat weights. Change the weights under Stat weights.")
        b.spec = i
        specButtons[#specButtons + 1] = b
        last = b
    end

    -- Pages fill the middle of the panel; one shows at a time
    for i in ipairs(TABS) do
        local page = CreateFrame("Frame", nil, win)
        page:SetPoint("TOPLEFT", 4, -60)
        page:SetPoint("BOTTOMRIGHT", -6, 26)
        pages[i], pageBoxes[i] = page, {}
    end
    buildList(pages[1], buildDoll(pages[1]))
    buildEnchants(pages[ENCHANTS])
    buildWeights(pages[WEIGHTS])
    buildSettings(pages[SETTINGS])

    -- Bottom bar: the scan button and status on the left, the three views on the right. The views are buttons, not
    -- tabs under the frame, since the auction house's own tabs hang there.
    win.scan = button(win, "", 140, function()
        if S.IsScanning() then S.StopScan()
        elseif tab == ENCHANTS then S.CheckMaterialPrices()
        else S.StartScan(selected) end
    end)
    win.scan:SetPoint("BOTTOMLEFT", 4, 3)
    win.views = {}
    local widths = { 84, 76, 100, 76 }
    for i = #TABS, 1, -1 do
        local b = button(win, TABS[i], widths[i], function()
            tab = i
            if SOUNDKIT then PlaySound(SOUNDKIT.IG_CHARACTER_INFO_TAB) end
            S.Refresh()
        end)
        _G["auctionSquireFrameTab" .. i] = b
        if win.views[i + 1] then b:SetPoint("RIGHT", win.views[i + 1], "LEFT", -2, 0) else b:SetPoint("BOTTOMRIGHT", -4, 3) end
        win.views[i] = b
    end
    win.status = label(win)
    win.status:SetPoint("LEFT", win.scan, "RIGHT", 10, 0)
    win.status:SetPoint("RIGHT", win.views[1], "LEFT", -10, 0)
    win.status:SetWordWrap(false)

    win:SetScript("OnShow", function()
        refreshModel()
        S.ReadWorn()
        S.Refresh()
    end)
    win:Hide()
end

---------------------------------------------------------------------------
-- The tab in the auction house
---------------------------------------------------------------------------
-- With LibAHTab loaded (Auctionator and TradeSkillMaster bring it) the Squire tab joins the row it shares with those
-- addons' tabs, so the tabs line up instead of lying on top of each other. Without it we make the tab ourselves, after
-- Blizzard's Buy, Sell and Auctions, and lay the panel over Blizzard's view without ever setting the auction house's
-- display mode (addon code that sets it taints it, see Cheap Upgrades' notes).
local TAB_ID, TAB_TEXT, TAB_TITLE = "auctionSquire", "Squire", "auctionSquire"
local lib -- LibAHTab, when it is loaded

local function safe(fn, ...) if type(fn) == "function" then pcall(fn, ...) end end

-- Blizzard's tab for the view below ours looks selected again, and its title is back. Only their look: nothing
-- Blizzard's code reads.
local function restoreBlizzardTabs()
    local current = PanelTemplates_GetSelectedTab and PanelTemplates_GetSelectedTab(AuctionHouseFrame) or 1
    for i, t in ipairs(AuctionHouseFrame.Tabs or {}) do
        safe(i == current and PanelTemplates_SelectTab or PanelTemplates_DeselectTab, t)
    end
    safe(AuctionHouseFrame.UpdateTitle, AuctionHouseFrame)
end

local function selectTab()
    if lib then return lib:SetSelected(TAB_ID) end
    for _, t in ipairs(AuctionHouseFrame.Tabs or {}) do safe(PanelTemplates_DeselectTab, t) end
    safe(PanelTemplates_SelectTab, ahTab)
    safe(AuctionHouseFrame.SetTitle, AuctionHouseFrame, TAB_TITLE)
    win:Show()
end

-- The panel goes away when the auction house switches to one of its own views: a click on Buy, Sell or Auctions, or
-- an item opened from our list.
local function leaveTab()
    local wasShown = win:IsShown()
    win:Hide()
    safe(PanelTemplates_DeselectTab, ahTab)
    if wasShown and not lib then restoreBlizzardTabs() end
end

local function makeTab()
    lib = LibStub and LibStub("LibAHTab-1-0", true)
    if lib and lib.CreateTab and not (lib.DoesIDExist and lib:DoesIDExist(TAB_ID)) then
        lib:CreateTab(TAB_ID, win, TAB_TEXT, TAB_TITLE) -- hides the panel when Blizzard's views come back
        ahTab = lib:GetButton(TAB_ID)
        return
    end
    lib = nil
    local tabs = AuctionHouseFrame.Tabs or {}
    local last = tabs[#tabs] or AuctionHouseFrameAuctionsTab
    local ok, t = pcall(CreateFrame, "Button", "auctionSquireAHTab", AuctionHouseFrame, "AuctionHouseFrameDisplayModeTabTemplate")
    if not (ok and t) then t = CreateFrame("Button", "auctionSquireAHTab", AuctionHouseFrame, "UIPanelButtonTemplate") t:SetSize(80, 24) end
    t:SetText(TAB_TEXT)
    safe(PanelTemplates_TabResize, t, 20, nil, 70)
    safe(PanelTemplates_DeselectTab, t)
    -- Forever uses the modern tab art, which sits beside its neighbour with a small gap (Cheap Upgrades, in game)
    if last then t:SetPoint("TOPLEFT", last, "TOPRIGHT", 3, 0) else t:SetPoint("TOPLEFT", AuctionHouseFrame, "BOTTOMLEFT", 300, 2) end
    t:SetScript("OnClick", selectTab)
    ahTab = t
    hooksecurefunc(AuctionHouseFrame, "SetDisplayMode", function(_, mode)
        if type(mode) == "table" and #mode > 0 then leaveTab() end
    end)
end

local function attach()
    if win or not AuctionHouseFrame then return end
    build()
    makeTab()
end

-- /squire stats prints what the addon reads from worn gear, to check it against the tooltips.
local function printStats()
    S.ReadWorn()
    for _, slot in ipairs(S.SLOTS) do
        for _, id in ipairs(slot.ids) do
            local item = S.worn[id]
            if item then
                local parts = {}
                for _, stat in ipairs(S.STATS) do
                    local value = item.stats and item.stats[stat[1]]
                    if value and value ~= 0 then parts[#parts + 1] = ("%s %.4g"):format(stat[2], value) end
                end
                print(item.link, item.stats and table.concat(parts, ", ") or "not loaded yet",
                    item.stats and ("= %.1f points"):format(S.Score(item.stats, slot.key)) or "")
            end
        end
    end
end

SLASH_AUCTIONSQUIRE1, SLASH_AUCTIONSQUIRE2 = "/auctionsquire", "/squire"
-- /squire opens the Squire tab; the panel lives in the auction house, so it needs to be open.
SlashCmdList.AUCTIONSQUIRE = function(message)
    if strtrim(message):lower() == "stats" then return printStats() end
    if not (AuctionHouseFrame and AuctionHouseFrame:IsShown()) then
        return print("auctionSquire: open the auction house, then click its Squire tab.")
    end
    attach()
    if not win:IsShown() then selectTab() end
end

local events = CreateFrame("Frame")
events:RegisterEvent("ADDON_LOADED")
events:RegisterEvent("AUCTION_HOUSE_SHOW")
events:RegisterEvent("AUCTION_HOUSE_CLOSED")
events:RegisterEvent("PLAYER_EQUIPMENT_CHANGED")
events:RegisterEvent("PLAYER_LEVEL_UP")
S.events = events
events:SetScript("OnEvent", function(_, event, name)
    if event == "ADDON_LOADED" then
        if name == ADDON then S.Load() end
    elseif event == "AUCTION_HOUSE_SHOW" then
        attach() -- the tab; the auction house opens on Blizzard's Buy view as usual
    elseif event == "AUCTION_HOUSE_CLOSED" then
        if win then leaveTab() end
    elseif win and win:IsShown() then
        if event == "PLAYER_EQUIPMENT_CHANGED" then refreshModel() end
        S.ReadWorn()
        S.Refresh()
    end
end)
