GAMMA Error Fixes 0.1.4 by Expand
For S.T.A.L.K.E.R. Anomaly / G.A.M.M.A.

WHAT IT DOES
Removes script errors from the game log (xray_*.log) and fixes fetch task texts, without changing gameplay:

1. G.A.M.M.A. UI, a_faction_prices.script
   "attempt to index global 'faction_stocks' (a nil value)" on every start.
   The script needs a faction_stocks script that doesn't exist in Anomaly or GAMMA, so it never
   worked. This mod replaces it with an empty file: prices stay exactly as they were.

2. 3DSS for GAMMA, zzz_mspizza_Godis_ZoomCalc.script
   "unexpected symbol near '/'" on every start (a C-style comment is a Lua syntax error).
   The script never loaded. This mod replaces it with an empty file: scope zoom stays exactly
   as it was. (Repairing it would switch on untested zoom code.)

3. Hideout Furniture, placeable radio
   "File not found" when a placed radio is created. Radio_Remastered ships two Sound Forge
   files (ClearSky_radio_128.ogg.sfk, ClearSky_radio_130.ogg.sfk) in a radio channel folder,
   and the radio tries to play every file there. This mod makes the radio read .ogg files only.

4. IntroScreenAddon, intro screen
   "File not found" on every game load when the addon's intro sounds (sounds\introscreen\intro\)
   are not installed. This mod skips a missing intro sound (the screen stays silent, as before).
   With the sound files installed it changes nothing.

5. Tasks Guide Spot, guide NPC map tooltip
   Guide markers use the current offer text. A search that sends no offer adds no marker.
   If you disable Tasks Guide Spot, hide zzz_tasks_guide.script in this patch in MO2 too.

6. Tasks QoL Pack, dynamic fetch tasks
   Descriptions such as "<item> (nil) will pay well for a nil" now name the task giver, their
   location and the item. Tasks already taken are corrected too.

INSTALL
Install with MO2 and place it BELOW (= higher priority than) "G.A.M.M.A. UI" (or your copy of
it), "410- 3DSS for GAMMA", and "477- Tasks Guide Spot - SaloEater" in the left pane.
The log shows one line per active fix, tagged [gamma_error_fixes].

COMPATIBILITY
- Replaces a_faction_prices.script and zzz_mspizza_Godis_ZoomCalc.script on purpose (see above).
- No MCM settings, no save data. Safe to install or remove in the middle of a playthrough.

VERSION HISTORY
0.1.4 - Fetch task descriptions no longer show "nil" instead of the giver, place and item.
0.1.3 - Guide NPC map marker (blue) now ships with this mod; Task_Guide_Spot_Blue is no longer needed.
0.1.2 - Preserved the original Tasks Guide Spot escort penalty.
0.1.1 - Fixed unrelated PDA tips showing on guide NPC map markers.
0.1.0 - first version.
