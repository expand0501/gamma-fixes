# GAMMA Fixes by Expand (folder keeps its old name, gamma-error-fixes)

Goal: a public FOMOD collection of small fixes for the mods of GAMMA (other mods: Expanded GAMMA Mod Pack Fixes, `mods\mod-pack-fixes`; Expand, 2026-12-30); each option does nothing when its target mod
is missing. Public repository `expand0501/gamma-fixes`. No MCM, no save data. Log tag `[gamma_fixes]`.

## Layout
- `src/gamedata/` holds every fix (MO2 live link "GAMMA Error Fixes (Claude live)" loads all of them).
- `src/fomod/ModuleConfig.xml` picks files per option (one script per fix; `gamma_fixes_core.script` always installed).
  A new or renamed file must be added there.
  Eight groups on one page by subject, crash fixes first; a fix that changes balance goes into "Changes balance: read first" (Expand, 2026-12-30). The readmes use the same groups and order.
- `zzzz_alf_patch.script` and `wct_animation_fix.script` are maintained here (the standalone mods were retired,
  Expand, 2026-12-25; their cause notes: `CLAUDE.md` in `D:\Claude Mods\_retired-mods\`).
- Credits are required for every fix (Expand, 2026-12-17). Author still unknown: grenade lines.
- Left out on Expand's decision: Busy Hands, squad-target fix, 3DSS zoom fix (all in current GAMMA), Black_FIX,
  Stuck phantoms (fixed in the engine, 2026-12-30), Drop Disassemble On Press (does nothing, 2026-12-30), New Player Experience
  time fix (the modded exes start the time after a load, `true_first_person_death.script`, 2026-12-30).

## Fixes (found 2026-11-17 with `tools\log-triage.ps1`)
1. `a_faction_prices.script` (G.A.M.M.A. UI of 0.9.5 only; 0.9.5.1 and dev2 no longer ship it, so not selected by default): line 16 reads `faction_stocks.*`; no
   `faction_stocks` script exists in vanilla, GAMMA main/dev2, the engine or any installed mod. The chunk aborts there,
   so its price override never ran. Making it work would add trade price changes nobody had -> emptied.
   (It also has `-0,15` for `l10_red_forest`.) `Inventory Lag Fix v3` only text-matches this file (no dependency).
3. `placeable_radio.script` (245- Hideout Furniture): constructor makes `sound_object(folder .. name:sub(1,-5))` for
   every file `getFS():file_list_open("$game_sounds$", folder, FS_ListFiles|FS_RootOnly)` lists (lines 98-104 and
   128-134). `Radio_Remastered.5` ships `ClearSky_radio_128.ogg.sfk` and `_130.ogg.sfk` in
   `anomaly_radio_addon\clear_sky_radio\` -> "File not found" via `aaa_sound_object_patch`. Fix: set
   `placeable_radio.getFS` (shadows the global inside that module only) to a proxy whose `file_list_open` on
   `$game_sounds$` returns a Lua list with only `.ogg` names (same `Size()`/`GetAt()`; real list is `Free()`d after
   copying). Other FS methods pass through. Logs once per folder how many files were ignored.
4. IntroScreenAddon (missing sound) moved to Expanded GAMMA Mod Pack Fixes in 1.4.1-test2, Brutal Handwork + mouse wheel in 1.4.1-test4: not part of GAMMA (Expand, 2026-12-30).
5. `tasks_fetch.script` (463- Tasks QoL Pack): `general_fetch_task` passes only the item, but the descriptions of
   `simulation_task_83`-`100` have three `%s` (giver, place, item) -> "nil" on the task card. Wraps the functor:
   three-blank descriptions get the arguments `general_warfare_fetch_task` passes. PDA Expanded's quest pictures
   wrap the same functor (both pass all arguments).
- Same technique as `status-icons-toggle` (`actor_status.main_hud_shown`). `shadow_in_module` skips when the script
  doesn't exist or another mod already set that key in the module table.

## Fixes added in 1.1.0 (from the base GAMMA review, 2026-12-26)
Cause of each bug: workspace `docs\reviews\2026-12-26-base-gamma-serious-list.md` (rows 1-4, 6, 7, 9-13); design:
`docs\2026-12-26-gamma-fixes-1.1.0-plan.md`. Scripts `zzz_gamma_fixes_<name>.script`:
- `damage_balancer`: `momopate_pba_tweaks.n_event` uses the unsaved timer for functions with local variables (Sandstone); Thistle's ammo lookup never returns nil
  (grenades get the normal effect: half damage plus bleeding). Saves already damaged by Sandstone are not repaired (Expand).
- `soulslike`, `intercept`: need their `configs\unlocalizers\gamma_fixes_*.ltx` (makes `local` names reachable).
  `soulslike.alife` is shadowed for one call to skip the faulty loop: check it when Soulslike updates.
- `jammed_strip` (UI Rework already fixes it), `stove`, `emission_squads`, `crows`, `rank`, `artefact_kit`.
- Rank: the double division by 4 in `game_statistics` stays (may be intended); only the fading is gone.
- `artefact_kit` patches in `actor_on_first_update`, because Craft From Stashes replaces the window in its `on_game_start`.

## Fixes added in 1.2.0 (same review, rows 14-27)
Design: workspace `docs\2026-12-26-gamma-fixes-1.2.0-plan.md`.
- Cancelled tasks: `configs\misc\task\mod_task_manager_zzz_gamma_fixes_cancel.ltx` (45 sections) is generated from the
  tasks' own `on_fail` lines; script part `zzz_gamma_fixes_cancel` (pump station, fate task, `gamma_fixes_stop_defence`).
  When a task mod changes its `on_fail`, compare the section.
- `taskboard`: only info flags of a precondition are checked again; functions like `validate_measure_task` need a dialog.
- `configs\plugins\mod_aysd_gamma_fixes.ltx`: reward tier 4. `barter_army.script`: name fixed by `AH_dialogs.xml`; the amounts
  as army goodwill are Expand's choice (the original script was never found).
- `safespawn`, `kill_markers`, `travel`, `furniture_battery`, `blackjack`.
- `exo_tank`: registered from `exo_powers.on_game_start`, so it runs before `grok_actor_damage_balancer`.

## Fixes added in 1.3.0 (same review, rows 5, 8, 29-32, 34-44, 47-51, 54)
Design and left-out rows: workspace `docs\2026-12-26-gamma-fixes-1.3.0-plan.md`.
- New scripts: `upgrade_tooltips`, `waypoint`, `swamps` (also wraps `nta_utils.enforce_logic`), `stash_task`, `exo_blast`,
  `shotgun_unjam`, `companions`, `headgear`, `injuries`, `action_wheel`, `search_mcm` (name must end in `mcm`: the main menu loads only those),
  `nimble_trade`, `detector`. Extended: `soulslike`, `damage_balancer`, `kill_markers`.
- `nimble_trade` patches the module `NimbleTrade` (that spelling): the engine keeps one copy per spelling.
- Unlocalizers: `swamps`, `headgear`, `detector`, `damage_balancer`, `soulslike`. A renamed `local` in the target mod turns
  the fix off or breaks it: check them when the target updates.
- `swamps`: without both escorts the Darkscape scene is skipped and the task goes on at stage 13.

## Fixes added in 1.4.0 (same review, open findings 81-98)
Verdict per finding (confirmed or guard only): workspace `docs\2026-12-26-gamma-fixes-1.4.0-plan.md`.
- New scripts: `light_gem`, `new_tasks`, `radiation_icon`, `recycle_bin`, `inventory_bars`, `corpse_task`, `anomaly_artefacts`,
  `urgent_orders`. Extended: `headgear` (outfit and backpack too), `damage_balancer` (Black Angel, Lucifer), `idiots`,
  `action_wheel`, `soulslike`, `fetch`. New unlocalizers: `light_gem`, `new_tasks`, `recycle_bin`, `inventory_bars`, `corpse_task`.
- `urgent_orders` brings a task back (gameplay), so it is not selected in the FOMOD; the live link loads it anyway.
- Black Angel: the attacker is passed on as a small table with only `hit`, `bone_name` and `bone_position`, only with the Balancer; check it when
  `momopate_pba_tweaks` uses more of the attacker.

## Decisions
- No MCM: nothing to configure (each fix only removes an error or a broken text). No save data.
- Public from 1.0.0.

## Guide NPC map tooltip (0.1.2)

- 0.1.3: the marker (`gef_guide_task_location`, blue) comes from `src/gamedata/configs/ui/gef_map_spots_task_guide.xml`,
  injected by `modxml_gef_map_spots.script` (DXML). Replaces the separate Task_Guide_Spot_Blue mod (can be removed;
  its `guide_task_location` spot was never used once this mod's `zzz_tasks_guide.script` won). Not verified in game.

- `src/gamedata/scripts/zzz_tasks_guide.script` replaces Tasks Guide Spot's news hook. The guide script's own
  `news_manager.send_tip` call supplies the marker text during `prepare_follower`. Other tips cannot supply it.
- Regression check: field-strip a weapon, then run a guide search that finds a candidate but has no destination.
  No guide marker should be added. For a successful search, the NPC marker should show the offer and disappear
  after leaving that NPC's dialog. Repeat after loading a save. A run that never reaches the failed search is inconclusive.
- Check `v35 - anti-stutter` (UI Rework field-strip tip) and `G.A.M.M.A` (normal guide offer) on a loaded save.
- 2026-12-06: a Lua 5.1 harness reproduced the stale tooltip with SaloEater's original script. The updated hook passed
  failed search, normal offer, penalty parity, dialog cleanup and retry checks with the `prepare_follower` functions
  from Scrunkly's Collection and Tasks QoL Pack. MO2's live link wins in `v35 - anti-stutter`. In-game validation is pending.

## Open items
- Autotest of 2026-12-30 (suite `gfx`, 1.4.1-test1/-test2, `Claude Test`, Quark; workspace `tools/autotest/suites/gfx.md`): about 33 options played,
  most with GAMMA's own function going wrong beside it; no fix failed.
- Base GAMMA (profile `GAMMA Claude Test`, runs 20261230-184625, -184923, 1.4.1-test5): upgrade tooltips, light gem, SafeSpawn, task dialog, waypoint and
  Taskboard passed. MCM search with `[` in the main menu, no save loaded: no crash (Expand, 2026-12-30, 1.4.1-test5, `Claude Test V2`). Black Angel without the Balancer needs no game test (Expand): the fix is not installed then, the offline test covers it.
- `upgrade_tooltips` fits the version GAMMA 0.9.5.1 ships. In the separate 1.1.1 the chosen item is a `local`, so there a gun seen last can still crash (read, not played).
- For Expand's eye and ear: guide marker on the map, grenade lines in a fight. Offline tests: `tests/unit/fixes_test.lua`.
- `fetch`: `mod-check` warns that a giver without a place (`m_game_vertex_id` 65535) would crash `vertex()`; no case known.
- Review 2026-12-29 (`docs/reviews/2026-12-29-real-or-fake-fixes.md`): High, Medium and L1 fixed in 1.4.1, other Low ones are known limits. Rules and
  game facts: `docs/rules.md`, `docs/game-facts.md`.
- 1.0.0 released without an in-game test (Expand, 2026-12-17).
