# Changelog

## 1.0.1 - 2026-12-17
- Stuck phantoms is unchecked by default in the installer; its description says to enable it only if you run into the problem.

## 1.0.0 - 2026-12-17
- First public release, renamed from GAMMA Error Fixes to GAMMA Fixes, with a FOMOD installer (one option per fix).
- Added: task turn-in dialog crash and Voiced Actor companion error (Dorn, D.O.G.M.A), Autolooter leftovers, Weapon Cover Tilt jiggle, Brutal Handwork lift conflict, NPC grenade lines, Useful Idiots transition error (lulnope), stuck phantoms.
- Removed: the 3DSS zoom script fix (current GAMMA already has it).

## 0.1.4 - 2026-12-16
- Dynamic fetch task descriptions (Tasks QoL Pack) no longer read "<item> (nil) ... nil": they name the giver, the giver's location and the item. Not tested in game.

## 0.1.3 - 2026-12-10
- The blue guide NPC map marker (from Task_Guide_Spot_Blue) now ships here under unique `gef_` names (DXML `modxml_gef_map_spots.script`), and `zzz_tasks_guide.script` uses it instead of `secondary_task_location`. Task_Guide_Spot_Blue can be removed.

## 0.1.2 - 2026-12-06
- Preserved Tasks Guide Spot's original escort penalty when paired with a guide script that exposes it.
- A Lua 5.1 harness reproduced the original stale tooltip and passed the new marker, retry and dialog checks.

## 0.1.1 - 2026-12-06
- Fixed Tasks Guide Spot using an unrelated PDA notification, such as a weapon field-strip message, as a guide NPC's map tooltip.

## 0.1.0 - 2026-11-17
- First version: empties `a_faction_prices.script` (G.A.M.M.A. UI) and `zzz_mspizza_Godis_ZoomCalc.script`
  (3DSS for GAMMA), which never loaded; Hideout Furniture radio reads only `.ogg` files; IntroScreenAddon skips a
  missing intro sound. Removes four "SCRIPT ERROR" / "File not found" entries from the log; gameplay unchanged.
