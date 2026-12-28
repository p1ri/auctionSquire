local now, clock = 0, 0
function GetTime() return now end
function debugprofilestop() clock = clock + 0.05 return clock end
tinsert, tremove = table.insert, table.remove
function strtrim(s) return (s:gsub("^%s+",""):gsub("%s+$","")) end
function tContains(t,v) for _,x in ipairs(t) do if x==v then return true end end return false end
function CopyTable(t) local r={} for k,v in pairs(t) do r[k]=type(v)=="table" and CopyTable(v) or v end return r end
function hooksecurefunc(t,n,f) local o=t[n] t[n]=function(...) o(...) f(...) end end
function GetMoneyString(c) return c.."c" end
function IsModifiedClick() return false end
SHIFT=false function IsShiftKeyDown() return SHIFT end
GameTooltip_Hide=function() end SlashCmdList={} UISpecialFrames={}
ITEM_QUALITY_COLORS=setmetatable({},{__index=function() return {hex="|cff00ff00"} end})
FRAMES={}
local function mk(kind)
  local f={kind=kind,shown=true,scripts={},text=""}
  local m={}
  function m:SetScript(n,h) self.scripts[n]=h end
  function m:Show() if not self.shown then self.shown=true if self.scripts.OnShow then self.scripts.OnShow(self) end end end
  function m:Hide() self.shown=false end
  function m:SetShown(b) if b then self:Show() else self:Hide() end end
  function m:IsShown() return self.shown end
  function m:SetText(t) assert(type(t)=="string" or type(t)=="number") self.text=t end
  function m:GetText() return self.text end
  function m:HasFocus() return false end
  function m:SetEnabled(b) self.enabled=b end
  function m:CreateFontString() return mk("fs") end
  function m:CreateTexture() return mk("tex") end
  function m:GetPoint() return "CENTER",nil,"CENTER",0,0 end
  function m:StartMoving() end
  function m:ClearFocus() if self.scripts.OnEditFocusLost then self.scripts.OnEditFocusLost(self) end end
  for _,n in ipairs{"SetSize","SetPoint","SetJustifyH","SetWidth","SetHeight","SetWordWrap","SetFrameStrata","SetClampedToScreen","SetMovable","EnableMouse","RegisterForDrag","StopMovingOrSizing","SetAutoFocus","SetMaxLetters","SetCursorPosition","SetHighlightTexture","SetTexture","EnableMouseWheel","SetNumeric","SetFocus","RegisterEvent","SetOwner","SetHyperlink","SetItemKey","AddLine","SetMotionScriptsWhileDisabled","SetAtlas","SetColorTexture","SetTexCoord","SetBlendMode","SetVertexColor","SetDesaturated","SetAlpha","SetAllPoints","RegisterForClicks","SetTextColor","SetID","SetTitle","SetPortraitToUnit","SetUnit","SetFacing","SetInventoryItem","SetFrameLevel","SetHitRectInsets","AddDoubleLine","SetSpellByID","SetItemByID"} do m[n]=function() end end
  function m:SetTexture(t) self.texture=t end
  function m:GetFrameLevel() return 1 end
  function m:NumLines() return 0 end
  function m:SetChecked(b) self.checked=b and true or false end
  function m:GetChecked() return self.checked end
  setmetatable(f,{__index=m}) FRAMES[#FRAMES+1]=f return f
end
function CreateFrame(kind,name) local f=mk(kind) if name then _G[name]=f end return f end
UIParent=mk("Frame") GameTooltip=mk("Frame") AuctionHouseFrame=mk("Frame")
-- the auction house's own tabs (Buy, Sell, Auctions) and its display mode; opening an item switches to its own view
AuctionHouseFrame.Tabs={mk("BlizzTab"),mk("BlizzTab"),mk("BlizzTab")} AuctionHouseFrame.Tabs[1].selected=true
function AuctionHouseFrame:SetDisplayMode(m) self.mode=m end
function AuctionHouseFrame:SetTitle(t) self.title=t end
function AuctionHouseFrame:UpdateTitle() self.title="Auction House" end
SELECTED=nil function AuctionHouseFrame:SelectBrowseResult(r) SELECTED=r self:SetDisplayMode({"ItemBuyFrame"}) end
function PanelTemplates_SelectTab(t) t.selected=true end
function PanelTemplates_DeselectTab(t) t.selected=false end
function PanelTemplates_GetSelectedTab() return 1 end
function PanelTemplates_TabResize() end
-- LibAHTab as Auctionator and TradeSkillMaster bring it (WITH_LIB), or none
if WITH_LIB then
  local lib={tabs={}}
  function lib:DoesIDExist(id) return self.tabs[id]~=nil end
  function lib:CreateTab(id,frame,text,header)
    if not next(self.tabs) then hooksecurefunc(AuctionHouseFrame,"SetDisplayMode",function(_,m)
      if #m>0 then for _,t in pairs(self.tabs) do t.frameRef:Hide() t.selected=false end end end) end
    local b=CreateFrame("Button","LibAHFrame-1.0-"..id) b:SetText(text) b.frameRef,b.header=frame,header frame:Hide()
    b:SetScript("OnClick",function() self:SetSelected(id) end) self.tabs[id]=b
  end
  function lib:GetButton(id) return self.tabs[id] end
  function lib:SetSelected(id) AuctionHouseFrame:SetDisplayMode({}) local b=self.tabs[id] b.selected=true
    AuctionHouseFrame:SetTitle(b.header) b.frameRef:Show() end
  function LibStub(name) if name=="LibAHTab-1-0" then return lib end end
end
PLAYER={class="SHAMAN",name="Shaman",level=60} WORN={}
function UnitClass() return PLAYER.name,PLAYER.class end
function UnitLevel() return PLAYER.level end
function GetInventoryItemLink(_,id) return WORN[id] end
-- the character window's slot names, the icons worn gear shows, tabs, race and the model backdrop
SLOTIDS={HeadSlot=1,NeckSlot=2,ShoulderSlot=3,ShirtSlot=4,ChestSlot=5,WaistSlot=6,LegsSlot=7,FeetSlot=8,WristSlot=9,HandsSlot=10,
  Finger0Slot=11,Finger1Slot=12,Trinket0Slot=13,Trinket1Slot=14,BackSlot=15,MainHandSlot=16,SecondaryHandSlot=17,RangedSlot=18,TabardSlot=19}
function GetInventorySlotInfo(n) return assert(SLOTIDS[n],n),"empty-"..n end
function GetInventoryItemTexture(_,id) return WORN[id] and "icon"..id end
function GetInventoryItemQuality(_,id) return WORN[id] and 3 end
function GetCursorPosition() return 0,0 end
function UnitRace() return "Orc","Orc" end
function DressUpTexturePath(r) return "Interface\\DressUpFrame\\DressUpBackground-"..r end
C_Texture={GetAtlasInfo=function(a) return a=="UI-Character-Info-GearSlot" and {} or nil end}
function PanelTemplates_SetNumTabs(f,n) f.numTabs=n end
function PanelTemplates_SetTab(f,i) f.selectedTab=i end
-- items: ITEMS[id]={name,loc,min,quality,lines,stats}
ITEMS={} LOADED={} SAMPLE={}
C_Item={}
-- item class and subclass: weapons (class 2) default to a two-handed axe (1), armor (4) to mail (3), shields 6
function C_Item.GetItemInfoInstant(x) local id=tonumber(x) or tonumber(x:match("item:(%d+)")) local i=ITEMS[id]
  local cls=i.cls or (i.loc:find("WEAPON") and 2 or 4) return id,"","",i.loc,1,cls,i.sub or (cls==2 and 1 or i.loc=="INVTYPE_SHIELD" and 6 or 3) end
function C_Item.GetItemInfo(id) local i=ITEMS[id] if not i then return end if i.late and not LOADED[id] then return end return i.name,nil,i.quality or 2,20,i.min,nil,nil,1,i.loc,1,i.sell or 0 end
function C_Item.RequestLoadItemDataByID(id) LOADED[id]=true end
function C_Item.GetItemStats(l) return ITEMS[tonumber(l:match("item:(%d+)"))].stats end
function C_Item.GetItemSubClassInfo(_,s) return ({"Cloth","Leather","Mail","Plate"})[s] end
C_TooltipInfo={}
local function tip(id) local r={{leftText=ITEMS[id].name}} for _,l in ipairs(ITEMS[id].lines or {"x"}) do r[#r+1]={leftText=l} end return {lines=r} end
function C_TooltipInfo.GetHyperlink(l) return tip(tonumber(l:match("item:(%d+)"))) end
function C_TooltipInfo.GetItemKey(id) return tip(id) end
SPEED="Speed" function C_TooltipInfo.GetInventoryItem(_,slot) return {lines={{leftText="x",rightText=slot==16 and "Speed 3.60" or nil}}} end
KNOWN={} function IsPlayerSpell(id) return KNOWN[id]==true end
AH={list={},page=500,loaded=0,log={},ready=true}
C_AuctionHouse={}
function C_AuctionHouse.IsThrottledMessageSystemReady() return AH.ready end
function C_AuctionHouse.SendBrowseQuery(q) AH.q=q AH.log[#AH.log+1]="send" AH.loaded=0 AH.pend="AUCTION_HOUSE_BROWSE_RESULTS_UPDATED" end
-- a price check: one result per material on sale (MATAH[itemID] = its lowest price)
MATAH={} function C_AuctionHouse.SearchForItemKeys(keys) AH.keys=keys AH.log[#AH.log+1]="keys" AH.loaded=0 AH.list={}
  for _,k in ipairs(keys) do if MATAH[k.itemID] then AH.list[#AH.list+1]={itemKey=k,minPrice=MATAH[k.itemID],totalQuantity=5} end end
  AH.pend="AUCTION_HOUSE_BROWSE_RESULTS_UPDATED" end
function C_AuctionHouse.RequestMoreBrowseResults() AH.log[#AH.log+1]="more" AH.pend="AUCTION_HOUSE_BROWSE_RESULTS_ADDED" end
function C_AuctionHouse.HasFullBrowseResults() return AH.loaded>=#AH.list end
function C_AuctionHouse.GetBrowseResults() local r={} for i=1,AH.loaded do r[i]=AH.list[i] end return r end
function C_AuctionHouse.GetItemKeySampleLink(k) return SAMPLE[k.itemID..":"..k.itemSuffix] end
function C_AuctionHouse.GetItemKeyInfo(k) return {itemName=ITEMS[k.itemID].name} end
function FIRE(e,...) for _,f in ipairs(FRAMES) do local h=f.scripts.OnEvent if h then h(f,e,...) end end end
function TICK(n) for _=1,n do now=now+0.02
  if AH.pend and not AH.dead then local e=AH.pend AH.pend=nil if AH.fail then FIRE("AUCTION_HOUSE_BROWSE_FAILURE") else AH.loaded=math.min(#AH.list,AH.loaded+AH.page) FIRE(e) end end
  for _,f in ipairs(FRAMES) do if f.scripts.OnUpdate then f.scripts.OnUpdate(f,0.02) end end end end
