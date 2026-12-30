# Game facts GAMMA Fixes relies on

Fact | source | mirror | read 2026-12-30
- `transfer_money` also takes the sum from the receiver; to oneself it takes it twice | `script_game_object_inventory_owner.cpp:714-737` | engine baseline, newest
- Dropping an item the actor does not own is refused by the server with a log line | `xrServer_process_event_reject.cpp` | engine baseline
- Phantoms send no hit callback | `phantom.h:8`, `phantom.cpp:304-313` | engine baseline
- Without other mods a detector is only held beside a slot 2 weapon, knife or bolt | `CustomDevice.cpp:35` | engine baseline
- `actor_on_hud_animation_end` passes the motion name | `HudItem.cpp:227-229` | engine baseline
- An NPC phrase with no legal reply ends the game | `PhraseDialog.cpp:141` | engine baseline
- Leaving a squad sets `group_id` to 65535 | `alife_online_offline_group.cpp:161` | engine baseline
- `check_task` sends "updated" news on every text change unless `dont_send_update_news` is set | `task_objects.script:173-230` | Anomaly 1.5.3
- Before a game is loaded, MCM loads only `*mcm.script` files | `ui_mcm.script`, `gather_options` | installed copy
- All scripts load first, then every `on_game_start` runs | `axr_main.script` | modded exes
