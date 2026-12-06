# Changelog

## 0.1.2 - 2026-12-06
- Preserved Tasks Guide Spot's original escort penalty when paired with a guide script that exposes it.
- A Lua 5.1 harness reproduced the original stale tooltip and passed the new marker, retry and dialog checks.

## 0.1.1 - 2026-12-06
- Fixed Tasks Guide Spot using an unrelated PDA notification, such as a weapon field-strip message, as a guide NPC's map tooltip.

## 0.1.0 - 2026-11-17
- First version: empties `a_faction_prices.script` (G.A.M.M.A. UI) and `zzz_mspizza_Godis_ZoomCalc.script`
  (3DSS for GAMMA), which never loaded; Hideout Furniture radio reads only `.ogg` files; IntroScreenAddon skips a
  missing intro sound. Removes four "SCRIPT ERROR" / "File not found" entries from the log; gameplay unchanged.
