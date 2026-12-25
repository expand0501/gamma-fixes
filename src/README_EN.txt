GAMMA Fixes 1.2.0 by Expand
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
   Fetch task descriptions name the giver, place and item.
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
   safe_bone_pos never errors on level transitions.
   Author: lulnope
11. Actor Damage Balancer: Sandstone and Thistle
   No broken saves after a kill with two Sandstones on the belt. No crash when a grenade hits a mutant with Thistle on the belt: Thistle now treats grenades like any other hit.
   Author: Expand
12. Soulslike: crash at death and on load
   No crash when a mutant or an anomaly finishes you after stalkers did most of the damage. No crash when loading a save made before you recovered your hidden items.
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
   Kill markers stay when you change options while the body or the killer is far away.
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
1.2.0 - ten new options for base G.A.M.M.A.: cancelled tasks, missing rewards, Tank supply and more.
1.1.0 - nine new options for base G.A.M.M.A.: crashes, broken saves, lost items, rank gain.
1.0.1 - Stuck phantoms is no longer selected by default.
1.0.0 - first public release.
