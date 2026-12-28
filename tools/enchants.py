"""Builds auctionSquire/EnchantData.lua: every enchanting recipe in the WoW Forever client, with the stats its
enchant gives, the gear it fits and its materials, and every item you can buy that enchants gear when used (armor
kits, scopes, shield spikes, arcanums and the like).

The data is the client's own (its DB2 tables), as published by wago.tools for the Forever product (wowf).
Run it again after a Forever patch:  python3 tools/enchants.py [build]   (default: the newest wowf build)
"""
import csv
import io
import json
import sys
import urllib.request
from collections import defaultdict
from pathlib import Path

OUT = Path(__file__).resolve().parent.parent / "auctionSquire" / "EnchantData.lua"
ENCHANTING = "333"  # SkillLine
ENCHANT_ITEM = "53"  # SpellEffect.Effect: enchants an item permanently
APPLY_AURA = "6"

# SpellItemEnchantment.Effect_N = 5 (a stat), EffectArg_N = the stat (the ITEM_MOD index) -> our keys
ITEM_MOD = {3: ["AGI"], 38: ["AP"], 4: ["STR"], 5: ["INT"], 6: ["SPI"], 7: ["STA"], 12: ["DEF"], 41: ["HEAL"], 42: ["SP"],
            45: ["SP", "HEAL"], 84: ["HOLY"], 86: ["NATURE"], 89: ["ARCANE"]}
# Magic school masks (spell damage auras) -> our keys; 126 = every magic school = spell damage
SCHOOL = {126: ["SP"], 2: ["HOLY"], 4: ["FIRE"], 8: ["NATURE"], 16: ["FROST"], 32: ["SHADOW"], 64: ["ARCANE"]}
STAT_AURA = {0: "STR", 1: "AGI", 2: "STA", 3: "INT", 4: "SPI"}  # MOD_STAT misc value; -1 = all five
DEFENSE_SKILL = "95"
CREATE_ITEM = "24"  # SpellEffect.Effect: makes an item (a crafting recipe)
PROFESSION = {"164": "Blacksmithing", "165": "Leatherworking", "197": "Tailoring", "202": "Engineering"}
BOUND = {"1", "4"}  # ItemSparse.Bonding: binds when picked up, quest item (can't be bought)


def fetch(url):
    # wago.tools refuses Python's default client name
    return urllib.request.urlopen(urllib.request.Request(url, headers={"User-Agent": "auctionSquire-data/1.0"}))


def table(name, build):
    with fetch(f"https://wago.tools/db2/{name}/csv?build={build}") as response:
        return list(csv.DictReader(io.StringIO(response.read().decode("utf-8"))))


def newest_build():
    with fetch("https://wago.tools/api/builds") as response:
        return json.load(response)["wowf"][0]["version"]


def aura_stats(aura, misc, points, stats):
    """Adds what one aura of an enchant's equip spell gives. False when it is an effect we don't score."""
    def add(key, value):
        stats[key] = stats.get(key, 0) + value
    if aura == 29:  # MOD_STAT
        for key in (STAT_AURA.values() if misc == -1 else [STAT_AURA[misc]]):
            add(key, points)
    elif aura == 13:  # MOD_DAMAGE_DONE, by school
        if misc not in SCHOOL:
            return False
        for key in SCHOOL[misc]:
            add(key, points)
    elif aura == 135:  # MOD_HEALING_DONE
        add("HEAL", points)
    elif aura == 30 and misc == int(DEFENSE_SKILL):  # MOD_SKILL: defense (gathering skills are not scored)
        add("DEF", points)
    elif aura in (52, 57):  # melee and spell crit chance: one shared crit in Forever, counted once
        stats["CRIT"] = max(stats.get("CRIT", 0), points)
    elif aura in (65, 342):  # casting and attack speed: one shared haste
        stats["HASTE"] = max(stats.get("HASTE", 0), points)
    elif aura == 49:
        add("DODGE", points)
    elif aura == 51:
        add("BLOCK", points)
    elif aura == 85:  # MOD_POWER_REGEN, mana per 5 sec
        add("MP5", points)
    elif aura == 22 and misc == 1:  # MOD_RESISTANCE, physical = armor
        add("ARMOR", points)
    elif aura == 22:  # magic resistances: not scored, but not an effect either
        return None
    else:
        return False
    return True


def read_enchant(enchant, effects):
    """The stats (our keys), weapon damage per hit and whether it has an effect we don't score."""
    stats, special, damage = {}, False, 0
    for i in range(3):
        kind, arg, points = enchant[f"Effect_{i}"], int(enchant[f"EffectArg_{i}"]), int(enchant[f"EffectPointsMin_{i}"])
        if kind == "0":
            continue
        if kind == "5" and arg in ITEM_MOD:
            for key in ITEM_MOD[arg]:
                stats[key] = stats.get(key, 0) + points
        elif kind == "4" and arg == 0:  # armor
            stats["ARMOR"] = stats.get("ARMOR", 0) + points
        elif kind == "2":  # weapon damage per hit
            damage += points
        elif kind == "3":  # an equip spell: read its auras
            for aura in effects[arg]:
                if aura["Effect"] != APPLY_AURA:
                    continue
                got = aura_stats(int(aura["EffectAura"]), int(aura["EffectMiscValue_0"]),
                                 int(float(aura["EffectBasePointsF"])), stats)
                special = special or got is False
        elif kind in ("4", "5"):  # resistances, gathering skills
            continue
        else:  # 1 = a proc (Crusader and the like)
            special = True
    return stats, damage, special


def main():
    build = sys.argv[1] if len(sys.argv) > 1 else newest_build()
    abilities = [r for r in table("SkillLineAbility", build) if r["SkillLine"] == ENCHANTING]
    recipes = {int(r["Spell"]) for r in abilities}
    names = {int(r["ID"]): r["Name_lang"] for r in table("SpellName", build)}
    effects = defaultdict(list)
    for r in table("SpellEffect", build):
        effects[int(r["SpellID"])].append(r)
    enchants = {int(r["ID"]): r for r in table("SpellItemEnchantment", build)}
    reagents = {int(r["SpellID"]): r for r in table("SpellReagents", build)}
    equipped = {int(r["SpellID"]): r for r in table("SpellEquippedItems", build)}

    rows = []
    for spell in sorted(recipes):
        enchant = next((enchants.get(int(e["EffectMiscValue_0"])) for e in effects[spell] if e["Effect"] == ENCHANT_ITEM), None)
        if not enchant or spell not in reagents or spell not in equipped:
            continue
        stats, damage, special = read_enchant(enchant, effects)
        mats = []
        for i in range(8):
            item, count = int(reagents[spell][f"Reagent_{i}"]), int(reagents[spell][f"ReagentCount_{i}"])
            if item:
                mats.append((item, count))
        gear = equipped[spell]
        rows.append({
            "spell": spell, "name": names.get(spell, "").removeprefix("Enchant "), "class": int(gear["EquippedItemClass"]),
            "inv": int(gear["EquippedItemInvTypes"]), "sub": int(gear["EquippedItemSubclass"]), "stats": stats,
            "damage": damage, "special": special, "mats": mats,
        })

    # Items that enchant gear when used. The item itself is what you buy: it is the only "material".
    item_names, bonding = {}, {}
    for r in table("ItemSparse", build):
        item_names[int(r["ID"])], bonding[int(r["ID"])] = r["Display_lang"], r["Bonding"]
    item_effects = {int(r["ID"]): int(r["SpellID"]) for r in table("ItemEffect", build)}
    skill_of = defaultdict(set)
    for r in table("SkillLineAbility", build):
        skill_of[int(r["Spell"])].add(r["SkillLine"])
    made_by = defaultdict(set)  # item -> professions whose recipes make it
    for spell, spell_effects in effects.items():
        for e in spell_effects:
            if e["Effect"] == CREATE_ITEM:
                made_by[int(e["EffectItemType"])] |= {PROFESSION[k] for k in skill_of[spell] if k in PROFESSION}
    items = []
    for r in table("ItemXItemEffect", build):
        item, spell = int(r["ItemID"]), item_effects.get(int(r["ItemEffectID"]))
        name = item_names.get(item, "")
        if spell is None or spell in recipes or spell not in equipped or not name or name.startswith(("[", "QA")) \
                or bonding.get(item) in BOUND:
            continue
        enchant = next((enchants.get(int(e["EffectMiscValue_0"])) for e in effects[spell] if e["Effect"] == ENCHANT_ITEM), None)
        if not enchant:
            continue
        stats, damage, special = read_enchant(enchant, effects)
        gear = equipped[spell]
        items.append({
            "spell": spell, "item": item, "name": name, "source": ", ".join(sorted(made_by[item])) or None,
            "class": int(gear["EquippedItemClass"]), "inv": int(gear["EquippedItemInvTypes"]),
            "sub": int(gear["EquippedItemSubclass"]), "stats": stats, "damage": damage, "special": special,
            "mats": [(item, 1)],
        })
    rows += sorted(items, key=lambda row: row["item"])

    def lua(row):
        stats = ", ".join(f"{k} = {v}" for k, v in sorted(row["stats"].items()))
        mats = ", ".join(f"{{ {item}, {count} }}" for item, count in row["mats"])
        extra = (f", damage = {row['damage']}" if row["damage"] else "") + (", special = true" if row["special"] else "")
        own = (f', item = {row["item"]}' if row.get("item") else "") + (f', source = "{row["source"]}"' if row.get("source") else "")
        name = row["name"].replace('"', '\\"')
        return (f'    {{ spell = {row["spell"]}{own}, name = "{name}", class = {row["class"]}, inv = {row["inv"]}, '
                f'sub = {row["sub"]}, stats = {{ {stats} }}{extra}, mats = {{ {mats} }} }},')

    OUT.write_text("\n".join([
        f"-- Generated by tools/enchants.py from the WoW Forever client's data (build {build}, via wago.tools). Don't edit.",
        "-- Every enchanting recipe: the stats its enchant gives (our keys), the gear it fits (item class, and masks of",
        "-- inventory types and subclasses: 0 = any), weapon damage per hit, special = an effect that is not scored,",
        "-- and its materials { itemID, count }. Then the items that enchant gear when you use them (item = the item,",
        "-- its only material; source = the profession that makes it, if one does).",
        "local _, S = ...",
        "S.ENCHANTS = {",
        *[lua(r) for r in rows],
        "}",
        "",
    ]), encoding="utf-8")
    print(f"{len(rows) - len(items)} enchants and {len(items)} enchanting items from build {build} -> {OUT}")


if __name__ == "__main__":
    main()
