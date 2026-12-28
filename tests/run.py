"""Runs auctionSquire against a simulated auction house in Lua 5.1. Needs: pip install lupa"""
from pathlib import Path
from lupa.lua51 import LuaRuntime

here = Path(__file__).resolve().parent
addon = here.parent / "auctionSquire"
# Twice: with LibAHTab (the tab joins Auctionator's and TradeSkillMaster's row) and without it (our own tab)
for with_lib in (True, False):
    print(f"--- {'with' if with_lib else 'without'} LibAHTab")
    lua = LuaRuntime()
    lua.globals().WITH_LIB = with_lib
    lua.execute((here / "wow_data.lua").read_text(encoding="utf-8"))
    lua.execute((here / "env.lua").read_text(encoding="utf-8"))
    lua.execute("S = {}")
    for name in ("Core", "Scan", "EnchantData", "Enchants", "UI"):  # same order as auctionSquire.toc
        lua.globals().SRC = (addon / f"{name}.lua").read_text(encoding="utf-8")
        lua.execute(f"assert(loadstring(SRC, '{name}.lua'))('auctionSquire', S)")
    lua.execute((here / "test.lua").read_text(encoding="utf-8"))
