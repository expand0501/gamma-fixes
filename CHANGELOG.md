# Changelog

## 1.4.1-test5 - 2026-12-30
Follow-up of a full review: six fixes completed, three options removed, two moved.
- Better Upgrade Tooltips: tooltips at a mechanic use the item being upgraded. No crash for durability upgrades, or after looking at a weapon.
- Quick Action Wheel: no crash when the tab last opened with a quick key is gone. MCM search: the fix also works in the main menu.
- Damage balancer: Black Angel no longer risks a crash without Actor Damage Balancer; Electron's sprint survives a load again.
- Artefact interception: without any carrier the task is cancelled and costs no goodwill; with a new carrier you get the new details.
- Removed: Stuck phantoms (fixed in the engine), Drop Disassemble On Press (the game already refuses such a drop), the bone position part of Useful Idiots (did nothing).
- G.A.M.M.A. UI faction prices: marked for 0.9.5 only and not selected by default, newer versions no longer have the script.
- Corrected descriptions: emissions, Black Jack, Zone Recycle Bin.
- IntroScreenAddon (missing intro sound) and Brutal Handwork + Mouse Wheel Weapon Control moved to Expanded GAMMA Mod Pack Fixes: these mods are not part of GAMMA.
- Removed: New Player Experience: time stays stopped. The modded exes already start the time again after a load.
- Installer: every option has a detailed explanation in English below its short one.
- Installer: the options are sorted into eight groups. Fixes that change balance have their own group.

## 1.4.0 - 2026-12-26
The last open findings of the base GAMMA review: eight new installer options, six options extended. Checked against the real GAMMA scripts outside the game; not tested in game.
- New: light gem crash (Stealth Overhaul), Mirage, Baba Yaga and House of Horrors (New Tasks), HUD crash of Msv Above Radiation Icon, Zone Recycle Bin timers, item used up under the mouse (inventory stats bars).
- New: tasks for an item from a corpse and the artefact cleanup of an emission no longer kill or delete objects that got an old number.
- New, not selected by default: the task Urgent Orders (New Tasks) is given again every 5 days to Duty and Military.
- Damage balancer (option extended): crash when Black Angel reflects a shot at an attacker without the bone that was hit; crash with an unloaded Lucifer.
- Soulslike (option extended): lost artefacts are no longer deleted when the stash that holds them is opened.
- Useful Idiots, FDDA Redone, Quick Action Wheel, fetch tasks (options extended): enemy gone at the start of a fight; item dropped before its animation; free scopes and second gun; gun without stored parts.

## 1.3.0 - 2026-12-26
Rare crashes and save problems of base GAMMA: fifteen new installer options, three options extended. Checked against the real GAMMA scripts outside the game; not tested in game.
- Better Upgrade Tooltips: crash at the mechanic. Personal Adjustable Waypoint: moving the waypoint could delete its new target.
- Mystery of the Swamps: broken save and crashes around the Darkscape scene. Stash tasks without a free stash are cancelled.
- Soulslike (option extended): a refused save name no longer deletes the other hardcore saves; the respawn save no longer repeats the respawn.
- Damage balancer (option extended): timers of Thistle and Tapeworm no longer use an NPC that Dragon's Eye removed.
- Milspec PDA (option extended): crash in the map menu of a kill marker without text.
- Powered Exos blast, shotgun dropped while unjamming, Useful Idiots keys and Unstick, FDDA helmets, action wheel tabs, MCM search, drop key on foreign items, Nimble's old gun, detector after inspecting a pistol.
- Injuries survive a load of more than a minute; time runs again after loading with a tutorial open.

## 1.2.0 - 2026-12-26
Ten new installer options for base GAMMA. Checked against the real GAMMA scripts outside the game; not tested in game.
- Cancelled tasks: 45 tasks get the cleanup of a failed one, without the goodwill loss (New Tasks, corpse recovery, deliveries, fate of a squad, pump station, Semenov). The pump station defence finishes its old cleanup before a new start (also a rare load crash); the fate task can spawn its squad again in the same session.
- PDA Taskboard refuses tasks that are active, finished or no longer available (active task, waiting time, info flags, dead giver).
- Ashot and Yar pay after 7 or 8 trips; Kuznetsov's documents give army goodwill (script `barter_army` was missing).
- SafeSpawn no longer keeps old NPC positions in the save.
- Milspec PDA keeps kill marker texts when options are applied.
- Fair Fast Travel gives the disguise option "stay time" back after a trip.
- Hideout Furniture uses up a dragged battery; Black Jack takes a lost bet once.
- Powered Exos: the Tank supply reduces damage as intended.

## 1.1.0 - 2026-12-26
Nine new installer options for base GAMMA. Checked against the real GAMMA scripts outside the game; not tested in game.
- Actor Damage Balancer: the Sandstone heal is no longer stored in the save (its function lost its variables there, so every load failed); Thistle no longer crashes on grenade hits and treats them like any other hit.
- Soulslike: crash at death when a mutant or an anomaly lands the last hit after stalkers did most of the damage; crash on load while a hidden stash waits to be recovered.
- Artefact interception tasks: a new target when the old one is gone before accepting; without any target the task fails instead of crashing.
- Stripping a jammed weapon through the Autolooter or Dot Marks no longer crashes.
- Hideout Furniture Expansion: the contents of the big stove go to the player on pickup.
- Emissions and psi storms report killed NPCs to their squad, so quest squads count as dead.
- Lighthouse no longer teleports the player to crows killed by emissions and psi storms.
- Rank rewards no longer shrink with every event (rank grows faster than before).
- Craft From Stashes: the artefact kit no longer lists worn artefacts.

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
