# Review: are the fixes real? (GAMMA Fixes 1.4.0)

2026-12-29/30. Whole mod, commit 6de17ab. Checked against GAMMA 0.9.5 (profile G.A.M.M.A), 0.9.5.1 and dev2 (repository), and
the playing build (profile v43 - 26.12.26). Three finder passes (scripts a-h, scripts i-z, events over all scripts), then one
pass that tried to disprove all 35 suspicions. **Nothing was run in the game.**

**Verdict: fix, then check.** Most fixes repair a real bug and take effect. No fix is wholly mistaken except the drop key.

How shown: **reproduced** = real functions run offline with stand-ins; **source** = plain fact in the code; **read** = by reading only ("likely").

## High
**H1. Better Upgrade Tooltips: the mechanic crash is only partly fixed** (reproduced, on an archived copy of that mod; status: fixed in 1.4.1)
- Hover a durability upgrade at a mechanic without having opened an item sheet before: `durability_upgrade_to_condition_loss`
  adds to `durability_increase` = nil. The fix does not wrap this function.
- Hover a protection upgrade after the last opened item sheet was a weapon: `get_outfit_value` calculates with nil inside the
  original, before the fix can check the result. If the last item was another outfit, the numbers belong to that outfit.
- Fix: hand the tooltip functions the item in the mechanic window, and start `durability_increase` at 0.

## Medium
**M1. Black Angel can crash without Actor Damage Balancer** (new bug of the fix; stand-in table reproduced, crash read; fixed in 1.4.1)
- `fix_black_angel` runs whenever Artefacts Reinvention is there. That mod's own function does `s_hit.draftsman = who`, and `who`
  is now a Lua table. With the Balancer on it is safe (`draftsman = actor`).
- Fix: call it only when `momopate_pba_tweaks` is loaded. The original without the Balancer has no such bug.

**M2. Quick Action Wheel: crash remains through a remembered tab** (reproduced; fixed in 1.4.1)
- Open a high tab with a quick key, lower the tab count in MCM, open the wheel: `temp_tab` is used first and not checked.
- Fix: clear `temp_tab` too when that tab does not exist.

**M3. MCM search: crash remains in the main menu before the first load** (read; fixed in 1.4.1)
- MCM loads only `*mcm.script` files there, so the fix is not active. Fix: rename the script to end in `mcm.script`; try it once in the menu.

**M4. Artefact interception: accepting can cost 200 goodwill** (read; fixed in 1.4.1)
- Carrier gone and no other found: the task fails through its `on_fail` penalty. Fix: cancel the task instead, shortly after accepting.
- With a replacement carrier the offer text still names the old one; the marker is right.

## Low (known limits, except L1)
| No. | Fix | Fault | Shown |
|---|---|---|---|
| L1 | Sandstone | The timer is swapped for the whole module: Electron's 25 s sprint now ends on load (new bug of the fix; **fixed in 1.4.1**) | reproduced |
| L2 | Shotgun unjam | Drop a gun during the unjam, draw a second jammed shotgun: that one is unjammed for free. Check the motion name | read |
| L3 | FDDA headgear | Item gone: its "in use" mark stays; a later item with the same id cannot be used until a load | read |
| L4 | Recycle bin | Bin switched off in MCM, item offline: deleted anyway | read |
| L5 | Autolooter | Body gone during the wait: that id says "still running" until a load. With "delete body" on, a window opened meanwhile is closed | read |
| L6 | Mystery of the Swamps | Retake after a cancel skips the Darkscape scene; an escort who is alive but offline is not released | read |
| L7 | Fetch tasks | Task news "updated" each time a roaming giver changes maps (GAMMA's warfare tasks do the same) | read |
| L8 | Stuck phantoms | The timer is not reset when the phantom moves away | source |
| L9 | Corpse tasks | A stranger's body can pass the "spawned by the task" test if an id is reused | read |
| L10 | Stove | A refused pickup still shows "Picked up object" | source |

## Parts that do nothing
| Part | Why |
|---|---|
| Drop key (whole option) | The server refuses an item the player does not own with a log line; no crash (read) |
| Stuck phantoms, "when hit" | Phantoms send no hit callback (source) |
| Useful Idiots, `safe_bone_pos` | The original has the same fallback; the new one fails in the same case (read) |
| Faction prices on 0.9.5.1 and dev2 | The original file is no longer shipped (source). Useful on 0.9.5 only |
| Emissions on 0.9.5 | The surge script that wins there already passes the squad. Real on 0.9.5.1, dev2 and v43 (source) |
| Lucifer | Guard only: no normal way into the crash found (read) |

## Claims to correct in the readmes
- Emissions: psi storms already told the squad; drop "or a psi storm" there (not in the Lighthouse line).
- Black Jack: a lost hand cost three times the bet, not double; the fix gives exactly one bet (engine source, calculated).
- Recycle bin: items left behind are deleted only within one session on one map.
- Drop key "could crash the game"; Stuck phantoms "when hit".

## Suspected, but the fix is real
- **Nimble's upgrades:** the PKM check tests a weapon name left over from an earlier check and then uses the old gun (reproduced).
  The other weapon checks do refresh the gun.
- **Pump station crash:** fail, retake on the Marshes without leaving, change map (reproduced).
- **Light gem, radiation icon:** both errors are in real game logs; what leads there is unknown.
- **Task dialog:** sell the item in the giver's trade window and pick the "finished" line at once (read, rare).

## Dismissed
Shotgun left jammed by a detector (original crashed there, not worse), taskboard with PDA Expanded, Voiced Actor "too far",
swamps logic never applied, crash when cancelling a corpse task, scopes on guns with other section names, "deadbody" marker.

## Decisions (2026-12-30)
Done in 1.4.1: 1; 2, and Stuck phantoms removed completely (L8 gone); 3 marked for 0.9.5, not selected by default.

1. Fix H1, M1-M4 and L1; the other Low ones stay as known limits.
2. Remove the drop key option and the two dead parts (phantom "when hit", `safe_bone_pos`)?
3. Faction prices: mark it for 0.9.5 only, or remove it?

## Open
- M1: how the engine reacts to the table. M3: one try in the main menu.
- Recycle bin, load on the same map: bin an item, save, load beside the bin; log line "no object for id" = item stays.

## Not covered
- Several target mods are not in the 0.9.5.1 repository mirror; their installed 0.9.5 copies were read.
- Russian readme texts against the English ones. Installer: all listed files exist, none is left out.
