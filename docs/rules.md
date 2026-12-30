# Rules: what must always be true in GAMMA Fixes

Rule | where | origin
- A stand-in table is only given to code that reads it, never to an engine setter or call | `fix_black_angel` | M1, 2026-12-29 (open)
- A fix for mod A that changes functions of mod B is installed only when A is loaded | end of `damage_balancer` | M1 (open)
- A swapped module function changes only the callers that need it | `fix_sandstone` | L1 (open)
- At a mechanic the tooltip functions always get the item in the mechanic window | `upgrade_tooltips` | H1 (open)
- A remembered wheel tab always points to an existing tab (`current_tab`, `temp_tab`) | `action_wheel` | M2 (open)
- Accepting a task never costs goodwill when the task cannot start | `intercept` | M4 (open)
- When an action is skipped, every lock or flag the original releases is released too | `headgear`, `zzzz_alf_patch` | L3, L5 (known limits)
- A readme says "crash" only if it was seen in a log, reproduced or proven in the source | readmes | drop key
