GAMMA Fixes 1.4.0 by Expand
For S.T.A.L.K.E.R. Anomaly / G.A.M.M.A.

Small fixes for G.A.M.M.A. and some extra mods. Pick the ones you want in the installer.
A fix does nothing if the mod it fixes is not installed.

Fixes for base G.A.M.M.A.:
1. G.A.M.M.A. UI: faction prices error
   Removes the "faction_stocks" script error on every start. Prices stay as they were.
   Author: Expand
2. Hideout Furniture: radio "File not found"
   The placed radio reads only .ogg files.
   Author: Expand
3. Tasks Guide Spot: wrong map tooltip
   Guide NPC markers show the offer text, not unrelated PDA tips. Includes the blue map marker.
   Author: Expand (original Tasks Guide Spot by SaloEater)
4. Tasks QoL Pack: "nil" in fetch tasks
   Fetch task descriptions name the giver, place and item. No crash when you hand in a gun without stored parts.
   Author: Expand
5. Task turn-in dialog crash
   Prevents a crash when a task turn-in dialog has no NPC reply.
   Author: Dorn (D.O.G.M.A)
6. Voiced Actor Refined: companion error
   No error when a companion squad has no valid commander.
   Author: Dorn (D.O.G.M.A)
7. Autolooter: leftovers after first key press
   The Autolooter waits for disassembled parts before taking everything.
   Author: Expand
8. Weapon Cover Tilt: jiggle during animations
   No weapon jiggle and rattle near walls during ammo check and similar animations.
   Author: Expand
9. NPC grenade shouts: more than one line
   NPCs use all grenade voice lines, not always the first.
   Author: original author unknown (NPCs_Grenade_Sound_Logic_Fixed)
10. Useful Idiots: level transition error
   safe_bone_pos never errors on level transitions. No crash when a companion's enemy is gone at the moment the companion starts to fight.
   Author: lulnope
11. Actor Damage Balancer: Sandstone and Thistle
   No broken saves after a kill with two Sandstones on the belt. No crash when a grenade hits a mutant with Thistle on the belt: Thistle now treats grenades like any other hit. No crash when Dragon's Eye removes an NPC that Thistle or Tapeworm still affects. No crash when Black Angel reflects a shot at a mutant or helicopter, or when Lucifer is not loaded.
   Author: Expand
12. Soulslike: crash at death and on load
   No crash when a mutant or an anomaly finishes you after stalkers did most of the damage. No crash when loading a save made before you recovered your hidden items. Hardcore saves: a refused save name no longer deletes your other saves, and the respawn save no longer repeats the respawn. Lost artefacts are no longer deleted when you open the stash that holds them.
   Author: Expand
13. Artefact interception tasks: crash on accept
   If the artefact carrier is already gone, the task picks another one. If there is nobody to pick, the task fails instead of crashing the game.
   Author: Expand
14. Stripping a jammed weapon: crash
   No crash when the Autolooter or Dot Marks strips a jammed weapon.
   Author: Expand
15. Hideout Furniture Expansion: big stove loses items
   Picking up the big stove moves everything stored in it to your inventory. Items lost earlier do not come back.
   Author: Expand
16. Emissions: killed squads count as dead
   Quests notice when an emission or a psi storm kills their squad.
   Author: Expand
17. Lighthouse: no teleport to crows in emissions
   Crows killed by an emission or a psi storm no longer teleport you when Lighthouse is on the belt.
   Author: Expand
18. Rank gain no longer fades
   Rank rewards no longer shrink with every event until the next load. Your rank grows faster than before.
   Author: Expand
19. Craft From Stashes: worn artefacts in the artefact kit
   The artefact kit no longer lists artefacts on your belt, so it cannot use them up.
   Author: Expand
20. PDA Taskboard: tasks taken twice
   A task you already have, or just finished, can no longer be taken again from an old list.
   Author: Expand
21. Cancelled tasks can be taken again
   45 tasks clean up properly when you cancel them: no stuck or instantly failed retakes, no tasks that never come back. Cancelling still costs no goodwill. Also fixes a rare load crash of the pump station defence.
   Author: Expand
22. Ashot and Yar: missing reward
   The delivery quest pays its reward after 7 or 8 trips too: money and a random pistol, light outfit or helmet.
   Author: Expand
23. Kuznetsov: missing reward for documents
   Each document you bring to Kuznetsov gives 50 to 250 goodwill with the army. Before, it gave nothing.
   Author: Expand
24. SafeSpawn: NPCs moved back after a load
   NPCs held during a save are no longer put back near the arrival point by every later save.
   Author: Expand
25. Milspec PDA: lost kill markers
   Kill markers stay when you change options while the body or the killer is far away. No crash in the map menu of a marker without text.
   Author: Expand
26. Fair Fast Travel: disguise option switched off
   A timed trip no longer switches off the disguise option for staying too long near NPCs. If it is already off, turn it on again once.
   Author: Expand
27. Hideout Furniture: free batteries
   A battery dragged on furniture is used up. Before, you kept it and got the old one as well.
   Author: Expand
28. Black Jack: a lost hand costs double
   A lost hand takes the bet once.
   Author: Expand
29. Powered Exos: Tank supply does nothing
   The Tank supply protects while it is active: half damage from bullets, a tenth from claws and knives. This makes exosuits with it much stronger.
   Author: Expand
30. Better Upgrade Tooltips: crash at the mechanic
   No crash when you point at a protection upgrade of an outfit or helmet at a mechanic.
   Author: Expand
31. Personal Adjustable Waypoint: deleted objects
   Moving the waypoint no longer deletes the stash, NPC, squad or place you move it to.
   Author: Expand
32. New Tasks: Mystery of the Swamps crashes
   No crash when loading a save made during the scene in Darkscape, and none when an escort is far away or dead. Without the escorts the task skips the scene and goes on.
   Author: Expand
33. Tasks QoL Pack: stash task without a stash
   If there is no free stash for the task, it is cancelled without a penalty instead of crashing the game.
   Author: Expand
34. Powered Exos: crash without the exosuit
   No crash when you take the exosuit off right after starting its electric blast.
   Author: Expand
35. Shotgun dropped while unjamming
   No crash and no blocked reload when you drop a shotgun while clearing a jam.
   Author: Expand
36. Useful Idiots: companion keys and Unstick
   No crash when you use the waypoint keys with a selected companion, or Unstick before the first save.
   Author: Expand
37. FDDA Redone: helmet that is gone
   No crash when a helmet is disassembled before its animation starts, or after you took it off with the hotkey. No crash when a helmet, outfit or backpack is dropped before its animation.
   Author: Expand
38. Body health: injuries lost after a long load
   Injuries stay when a load takes longer than a minute.
   Author: Expand
39. Quick Action Wheel: crash with fewer tabs
   No crash when you lower the number of tabs below the one in use. Changing scopes with the wheel no longer gives free scopes or a second gun.
   Author: Expand
40. MCM: crash in the search box
   Characters like [ ( % in the MCM search no longer crash the game.
   Author: Expand
41. Drop Disassemble On Press: items of others
   The drop key ignores items in a corpse or stash, which could crash the game.
   Author: Expand
42. New Player Experience: time stays stopped
   Time runs again when you load a save while a tutorial is open.
   Author: Expand
43. Nimble's upgrades: old gun checked
   Nimble checks only the gun you carry now. An old one could crash the game.
   Author: Expand
44. Detector after inspecting a pistol
   The detector comes back when you drop the pistol or change its scope while inspecting it.
   Author: Expand
45. Stealth Overhaul: light gem crash
   No crash when the light gem is missing from the HUD: it is built again.
   Author: Expand
46. New Tasks: Mirage, Baba Yaga, House of Horrors
   Mirage and Baba Yaga no longer move you to a wrong place after you leave for another map: they wait until you are back. No crash in House of Horrors when the zombie dies while you are far away.
   Author: Expand
47. Msv Above Radiation Icon: HUD crash
   No crash while the HUD has no radiation icon.
   Author: Expand
48. Zone Recycle Bin: crash after leaving
   No crash when a binned item or the portable bin is gone before it is deleted. Items you leave behind in the bin are deleted too.
   Author: Expand
49. Inventory stats bars: item used up
   No crash when you use up the item under the mouse with a hotkey and then press the key for full stats.
   Author: Expand
50. Item from a corpse tasks: wrong targets
   These tasks no longer kill or delete other NPCs, mutants and items after the game has removed their corpse.
   Author: Expand
51. Dynamic anomalies: deleted objects
   An emission no longer deletes objects that got the number of an old artefact.
   Author: Expand
52. New Tasks: Urgent Orders are given again
   Not selected by default, because it brings a task back. As Duty in Rostok or Military in Agroprom you get the task Urgent Orders every 5 days, as its author intended. It has a limit of 5 hours, and failing it costs goodwill. It can be turned off in the MCM of New Tasks.
   Author: Expand

Fixes for extra mods:
1. IntroScreenAddon: missing intro sound
   No "File not found" when the intro sounds are not installed.
   Author: Expand
2. Brutal Handwork + Mouse Wheel Weapon Control
   The weapon is no longer raised and lowered at once with a detector out.
   Author: Expand
3. Stuck phantoms
   Enable only if you actually run into stuck phantoms: recent engine versions have probably fixed this already.
   Removes a phantom when hit, or after it stays on top of you.
   Author: original author unknown (Phantoms_Fix_v3)

INSTALL
Install with MO2 and put it BELOW (higher priority than) the mods it fixes: "G.A.M.M.A. UI",
"477- Tasks Guide Spot - SaloEater", "450- Useful Idiots - bellyillish".
If you disable Tasks Guide Spot, don't install its fix.
No MCM settings. Safe to add or remove during a playthrough.
The standalone versions of these fixes can be disabled.

VERSION HISTORY
1.4.0 - eight new options for base G.A.M.M.A.: more crashes and wrongly deleted objects. More fixes for Black Angel, Lucifer, Soulslike, Useful Idiots, FDDA Redone, the action wheel and fetch tasks.
1.3.0 - fifteen new options for base G.A.M.M.A.: rare crashes and save problems. More fixes for Soulslike, Thistle, Tapeworm and Milspec PDA.
1.2.0 - ten new options for base G.A.M.M.A.: cancelled tasks, missing rewards, Tank supply and more.
1.1.0 - nine new options for base G.A.M.M.A.: crashes, broken saves, lost items, rank gain.
1.0.1 - Stuck phantoms is no longer selected by default.
1.0.0 - first public release.
