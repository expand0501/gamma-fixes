# GAMMA Fixes

Small fixes for S.T.A.L.K.E.R. Anomaly G.A.M.M.A. and some extra mods, each selectable in the installer.

**[Download](https://github.com/expand0501/gamma-fixes/releases/latest)** and install the zip with Mod Organizer 2.
Put it below the mods it fixes. Safe to add or remove mid-playthrough. No settings.

## Fixes

- **G.A.M.M.A. UI: faction prices error** — Removes the "faction_stocks" script error on every start. Prices stay as they were. Author: Expand.
- **Hideout Furniture: radio "File not found"** — The placed radio reads only .ogg files. Author: Expand.
- **Tasks Guide Spot: wrong map tooltip** — Guide NPC markers show the offer text, not unrelated PDA tips. Includes the blue map marker. Author: Expand (original Tasks Guide Spot by SaloEater).
- **Tasks QoL Pack: "nil" in fetch tasks** — Fetch task descriptions name the giver, place and item. Author: Expand.
- **Task turn-in dialog crash** — Prevents a crash when a task turn-in dialog has no NPC reply. Author: Dorn (D.O.G.M.A).
- **Voiced Actor Refined: companion error** — No error when a companion squad has no valid commander. Author: Dorn (D.O.G.M.A).
- **Autolooter: leftovers after first key press** — The Autolooter waits for disassembled parts before taking everything. Author: Expand.
- **Weapon Cover Tilt: jiggle during animations** — No weapon jiggle and rattle near walls during ammo check and similar animations. Author: Expand.
- **NPC grenade shouts: more than one line** — NPCs use all grenade voice lines, not always the first. Author: original author unknown (NPCs_Grenade_Sound_Logic_Fixed).
- **Useful Idiots: level transition error** — safe_bone_pos never errors on level transitions. Author: lulnope.
- **Actor Damage Balancer: Sandstone and Thistle** — No broken saves after a kill with two Sandstones on the belt. No crash when a grenade hits a mutant with Thistle on the belt: Thistle now treats grenades like any other hit. Author: Expand.
- **Soulslike: crash at death and on load** — No crash when a mutant or an anomaly finishes you after stalkers did most of the damage. No crash when loading a save made before you recovered your hidden items. Author: Expand.
- **Artefact interception tasks: crash on accept** — If the artefact carrier is already gone, the task picks another one. If there is nobody to pick, the task fails instead of crashing the game. Author: Expand.
- **Stripping a jammed weapon: crash** — No crash when the Autolooter or Dot Marks strips a jammed weapon. Author: Expand.
- **Hideout Furniture Expansion: big stove loses items** — Picking up the big stove moves everything stored in it to your inventory. Items lost earlier do not come back. Author: Expand.
- **Emissions: killed squads count as dead** — Quests notice when an emission or a psi storm kills their squad. Author: Expand.
- **Lighthouse: no teleport to crows in emissions** — Crows killed by an emission or a psi storm no longer teleport you when Lighthouse is on the belt. Author: Expand.
- **Rank gain no longer fades** — Rank rewards no longer shrink with every event until the next load. Your rank grows faster than before. Author: Expand.
- **Craft From Stashes: worn artefacts in the artefact kit** — The artefact kit no longer lists artefacts on your belt, so it cannot use them up. Author: Expand.
- **PDA Taskboard: tasks taken twice** — A task you already have, or just finished, can no longer be taken again from an old list. Author: Expand.
- **Cancelled tasks can be taken again** — 45 tasks clean up properly when you cancel them: no stuck or instantly failed retakes, no tasks that never come back. Cancelling still costs no goodwill. Also fixes a rare load crash of the pump station defence. Author: Expand.
- **Ashot and Yar: missing reward** — The delivery quest pays its reward after 7 or 8 trips too: money and a random pistol, light outfit or helmet. Author: Expand.
- **Kuznetsov: missing reward for documents** — Each document you bring to Kuznetsov gives 50 to 250 goodwill with the army. Before, it gave nothing. Author: Expand.
- **SafeSpawn: NPCs moved back after a load** — NPCs held during a save are no longer put back near the arrival point by every later save. Author: Expand.
- **Milspec PDA: lost kill markers** — Kill markers stay when you change options while the body or the killer is far away. Author: Expand.
- **Fair Fast Travel: disguise option switched off** — A timed trip no longer switches off the disguise option for staying too long near NPCs. If it is already off, turn it on again once. Author: Expand.
- **Hideout Furniture: free batteries** — A battery dragged on furniture is used up. Before, you kept it and got the old one as well. Author: Expand.
- **Black Jack: a lost hand costs double** — A lost hand takes the bet once. Author: Expand.
- **Powered Exos: Tank supply does nothing** — The Tank supply protects while it is active: half damage from bullets, a tenth from claws and knives. This makes exosuits with it much stronger. Author: Expand.
- **IntroScreenAddon: missing intro sound** — No "File not found" when the intro sounds are not installed. Author: Expand.
- **Brutal Handwork + Mouse Wheel Weapon Control** — The weapon is no longer raised and lowered at once with a detector out. Author: Expand.
- **Stuck phantoms** — Enable only if you actually run into stuck phantoms: recent engine versions have probably fixed this already. Removes a phantom when hit, or after it stays on top of you. Author: original author unknown (Phantoms_Fix_v3).

Bugs: open an issue with your `xray_*.log`.

---

## По-русски

Небольшие исправления для G.A.M.M.A. и дополнительных модов; нужные выбираются в установщике.

- **G.A.M.M.A. UI: faction prices error** — Убирает ошибку скрипта "faction_stocks" при каждом запуске. Цены не меняются. Автор: Expand.
- **Hideout Furniture: radio "File not found"** — Радиоприёмник читает только файлы .ogg. Автор: Expand.
- **Tasks Guide Spot: wrong map tooltip** — Метки проводников показывают текст предложения, а не посторонние сообщения КПК. С синей меткой на карте. Автор: Expand (original Tasks Guide Spot by SaloEater).
- **Tasks QoL Pack: "nil" in fetch tasks** — В описаниях заданий на доставку указаны заказчик, место и предмет вместо "nil". Автор: Expand.
- **Task turn-in dialog crash** — Предотвращает вылет, когда в диалоге сдачи задания у NPC нет ответа. Автор: Dorn (D.O.G.M.A).
- **Voiced Actor Refined: companion error** — Нет ошибки, когда у отряда напарников нет командира. Автор: Dorn (D.O.G.M.A).
- **Autolooter: leftovers after first key press** — Автолутер дожидается разобранных деталей и забирает всё с первого нажатия. Автор: Expand.
- **Weapon Cover Tilt: jiggle during animations** — Оружие не дёргается и не гремит у стен во время проверки магазина и похожих анимаций. Автор: Expand.
- **NPC grenade shouts: more than one line** — NPC используют все реплики о гранатах, а не только первую. Автор: original author unknown (NPCs_Grenade_Sound_Logic_Fixed).
- **Useful Idiots: level transition error** — Функция safe_bone_pos больше не вызывает ошибку при переходах между локациями. Автор: lulnope.
- **Actor Damage Balancer: Sandstone and Thistle** — Сохранения больше не ломаются после убийства с двумя «Песчаниками» на поясе. Нет вылета, когда граната попадает в мутанта, а на поясе «Репейник»: теперь он действует на гранаты так же, как на любое другое попадание. Автор: Expand.
- **Soulslike: crash at death and on load** — Нет вылета, когда после урона от сталкеров вас добивает мутант или аномалия. Нет вылета при загрузке сохранения, сделанного до того, как вы вернули спрятанные вещи. Автор: Expand.
- **Artefact interception tasks: crash on accept** — Если переносчика артефакта уже нет, задание выбирает другого. Если выбрать некого, задание проваливается, а игра не вылетает. Автор: Expand.
- **Stripping a jammed weapon: crash** — Нет вылета, когда автолутер или Dot Marks разбирает заклинившее оружие. Автор: Expand.
- **Hideout Furniture Expansion: big stove loses items** — Когда вы поднимаете большую плиту, всё её содержимое переходит в ваш инвентарь. Потерянные раньше вещи не вернутся. Автор: Expand.
- **Emissions: killed squads count as dead** — Задания замечают, что их отряд погиб от выброса или пси-шторма. Автор: Expand.
- **Lighthouse: no teleport to crows in emissions** — Вороны, погибшие от выброса или пси-шторма, больше не телепортируют вас, если на поясе «Маяк». Автор: Expand.
- **Rank gain no longer fades** — Награды к рангу больше не уменьшаются с каждым событием до следующей загрузки. Ранг растёт быстрее, чем раньше. Автор: Expand.
- **Craft From Stashes: worn artefacts in the artefact kit** — Набор для артефактов больше не показывает артефакты с пояса и не может их израсходовать. Автор: Expand.
- **PDA Taskboard: tasks taken twice** — Задание, которое у вас уже есть или которое вы только что выполнили, больше нельзя взять повторно из старого списка. Автор: Expand.
- **Cancelled tasks can be taken again** — 45 заданий правильно завершаются при отмене: повторно взятые задания не зависают и не проваливаются сразу, а отменённые снова появляются. Отношения при отмене по-прежнему не портятся. Также исправлен редкий вылет при загрузке после обороны насосной станции. Автор: Expand.
- **Ashot and Yar: missing reward** — Задание с доставками платит и после 7 или 8 рейсов: деньги и случайный пистолет, лёгкий костюм или шлем. Автор: Expand.
- **Kuznetsov: missing reward for documents** — Каждый документ, принесённый Кузнецову, даёт от 50 до 250 отношения с военными. Раньше он не давал ничего. Автор: Expand.
- **SafeSpawn: NPCs moved back after a load** — NPC, задержанные во время сохранения, больше не возвращаются к точке прибытия при загрузке более поздних сохранений. Автор: Expand.
- **Milspec PDA: lost kill markers** — Метки убийств не пропадают, если менять настройки, когда тело или убийца далеко. Автор: Expand.
- **Fair Fast Travel: disguise option switched off** — Поездка больше не выключает настройку маскировки, которая следит за долгим пребыванием рядом с NPC. Если она уже выключена, включите её один раз. Автор: Expand.
- **Hideout Furniture: free batteries** — Батарейка, перетащенная на мебель, расходуется. Раньше она оставалась у вас вместе со старой. Автор: Expand.
- **Black Jack: a lost hand costs double** — Проигрыш забирает ставку один раз. Автор: Expand.
- **Powered Exos: Tank supply does nothing** — Режим «Танк» защищает, пока он включён: половина урона от пуль, десятая часть от когтей и ножей. Экзоскелеты с ним становятся намного сильнее. Автор: Expand.
- **IntroScreenAddon: missing intro sound** — Нет ошибки "File not found", если звуки интро не установлены. Автор: Expand.
- **Brutal Handwork + Mouse Wheel Weapon Control** — Оружие больше не поднимается и опускается одновременно с детектором в руках. Автор: Expand.
- **Stuck phantoms** — Включайте, только если у вас действительно застревают фантомы: в новых версиях движка это, скорее всего, уже исправлено. Убирает фантома при попадании или если он застрял вплотную к вам. Автор: original author unknown (Phantoms_Fix_v3).

License: CC BY-NC-SA 4.0 (see LICENSE). Fixes by other authors are included with permission.
