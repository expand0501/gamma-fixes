# Changelog

## 2.0.0 - 2026-12-30
42 new fixes for base G.A.M.M.A.: the installer now has 50 options in eight groups, each with a detailed explanation.
- Tasks: no crash when you accept an artefact interception task or play Mystery of the Swamps. 45 cancelled tasks can be taken again. The PDA Taskboard no longer gives a task twice. Ashot and Yar pay their missing reward.
- Saves: fixed errors at every load caused by the Sandstone artefact and by Mystery of the Swamps. Soulslike no longer deletes other hardcore saves after a refused save name. SafeSpawn no longer keeps old NPC positions in the save.
- Artefacts and combat: fixed crashes with Thistle, Tapeworm, Black Angel and Lucifer, and at death in Soulslike. Lighthouse no longer teleports you to crows during emissions. Injuries survive a long load.
- Weapons and equipment: fixed crashes when stripping a jammed weapon, dropping a shotgun while unjamming, losing a helmet before its animation, and with Powered Exos.
- Inventory and hideout: no crash in the upgrade tooltips at a mechanic. The big stove returns its contents when you pick it up. Fixed Zone Recycle Bin, the inventory stats bars and the artefact kit.
- Interface and map: no crash in the MCM search, the Quick Action Wheel, the light gem and the radiation icon. Moving a waypoint no longer deletes its target.
- Balance, in its own installer group: rank gain, the Tank supply, hideout batteries, Black Jack and Kuznetsov's documents work as intended. Urgent Orders is not selected by default.
- Useful Idiots (option extended): no crash when a companion's enemy is gone; companion keys and Unstick fixed.
- G.A.M.M.A. UI faction prices: only for 0.9.5 and no longer selected by default, newer versions don't have this script.
- Removed: Stuck phantoms (fixed in the engine).
- Removed: IntroScreenAddon and Brutal Handwork + Mouse Wheel Weapon Control. These mods are not part of G.A.M.M.A.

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
