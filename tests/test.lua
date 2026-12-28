local function eq(a,b,m) if a~=b then error((m or "").." got "..tostring(a).." want "..tostring(b),2) end end
FIRE("ADDON_LOADED","auctionSquire")
local function subs(c,l,s) local t={} for _,f in ipairs(S.BuildFilters(c,l,s)) do t[#t+1]=f.classID.."/"..f.subClassID.."/"..tostring(f.inventoryType) end return table.concat(t," ") end
eq(subs("SHAMAN",60,"HEAD"),"4/3/1 4/2/1 4/1/1","shaman60") eq(subs("PALADIN",30,"HEAD"),"4/3/1 4/2/1 4/1/1","pala30")
eq(subs("PALADIN",40,"HEAD"),"4/4/1 4/3/1 4/2/1 4/1/1") eq(subs("SHAMAN",39,"HEAD"),"4/2/1 4/1/1")
eq(subs("MAGE",60,"CHEST"),"4/1/5 4/1/20")
-- no dual wield for shamans in Forever: their off-hand search is shields and held items only (rogues still get weapons)
assert(not subs("SHAMAN",60,"OFFHAND"):find("^2/") and not subs("SHAMAN",60,"OFFHAND"):find(" 2/")) assert(subs("ROGUE",60,"OFFHAND"):find("2/"))
local a,b=S.LevelRange(30,10) eq(a,20) eq(b,30) a,b=S.LevelRange(30,15,4) eq(a,15) eq(b,34)
a,b=S.LevelRange(5,10,0) eq(a,1) eq(b,5) a,b=S.LevelRange(55,10,10) eq(a,45) eq(b,60) -- within 1 and the level cap
a,b=S.LevelRange(30,-5,2) eq(a,35) eq(b,35) -- never upside down
for c in pairs(S.CLASSES) do for l=1,60 do local n=#S.BuildFilters(c,l) assert(n>0 and n<30) for _,s in ipairs(S.SLOTS) do for _,f in ipairs(S.BuildFilters(c,l,s.key)) do assert(f.classID and f.subClassID) end end end end
for c,specs in pairs(S.SPECS) do for _,sp in ipairs(specs) do for k in pairs(sp[2]) do local ok for _,s in ipairs(S.STATS) do ok=ok or s[1]==k end assert(ok,k) end end end
local function P(x) local t={} local u=S.ParseLine(x,t) return t,u end
eq(P("+12 Strength").STR,12) eq(P("1,234 Armor").ARMOR,1234) eq(P("(24.5 damage per second)").DPS,24.5)
eq(P("Equip: +20 Attack Power.").AP,20) eq(P("Equip: Increases damage and healing done by magical spells and effects by up to 2.").HEAL,2)
eq(P("Equip: Improves your hit rating by 1").HIT,nil)
-- Forever's own wording (its ITEM_MOD_* strings), with "%" or a plain number, and scored (not marked *)
local function F(line,stat,want) local t,u=P(line) eq(t[stat],want,line) eq(u,false,line) end
F("Equip: Increases your critical strike by 1%.","CRIT",1) F("Equip: Increases your hit by 2%.","HIT",2)
F("Equip: Improves melee hit by 1%.","HIT",1) F("Equip: Improves ranged critical strike by 1%.","CRIT",1)
-- a plain number is a rating, counted in percent at level 60: 14 crit = 1%, 3 expertise = 0.3%
F("Equip: Increases your critical strike by 14.","CRIT",1) F("Equip: Increases your haste by 1.5%.","HASTE",1.5)
-- one shared pool: spell hit and crit count as hit and crit
F("Equip: Improves spell critical strike by 1%.","CRIT",1) F("Equip: Improves spell hit by 1%.","HIT",1)
F("Equip: Increases your dodge by 1%.","DODGE",1) F("Equip: Increases your parry by 1%.","PARRY",1)
F("Equip: Increases your shield block by 2%.","BLOCK",2) F("Equip: Increases defense skill by 7.","DEF",7)
F("Equip: Increases your armor piercing by 50.","ARP",50) F("Equip: Increases your expertise by 3.","EXP",0.3)
F("Equip: Increases damage done by magical spells and effects by up to 12.","SP",12)
F("Equip: Increases healing done by magical spells and effects by up to 22.","HEAL",22)
F("Equip: Increases spell power by 9.","SP",9) F("Equip: Increases fire damage done by up to 15.","FIRE",15)
F("Equip: Restores 4 mana per 5 sec.","MP5",4) F("Equip: Increases the block value of your shield by 10.","BLOCKV",10)
F("Equip: Increases attack power by 30 in Cat, Bear, Dire Bear, and Moonkin forms only.","FAP",30)
eq(P("Equip: Increases attack power by 30 in Cat, Bear, Dire Bear, and Moonkin forms only.").AP,nil)
F("Equip: Increases attack power by 28.","AP",28) F("Equip: Increases ranged attack power by 24.","RAP",24)
F("-5 Agility","AGI",-5) F("+1,200 Stamina","STA",1200)
-- a shield's "39 Block" is block value; "+5 Block" is block chance rating, 5 = 1%
F("39 Block","BLOCKV",39) eq(P("39 Block").BLOCK,nil) F("+5 Block","BLOCK",1) F("+28 Critical Strike","CRIT",2)
-- spell penetration, in Forever's wording and the older one
F("Equip: Increases spell piercing by 10.","SPEN",10) F("Equip: Decreases the magical resistances of your spell targets by 10.","SPEN",10)
-- older vanilla wording still works
F("Equip: Improves your chance to hit by 1%.","HIT",1) F("Equip: Improves your chance to get a critical strike by 2%.","CRIT",2)
F("Equip: Improves your chance to hit with spells by 1%.","HIT",1)
F("Equip: Improves your chance to get a critical strike with spells by 1%.","CRIT",1)
-- Forever prints one decimal, and has two lines of its own (haste, expertise)
F("Equip: Improves your chance to get a critical strike by 1.0%.","CRIT",1) F("Equip: Improves your chance to hit by 2.5%.","HIT",2.5)
F("Equip: Increases your attack speed and casting speed by 1.0%.","HASTE",1)
F("Equip: Reduces chance to be Dodged or Parried by 0.5%.","EXP",0.5)
F("Equip: Increases your chance to parry an attack by 1.0%.","PARRY",1)
F("Equip: Increases your chance to dodge an attack by 1%.","DODGE",1) F("Equip: Increased Defense +7.","DEF",7)
F("Equip: +24 Attack Power in Cat, Bear, and Dire Bear forms only.","FAP",24)
F("Equip: Increases damage done by Shadow spells and effects by up to 20.","SHADOW",20)
-- set bonuses and use effects are never counted
eq(next((P("Set: Increases your hit by 1%."))),nil) eq(next((P("Use: Increases attack power by 200 for 20 sec."))),nil)
eq(next((P("(2) Set: Increases your critical strike by 1%."))),nil)
eq(select(2,P("Equip: Does magic.")),true) eq(next((P("Set: +20 Attack Power."))),nil)
-- the game's stat table gives ratings: turned into percent; the tooltip's percent wins when it has one
ITEMS[90]={name="Crit Ring",loc="INVTYPE_FINGER",lines={"+5 Stamina"},stats={ITEM_MOD_CRIT_RATING_SHORT=14,ITEM_MOD_STAMINA_SHORT=5}}
ITEMS[91]={name="Hit Ring",loc="INVTYPE_FINGER",lines={"Equip: Improves your chance to hit by 1.0%."},stats={ITEM_MOD_HIT_RATING_SHORT=12}}
eq(S.ReadItem("|Hitem:90::|h").CRIT,1) eq(S.ReadItem("|Hitem:90::|h").STA,5) eq(S.ReadItem("|Hitem:91::|h").HIT,1)
eq(S.StripEnchant("|Hitem:12:1900:0:5|h"),"|Hitem:12::0:5|h")
-- data
ITEMS[1]={name="Old Helm",loc="INVTYPE_HEAD",min=50,lines={"+10 Strength"},stats={ITEM_MOD_STRENGTH_SHORT=10}}
ITEMS[2]={name="Good Helm",loc="INVTYPE_HEAD",min=55,sell=60,lines={"+20 Strength"},stats={ITEM_MOD_STRENGTH_SHORT=20}}
ITEMS[3]={name="Late Ring",loc="INVTYPE_FINGER",min=52,late=true,lines={"+5 Strength"}}
ITEMS[4]={name="Belt of X",loc="INVTYPE_WAIST",min=52,lines={"<Random additional stats>"}}
ITEMS[5]={name="Too high",loc="INVTYPE_HEAD",min=61,lines={"+90 Strength"}}
ITEMS[6]={name="Big Axe",loc="INVTYPE_2HWEAPON",min=52,lines={"(40.0 damage per second)"}}
ITEMS[7]={name="Shield",loc="INVTYPE_SHIELD",min=52,lines={"2,000 Armor"}}
ITEMS[8]={name="Mage hat",loc="INVTYPE_HEAD",min=52,lines={"+99 Strength","Classes: Mage"}}
ITEMS[9]={name="Belt of X",loc="INVTYPE_WAIST",min=52,lines={"+9 Strength"}}
WORN={[1]="|Hitem:1:55:0|h",[11]="|Hitem:3:0|h"}
local function r(id,p,s) return {itemKey={itemID=id,itemLevel=50,itemSuffix=s or 0},minPrice=p,totalQuantity=1} end
SAMPLE["9:7"]="|cff|Hitem:9::7|h[Belt of the Bear]|h"
AH.list={r(5,1),r(8,2),r(3,50),r(2,100),r(4,110,3),r(9,120,7),r(6,200),r(7,300)}
for i=1,1200 do AH.list[#AH.list+1]=r(1,1000+i) end
-- a disenchant addon, through Auctionator's public API. Good Helm disenchants for 300c
DE={[2]=300} Auctionator={API={v1={GetDisenchantPriceByItemID=function(caller,id) assert(caller=="auctionSquire") return DE[id] end}}}
-- the auction house opens on its own Buy view, with a Squire tab after its own; clicking the tab shows our panel
FIRE("AUCTION_HOUSE_SHOW") assert(not auctionSquireFrame:IsShown())
local TAB=WITH_LIB and _G["LibAHFrame-1.0-auctionSquire"] or auctionSquireAHTab eq(TAB.text,"Squire")
TAB.scripts.OnClick(TAB) assert(auctionSquireFrame:IsShown()) eq(TAB.selected,true) eq(AuctionHouseFrame.title,"auctionSquire")
if not WITH_LIB then eq(AuctionHouseFrame.Tabs[1].selected,false) eq(AuctionHouseFrame.mode,nil) end -- never sets the display mode
-- Blizzard's Buy tab puts it away; Buy looks selected again
AuctionHouseFrame:SetDisplayMode({"BrowseResultsFrame"}) assert(not auctionSquireFrame:IsShown()) eq(TAB.selected,false)
if not WITH_LIB then eq(AuctionHouseFrame.Tabs[1].selected,true) eq(AuctionHouseFrame.title,"Auction House") end
SlashCmdList.AUCTIONSQUIRE("") assert(auctionSquireFrame:IsShown()) eq(TAB.selected,true) -- /squire opens the tab
S.StartScan() eq(#AH.log,1) eq(AH.q.minLevel,50) eq(AH.q.maxLevel,60) TICK(400) assert(not S.IsScanning())
print(S.status) eq(#AH.log,3)
local by={} for _,u in ipairs(S.Upgrades()) do by[u.slot.key]=u print(u.slot.label,u.item.name,u.gain,u.percent,u.item.price) end
eq(by.HEAD.item.name,"Good Helm") eq(by.HEAD.percent,100) eq(by.FINGER.percent,nil) eq(by.WAIST.item.name,"Belt of the Bear") eq(by.MAINHAND.item.name,"Big Axe")
assert(S.status:find("1 could not be read"))
-- weights change rescored without a search
local n=#AH.log S.Weights().STR=0 eq(#S.Upgrades("HEAD"),0) S.ResetWeights() eq(#S.Upgrades("HEAD"),1) eq(#AH.log,n)
-- 2H worn: off hand can't be compared
WORN[16]="|Hitem:6::|h" FIRE("PLAYER_EQUIPMENT_CHANGED") eq(#S.Upgrades("OFFHAND"),0)
-- price limit = vendor price + "above vendor price", applied without a new search. Good Helm: costs 100c, vendor 60c
eq(S.db.aboveVendor,5000) n=#AH.log
S.db.aboveVendor=40 eq(#S.Upgrades("HEAD"),1) S.db.aboveVendor=39 eq(#S.Upgrades("HEAD"),0)
S.db.aboveVendor=false eq(#S.Upgrades("HEAD"),1) eq(#AH.log,n)
-- no vendor price (sells for 0): the allowance alone is the limit. Late Ring costs 50c
S.db.aboveVendor=50 eq(#S.Upgrades("FINGER"),1) S.db.aboveVendor=49 eq(#S.Upgrades("FINGER"),0) S.db.aboveVendor=5000
-- disenchant button: base price = the higher of vendor price and disenchant value, only while it is on
local W=auctionSquireFrame eq(S.DisenchantSource(),"Auctionator") eq(S.items.HEAD["2:50:0"].de,300) eq(S.db.disenchant,false)
eq(W.de.text,"Disenchant: off") eq(W.de.enabled,true) W.de.scripts.OnEnter()
S.db.aboveVendor=39 eq(#S.Upgrades("HEAD"),0) W.de.scripts.OnClick(W.de) eq(S.db.disenchant,true) eq(W.de.text,"Disenchant: on")
eq(#S.Upgrades("HEAD"),1) eq(S.PriceLimit(S.items.HEAD["2:50:0"]),339) eq(#AH.log,n)
eq(S.BasePrice({vendor=60,de=10}),60) eq(S.BasePrice({vendor=60}),60) eq(S.BasePrice({vendor=60,de=300}),300)
W.de.scripts.OnClick(W.de) eq(S.db.disenchant,false) eq(S.BasePrice({vendor=60,de=300}),60) S.db.aboveVendor=5000
-- Auctionator's 0 means "no material prices known"; errors in the other addons are caught
DE[7]=0 eq(S.DisenchantValue(7),nil) eq(S.DisenchantValue(99),nil)
local atr=Auctionator Auctionator={API={v1={GetDisenchantPriceByItemID=function() error("boom") end}}} eq(S.DisenchantValue(2),nil)
-- TradeSkillMaster's "Destroy" value when Auctionator is missing
Auctionator=nil
TSM_API={ToItemString=function(s) return "i:"..s:match("%d+") end,GetCustomPriceValue=function(src,s) assert(src=="Destroy") return s=="i:2" and 250 or nil end}
eq(S.DisenchantSource(),"TradeSkillMaster") eq(S.DisenchantValue(2),250) eq(S.DisenchantValue(3),nil)
TSM_API.GetCustomPriceValue=function() error("boom") end eq(S.DisenchantValue(2),nil)
-- neither addon: the button is greyed out and nothing breaks
TSM_API=nil eq(S.DisenchantSource(),nil) eq(S.DisenchantValue(2),nil) S.Refresh() eq(W.de.enabled,false) W.de.scripts.OnEnter()
Auctionator=atr S.Refresh() eq(W.de.enabled,true)
-- slot scan keeps other slots
S.StartScan("HEAD") TICK(400) assert(S.items.WAIST and S.items.HEAD)
-- foreign search, busy, silence, failure, close
S.StartScan() C_AuctionHouse.SendBrowseQuery({}) assert(not S.IsScanning()) print(S.status) TICK(2)
AH.ready=false S.StartScan() TICK(1100) print(S.status) assert(not S.IsScanning()) AH.ready=true
AH.dead=true S.StartScan() TICK(1100) print(S.status) AH.dead=nil AH.pend=nil
AH.fail=true S.StartScan() TICK(3) print(S.status) AH.fail=nil
S.StartScan() FIRE("AUCTION_HOUSE_CLOSED") assert(not S.IsScanning() and not auctionSquireFrame:IsShown())
-- the gold, silver and copper boxes of "above vendor price": saved as copper, shown back split into coins
local MI=W.money local g,s,c=MI.coins[1],MI.coins[2],MI.coins[3]
eq(g.coin,"gold") eq(s.coin,"silver") eq(c.coin,"copper") eq(g.text,"0") eq(s.text,"50") eq(c.text,"0") eq(MI.any.checked,false)
g.text="1" s.text="20" c.text="5" c:ClearFocus() eq(S.db.aboveVendor,12005) eq(g.text,"1") eq(s.text,"20") eq(c.text,"5")
s.text="" s:ClearFocus() eq(S.db.aboveVendor,10005) eq(s.text,"0") s.scripts.OnTabPressed(s) c.scripts.OnTabPressed(c)
s.text="7" s.scripts.OnEscapePressed(s) eq(s.text,"0") eq(S.db.aboveVendor,10005) -- Escape undoes the typing
-- "No limit": any price, boxes greyed out but keeping the amount; unticking brings it back
MI.any:SetChecked(true) MI.any.scripts.OnClick(MI.any) eq(S.db.aboveVendor,false) eq(g.enabled,false) eq(g.text,"1") eq(c.text,"5")
eq(S.PriceLimit({vendor=60}),nil) MI.Load() eq(MI.any.checked,true) eq(g.text,"1")
MI.any:SetChecked(false) MI.any.scripts.OnClick(MI.any) eq(S.db.aboveVendor,10005) eq(g.enabled,true) eq(MI.any.checked,false)
g.text="0" s.text="50" c.text="0" g:ClearFocus() eq(S.db.aboveVendor,5000)
-- UI: the paper doll marks each slot's best upgrade. Head: Good Helm, +100%. Rings: the empty one is the one replaced
FIRE("AUCTION_HOUSE_SHOW") eq(TAB.selected,false) SlashCmdList.AUCTIONSQUIRE("") assert(W:IsShown()) S.StartScan() TICK(400)
eq(W.who.text,"Level 60 Shaman")
-- spec buttons beside it pick the stat weights; the chosen one is greyed out, here and on the Stat weights view
local specs={} for _,f in ipairs(FRAMES) do if f.spec then specs[#specs+1]=f end end eq(#specs,6) -- 3 here, 3 there
local function spec(name) for _,f in ipairs(specs) do if f.text==name then return f end end end
eq(spec("Enhancement").enabled,false) eq(spec("Elemental").enabled,true)
spec("Elemental").scripts.OnClick(spec("Elemental")) eq(S.db.spec,2)
for _,f in ipairs(specs) do eq(f.enabled,f.spec~=2,f.text) end
spec("Enhancement").scripts.OnClick(spec("Enhancement")) eq(S.db.spec,1) eq(#S.Upgrades("HEAD"),1) eq(W.listTitle.text,"Best upgrade per slot") eq(W.allSlots.shown,false)
local doll={} for _,f in ipairs(FRAMES) do if f.badge and f.id then doll[f.id]=f end end
eq(doll[1].badge.text,"+100%") eq(doll[1].glow.shown,true) eq(doll[1].icon.texture,"icon1") eq(doll[2].icon.texture,"empty-NeckSlot")
eq(doll[12].badge.text,"new") eq(doll[11].badge.text,"") eq(doll[11].glow.shown,false)
eq(doll[4].key,nil) eq(doll[4].badge.text,"") eq(doll[19].key,nil) eq(doll[17].key,"OFFHAND")
for _,b in pairs(doll) do b.scripts.OnEnter(b) end
-- best deal: most upgrade % per copper over the base price (vendor, or disenchant value with that on); at or below it counts as 1c
local function U(pct,price,vendor,de) return {percent=pct,item={price=price,vendor=vendor,de=de}} end
local a,b,c,d=U(50,1100,100),U(20,150,100),U(nil,1,0),U(10,90,100) -- 50%/1000c, 20%/50c, empty slot, 10% under vendor
eq(S.BestDeal({a,b,c}),b) eq(S.BestDeal({a,b,c,d}),d) eq(S.BestDeal({c}),nil) eq(S.BestDeal({}),nil)
local e=U(20,400,100,390) eq(S.BestDeal({b,e}),b) S.db.disenchant=true eq(S.BestDeal({b,e}),e) S.db.disenchant=false -- 20%/10c with disenchant on
-- the list marks exactly that one row
S.Refresh() local deals,want=0,S.BestDeal(S.Upgrades()) assert(want)
for _,f in ipairs(FRAMES) do if f.up and f.shown and f.deal then deals=deals+1 eq(f.up.item,want.item) assert(f.gain.text:find("Best deal")) eq(f.dealTint.shown,true) f.scripts.OnEnter(f) end end
eq(deals,1)
-- click a slot to list its upgrades, again to go back; right-click searches just that slot; shirt does nothing
doll[1].scripts.OnClick(doll[1],"LeftButton") eq(W.listTitle.text,"Head upgrades") eq(W.allSlots.shown,true)
eq(doll[1].chosen.shown,true) eq(doll[2].chosen.shown,false) eq(W.scan.text,"Scan Head")
doll[1].scripts.OnClick(doll[1],"LeftButton") eq(W.listTitle.text,"Best upgrade per slot") eq(W.scan.text,"Scan all slots")
local n=#AH.log doll[6].scripts.OnClick(doll[6],"RightButton") assert(S.IsScanning()) eq(W.listTitle.text,"Waist upgrades")
TICK(400) assert(not S.IsScanning() and #AH.log>n) eq(#S.Upgrades("WAIST"),1)
doll[4].scripts.OnClick(doll[4],"LeftButton") eq(W.listTitle.text,"Waist upgrades")
W.allSlots.scripts.OnClick(W.allSlots) eq(W.listTitle.text,"Best upgrade per slot")
-- the view buttons in the bottom bar switch pages; the one shown is greyed out
eq(auctionSquireFrameTab1.enabled,false) eq(auctionSquireFrameTab2.enabled,true)
auctionSquireFrameTab2.scripts.OnClick(auctionSquireFrameTab2) eq(auctionSquireFrameTab2.enabled,false) eq(auctionSquireFrameTab1.enabled,true)
auctionSquireFrameTab3.scripts.OnClick(auctionSquireFrameTab3) eq(auctionSquireFrameTab3.enabled,false) eq(W.money.shown,false) -- "above vendor price" sits on the upgrades view only
doll[1].scripts.OnClick(doll[1],"LeftButton") eq(auctionSquireFrameTab1.enabled,false) -- a slot click goes back to the upgrades
S.db.aboveVendor=2000 S.Refresh() eq(W.money.coins[2].text,"20") S.db.aboveVendor=5000 S.Refresh() -- kept in sync
-- item levels: +/- on the main page, shift for 5; narrowing hides items without a new search
eq(W.low.text,"50") eq(W.high.text,"60") eq(W.highPlus.enabled,false) eq(W.lowPlus.enabled,true)
n=#AH.log eq(#S.Upgrades("HEAD"),1)
W.lowPlus.scripts.OnClick(W.lowPlus) eq(W.low.text,"51") eq(S.db.band,9)
SHIFT=true W.lowPlus.scripts.OnClick(W.lowPlus) SHIFT=false eq(W.low.text,"56") eq(#S.Upgrades("HEAD"),0) -- Good Helm needs 55
W.lowMinus.scripts.OnClick(W.lowMinus) eq(#S.Upgrades("HEAD"),1) eq(#AH.log,n)
W.highMinus.scripts.OnClick(W.highMinus) eq(W.high.text,"59") eq(S.db.above,-1) W.highPlus.scripts.OnClick(W.highPlus) eq(S.db.above,0)
S.SetLevelRange(60,60) eq(W.lowPlus.enabled,true) S.Refresh() eq(W.lowPlus.enabled,false) eq(W.highMinus.enabled,false)
S.SetLevelRange(50,60) eq(S.db.band,10) eq(S.db.above,0)
-- above your level: at 50 with 8 above, the search asks for 40-58 and keeps Good Helm (needs 55), marked in the list
PLAYER.level=50 S.db.above=8 S.Refresh() eq(W.low.text,"40") eq(W.high.text,"58")
S.StartScan("HEAD") eq(AH.q.minLevel,40) eq(AH.q.maxLevel,58) TICK(400)
local helm for _,f in ipairs(FRAMES) do if f.up and f.up.item.name=="Good Helm" and f.shown then helm=f end end
assert(helm and helm.slot.text:find("level 55"),"marked")
S.db.above=4 eq(#S.Upgrades("HEAD"),0) -- 54 is the top now
PLAYER.level=60 S.db.above=0 S.StartScan("HEAD") TICK(400) S.Refresh() eq(#S.Upgrades("HEAD"),1)
-- Enhancement wields two-handers only: no one-handers, no off hand. Elemental keeps one-hander and shield
eq(S.db.spec,1) eq(S.Weights().ODPS,nil) eq(S.SpecUses("MAINHAND","INVTYPE_2HWEAPON"),true) eq(S.SpecUses("MAINHAND","INVTYPE_WEAPON"),false)
eq(S.SpecUses("OFFHAND","INVTYPE_SHIELD"),false) eq(S.SpecUses("HEAD","INVTYPE_HEAD"),true)
local savedMain=WORN[16] WORN[16]=nil S.ReadWorn() eq(#S.Upgrades("OFFHAND"),0) eq(#S.Upgrades("MAINHAND"),1)
S.db.spec=2 eq(S.SpecUses("MAINHAND","INVTYPE_WEAPON"),true) eq(S.Upgrades("OFFHAND")[1].item.name,"Shield")
S.db.spec=1 WORN[16]=savedMain S.ReadWorn()
-- Enchants: worn gear without one, the enchants that fit it, valued by the spec's weights, priced by their materials
ITEMS[20]={name="Plain Bracers",loc="INVTYPE_WRIST",lines={"+3 Stamina"}} ITEMS[21]={name="Cloak",loc="INVTYPE_CLOAK",lines={"+3 Stamina"}}
WORN[9]="|Hitem:20::|h" WORN[15]="|Hitem:21:1883:|h" WORN[16]="|Hitem:6::|h" S.ReadWorn()
eq(S.EnchantOf(WORN[15]),1883) eq(S.EnchantOf(WORN[9]),0) eq(S.EnchantOf("item:5"),0)
local gear={} for _,g in ipairs(S.UnenchantedGear()) do gear[g.id]=g end
assert(gear[9] and gear[16] and not gear[15] and not gear[1],"bracers and axe, not the enchanted cloak or the helm (no head enchants)")
eq(gear[16].speed,3.6) for _,e in ipairs(gear[9].enchants) do assert(e.name:find("^Bracer")) end
local twoHand=false for _,e in ipairs(gear[16].enchants) do twoHand=twoHand or e.name:find("^2H Weapon")~=nil end assert(twoHand)
-- every material at 10 silver from Auctionator; the max cost is 10 gold by default
MATP={} Auctionator.API.v1.GetAuctionPriceByItemID=function(caller,id) assert(caller=="auctionSquire") return MATP[id] or 1000 end
eq(S.db.enchantMax,100000)
local best={} for _,o in ipairs(S.EnchantOptions()) do best[o.gear.id]=o end
eq(best[9].enchant.name,"Bracer - Greater Spellpower") -- 16 spell power x 1.38 beats 9 Strength x 2.2 and 7 Intellect x 2.21
assert(math.abs(best[9].gain-16*1.38)<1e-9) eq(best[9].cost,S.EnchantCost(best[9].enchant)) assert(best[9].percent>0)
local impact for _,o in ipairs(S.EnchantOptions(16)) do if o.enchant.name=="2H Weapon - Superior Impact" then impact=o end end
assert(math.abs(impact.gain-9/3.6*14.4)<1e-9,"9 damage per hit at speed 3.6 = 2.5 weapon DPS")
-- a lower max cost: cheaper enchants only. No limit: everything
S.db.enchantMax=best[9].cost-1 for _,o in ipairs(S.EnchantOptions(9)) do assert(not o.cost or o.cost<=S.db.enchantMax) end
assert(S.EnchantOptions()[1] and S.EnchantOptions(9)[1].enchant.name~="Bracer - Greater Spellpower")
S.db.enchantMax=false assert(#S.EnchantOptions(9)>=#S.EnchantOptions()) S.db.enchantMax=100000
-- a material without a price: that enchant has no cost, is listed after the priced ones and is never "best"
local str=best[9].enchant MATP[str.mats[1][1]]=-1 Auctionator.API.v1.GetAuctionPriceByItemID=function(_,id) local p=MATP[id] or 1000 return p>0 and p or nil end
local opts=S.EnchantOptions(9) local seenUnpriced=false
for _,o in ipairs(opts) do if o.cost==nil then seenUnpriced=true else assert(not seenUnpriced,"priced first") end end
assert(seenUnpriced) for _,o in ipairs(S.EnchantOptions()) do assert(o.cost) end
-- Check prices: one request for every material; the auction house's price wins over Auctionator's
n=#AH.log MATAH[str.mats[1][1]]=700 S.CheckMaterialPrices() TICK(10) assert(not S.IsScanning()) eq(AH.log[#AH.log],"keys") eq(#AH.log,n+1)
eq(#AH.keys,#S.EnchantMaterials()) local p,src=S.MaterialPrice(str.mats[1][1]) eq(p,700) eq(src,"auction house")
assert(S.status:find("Prices of 1 enchanting materials")) best={} for _,o in ipairs(S.EnchantOptions()) do best[o.gear.id]=o end
eq(best[9].enchant.name,"Bracer - Greater Spellpower")
eq(S.EnchantText({stats={HEAL=8,SP=3}}),"+3 Spell damage, +8 Healing") eq(S.EnchantText({stats={AGI=4,STR=4},damage=2,special=true}),"+4 Strength, +4 Agility, +2 weapon damage, an effect not scored")
-- items that enchant gear when used: an armor kit on gloves is its own only material, never "known", and says who makes it
ITEMS[22]={name="Mail Gloves",loc="INVTYPE_HAND",lines={"+3 Stamina"}} WORN[10]="|Hitem:22::|h" S.ReadWorn()
local kit for _,o in ipairs(S.EnchantOptions(10)) do if o.enchant.name=="Rugged Armor Kit" then kit=o end end
assert(kit,"Rugged Armor Kit fits mail gloves") eq(kit.enchant.source,"Leatherworking") eq(kit.known,false)
eq(#kit.enchant.mats,1) eq(kit.enchant.mats[1][1],kit.enchant.item) eq(kit.cost,1000) assert(kit.gain>0)
KNOWN[kit.enchant.spell]=true eq(kit.known,false) for _,o in ipairs(S.EnchantOptions(10)) do if o.enchant.item then eq(o.known,false) end end KNOWN={}
local mats={} for _,id in ipairs(S.EnchantMaterials()) do mats[id]=true end assert(mats[kit.enchant.item],"Check prices looks the kit up")
-- a scope on a bow: weapon damage per hit counts as ranged weapon DPS
ITEMS[23]={name="Bow",loc="INVTYPE_RANGED",cls=2,sub=2,lines={"x"}}
local scope=false for _,e in ipairs(S.EnchantsFor(2,2,15)) do scope=scope or e.name=="Sniper Scope" end assert(scope)
local noScope=true for _,e in ipairs(S.EnchantsFor(2,1,17)) do noScope=noScope and e.name~="Sniper Scope" end assert(noScope,"no scope on an axe")
-- enchants your character knows are marked
KNOWN[str.spell]=true eq(S.EnchantOptions(9)[1].known,true) KNOWN={}
-- the view: Enchants button, a row per item, click one for all its enchants; the scan button checks prices there
auctionSquireFrameTab2.scripts.OnClick(auctionSquireFrameTab2) eq(W.scan.text,"Check prices") eq(W.enchTitle.text,"Best enchant per item")
local erow for _,f in ipairs(FRAMES) do if f.option and f.shown and f.option.gear.id==9 then erow=f end end
assert(erow and erow.name.text:find("Greater Spellpower") and erow.slot.text:find("Wrist: %+16 Spell power$")) erow.scripts.OnEnter(erow)
erow.scripts.OnClick(erow) eq(W.enchTitle.text,"Wrist enchants") eq(W.enchAll.shown,true)
n=#AH.log W.scan.scripts.OnClick(W.scan) TICK(10) eq(#AH.log,n+1) W.enchAll.scripts.OnClick(W.enchAll) eq(W.enchTitle.text,"Best enchant per item")
for _,f in ipairs(FRAMES) do if f.option and f.shown then f.scripts.OnEnter(f) end end
-- the gloves' own list shows the armor kits with their profession, and their tooltip is the item's
S.db.enchantMax=false local grow for _,f in ipairs(FRAMES) do if f.option and f.shown and f.option.gear.id==10 then grow=f end end
local allEnchants=S.ENCHANTS S.ENCHANTS={} for _,e in ipairs(allEnchants) do if e.item then S.ENCHANTS[#S.ENCHANTS+1]=e end end
grow.scripts.OnClick(grow) eq(W.enchTitle.text,"Hands enchants") local kitRow
for _,f in ipairs(FRAMES) do if f.option and f.shown and f.name.text:find("Armor Kit  |cff999999%(Leatherworking%)") then kitRow=f end end
assert(kitRow,"an armor kit row") kitRow.scripts.OnEnter(kitRow)
S.ENCHANTS=allEnchants S.db.enchantMax=100000 W.enchAll.scripts.OnClick(W.enchAll)
auctionSquireFrameTab1.scripts.OnClick(auctionSquireFrameTab1) assert(W.scan.text:find("^Scan "))
WORN[9]=nil WORN[10]=nil WORN[15]=nil S.ReadWorn()
-- press every handler. Opening an item shows it in Blizzard's view, which puts our panel away
for _,f in ipairs(FRAMES) do if f.up then f.scripts.OnEnter(f) f.scripts.OnClick(f) end end assert(SELECTED) assert(not W:IsShown())
TAB.scripts.OnClick(TAB) assert(W:IsShown())
for i=1,#FRAMES do local f=FRAMES[i] if f.kind=="Button" and not f.icon then f.scripts.OnClick(f) elseif f.kind=="EditBox" then f.scripts.OnEditFocusLost(f) end end
S.db.spec=1 -- the clicks above end on the last spec, which gives Strength no weight
S.StopScan() SlashCmdList.AUCTIONSQUIRE("stats") print("ALL OK")
