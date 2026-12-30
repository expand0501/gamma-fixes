-- Each test runs a fix script against stand-ins for the mod it patches (their relevant lines, shortened).
local T = require("harness")

local function core(modules)
	return {
		log = function() end,
		get_module = function(name) return modules[name] end,
		script_exists = function(name) return modules[name] ~= nil end,
		shadow_in_module = function(name, key, value) modules[name][key] = value return true end
	}
end

-- Damage balancer --------------------------------------------------------------------------------------------------
local function balancer(with_tweaks)
	local got = {}
	local pba = {
		add_timed_effect = function(_, f) got[f] = "saved" end,
		add_simple_timed_effect = function(_, f) got[f] = "unsaved" end,
		artefact_on_hit_functions = { af_black_angel = function(_, _, _, _, _, _, who) got.who = who end },
		artefact_props = {}, artefact_on_update_functions = {}
	}
	local tweaks = with_tweaks and { n_event = pba.add_timed_effect, artefact_props = {} } or nil
	T.load_script("zzz_gamma_fixes_damage_balancer", {
		gamma_fixes_core = core({ perk_based_artefacts = pba, momopate_pba_tweaks = tweaks }),
		perk_based_artefacts = pba, momopate_pba_tweaks = tweaks,
		vector = function() return { set = function(_, v) return v end } end
	})
	return pba, tweaks, got
end

T.test("Black Angel: without the Damage Balancer the engine gets the real attacker", function()
	local pba, _, got = balancer(false)
	local who = newproxy()
	pba.artefact_on_hit_functions.af_black_angel(1, 1, {}, {}, 1, 1, who)
	T.eq(got.who, who)
end)

T.test("Black Angel: with the Damage Balancer an unknown bone gives a position", function()
	local pba, _, got = balancer(true)
	pba.artefact_on_hit_functions.af_black_angel(1, 1, {}, {}, 1, 1, { position = function() return "where he stands" end })
	T.eq(got.who:bone_name(nil), nil)
	T.eq(got.who:bone_position(nil), "where he stands")
end)

T.test("Sandstone's heal is not saved, Electron's sprint is", function()
	local _, tweaks, got = balancer(true)
	local boost = 1
	local heal, sprint = function() return boost end, function() return _G.db end
	tweaks.n_event(5, heal)
	tweaks.n_event(25, sprint)
	T.eq(got[heal], "unsaved")
	T.eq(got[sprint], "saved")
end)

-- Action wheel -----------------------------------------------------------------------------------------------------
T.test("Action wheel: a remembered tab that is gone is forgotten, one that exists stays", function()
	local manager = { load_state = function() end }
	function manager:SetTabCount(n) for i = #self.tabs, n + 1, -1 do table.remove(self.tabs, i) end end
	T.load_script("zzz_gamma_fixes_action_wheel", {
		gamma_fixes_core = core({ haru_quick_action_wheel_mcm = { TabManager = manager } })
	})
	manager.tabs, manager.current_tab, manager.temp_tab = { {}, {}, {}, {} }, 1, 4
	manager:SetTabCount(4)
	T.eq(manager.temp_tab, 4)
	manager:SetTabCount(2)
	T.eq(manager.temp_tab, false)
	T.eq(manager.current_tab, 1)
end)

-- Upgrade tooltips -------------------------------------------------------------------------------------------------
local function tooltips(gui)
	local function object(id, section) return { id = function() return id end, section = function() return section end } end
	local objects = { [7] = object(7, "novice_outfit"), [8] = object(8, "wpn_ak74") }
	local m = { selected_obj_section = "wpn_pm", original_inv_upgrades_property_functor_a = function() return "game text" end }
	m.outfit_protection_to_percent_change = function(_, sec, id)
		if not objects[id] then return end
		return ({ novice_outfit = 5 })[sec] + 1 -- a weapon has no such value: error
	end
	m.durability_upgrade_to_condition_loss = function(_, _, id)
		if objects[id] then m.durability_increase = 10 end
		return -10, 100 - m.durability_increase
	end
	local upgrades = { property_functor_a = function(_, name)
		return "value " .. 10 * m[name](1, m.selected_obj_section, m.selected_obj_id)
	end }
	T.load_script("zzz_gamma_fixes_upgrade_tooltips", {
		gamma_fixes_core = core({ better_upgrade_tooltips = m }), inventory_upgrades = upgrades,
		ui_inventory = { GUI = gui }, level = { object_by_id = function(id) return objects[id] end }
	})
	return m, upgrades.property_functor_a
end
local function mechanic(id) return { mode = "repair", upgr = { id = id }, IsShown = function() return true end } end

T.test("Upgrade tooltips: at a mechanic the item in the window counts, not the weapon seen before", function()
	local m, tip = tooltips(mechanic(7))
	m.selected_obj_section, m.selected_obj_id = "wpn_ak74", 8
	T.eq(tip("p", "outfit_protection_to_percent_change"), "value 60")
end)

T.test("Upgrade tooltips: durability works before any item sheet was opened", function()
	local _, tip = tooltips(mechanic(7))
	T.eq(tip("p", "durability_upgrade_to_condition_loss"), "value -100")
	_, tip = tooltips(nil)
	T.eq(tip("p", "durability_upgrade_to_condition_loss"), "value -100")
end)

T.test("Upgrade tooltips: no item at all gives the game's text", function()
	local _, tip = tooltips(nil)
	T.eq(tip("p", "outfit_protection_to_percent_change"), "game text")
end)

-- Artefact interception --------------------------------------------------------------------------------------------
local function intercept(replacement)
	local r = { cancelled = 0, details = 0, spawned = 0, infos = { job_started = true } }
	local m = { target = { job = { id = 1 } }, target_rolled = { job = true }, state = {} }
	local conditions, functors = {}, {}
	conditions.intercept_artifact_check = function() m.target.job = replacement return replacement ~= nil end
	functors.intercept_artifact_task_status_functor = function(_, id) return m.state[id].artifact_id and "original" end
	local effects = {
		spawn_intercept_artifact_artifact = function() r.spawned = r.spawned + 1 m.state.job = { artifact_id = 5 } end,
		dispatch_intercept_artifact_task_details = function() r.details = r.details + 1 end,
		intercept_artifact_cleanup = function(_, _, p) m.state[p[1]] = {} end
	}
	T.load_script("zzz_gamma_fixes_intercept", {
		gamma_fixes_core = core({ tasks_intercept_artifact = m }), xr_conditions = conditions, xr_effects = effects,
		task_status_functor = functors, alife_object = function() end, AC_ID = 0,
		db = { actor = { disable_info_portion = function(_, id) r.infos[id] = nil end } },
		task_manager = { get_task_manager = function()
			return { set_task_cancelled = function() r.cancelled = r.cancelled + 1 end }
		end }
	})
	conditions.intercept_artifact_check(nil, nil, { "job" })
	m.target.job = { id = 1 }
	effects.spawn_intercept_artifact_artifact(nil, nil, { "job" })
	r.status = function() return functors.intercept_artifact_task_status_functor({}, "job") end
	return r
end

T.test("Interception without any carrier: cancelled once, never failed, can be offered again", function()
	local r = intercept(nil)
	T.eq(r.spawned, 0)
	T.eq(r.cancelled, 0) -- not while the task is being given
	T.eq(r.status(), nil)
	T.eq(r.status(), nil)
	T.eq(r.cancelled, 1)
	T.eq(r.infos.job_started, nil)
end)

T.test("Interception with a new carrier: details sent again, task goes on", function()
	local r = intercept({ id = 2 })
	T.eq(r.spawned, 1)
	T.eq(r.details, 1)
	T.eq(r.status(), "original")
	T.eq(r.cancelled, 0)
end)

-- MCM search -------------------------------------------------------------------------------------------------------
T.test("MCM search: special characters are searched as they are, patterns still work", function()
	local mcm = {}
	T.load_script("zzz_gamma_fixes_search_mcm", { gamma_fixes_core = core({ ui_mcm = mcm }) })
	T.eq(mcm.string.find("100% [on]", "["), 6)
	T.eq(mcm.string.find("100% [on]", "%"), 4)
	T.eq(mcm.string.find("abc", "b."), 2)
	T.eq(mcm.string.len("abc"), 3)
end)

return T.run()
