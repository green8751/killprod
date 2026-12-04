require("Violence-Array.violence_array_builder")
require("functions.commands")
require("functions.migration_messages")

-- KP-Violence requires the the violence score to have been run at least once to work, after the save is made or loaded.
script.on_init(function()
    generate_commands()
    Initialize_Storage()
end)

script.on_load(function()
    generate_commands()
end)

-- script.on_event(defines.events.on_player_created, function(event)
-- end)

script.on_configuration_changed(function(event)
    for i, v in pairs(storage.checkmods) do
        if event.mod_changes[v] then
            game.print("Relevant modlist change detected, recalculating Violence score.")
            Initialize_Storage()
            Violence_Calculation()
            game.print("Recalculation complete.")
            break
        end
    end
    if event.mod_changes.killprod then migration_messages(event.mod_changes.killprod) end
end)

script.on_event(defines.events.on_runtime_mod_setting_changed, function(event)
    if string.match(event.setting, "^KP%-") then
        if event.setting_type == "runtime-global" and event.tick > storage.last_tick then
            game.print("Killprod setting change detected, recalculating")
            storage.Final_Array = (KP_array_builder())
            Violence_Calculation()
            storage.last_tick = event.tick
            game.print("recalculation complete")
        end
    end
end)

-- every 10 seconds get the violence score, and use it to set resurch level
script.on_nth_tick(600, function(event)
    Violence_Calculation()
end)

-- gui stuff. i am in pain
script.on_event(defines.events.on_gui_click, function(event)
    -- do shit
end)

-- function for initilizing storage when needed
function Initialize_Storage()
    storage.last_tick = storage.last_tick or 0
    storage.total_score = storage.total_score or 0.0
    storage.Final_Array, storage.checkmods = KP_array_builder()

    --score variables
    for i, v in pairs(storage.Final_Array) do
        storage[i .. "_score"] = storage[i .. "_score"] or 0
    end
end

local function get_kill_count(array)
    local force = game.forces["player"]
    local kills = 0.0
    for z, i in pairs(array) do
        for _, surface in pairs(game.surfaces) do
            kills = kills + (force.get_kill_count_statistics(surface).get_input_count(i[1]) * i[2])
        end
    end
    --game.print(foe .. " " .. kills .. " worth " .. kills * multi .. " violence")
    return kills
end

-- generate Violence Score, then set resurch levels
function Violence_Calculation()
    storage.total_score = 0.0
    for i, v in pairs(storage.Final_Array) do
        storage[i .. "_score"] = get_kill_count(v)
        storage.total_score = storage.total_score + storage[i .. "_score"]
    end
    
    -- ensure ammo prod bonuses are correct
    if settings.startup["KP-ammo-prod"].value then
        if storage.total_score > 25 then
            game.forces.player.technologies["KP-ammo-prod"].level = math.floor(math.log(storage.total_score/25)/math.log(2)+1)
        else
            game.forces.player.technologies["KP-ammo-prod"].researched = false
        end
    end

    -- ensure damage bonuses are correct
    if settings.startup["KP-bonus-damage"].value then
        if storage.total_score > 20 and settings.startup["KP-bonus-damage"].value then
            game.forces.player.technologies["KP-bonus-damage"].level = math.floor(math.log(storage.total_score/20)/math.log(2)+1)
        else
            game.forces.player.technologies["KP-bonus-damage"].researched = false
        end
    end

    -- ensure science prod bonuses are correct
    if not settings.startup["KP-sci-prod"].value == "off" then
        if storage.total_score > 500 then
            game.forces.player.technologies["KP-sci-prod"].level = math.floor(math.log(storage.total_score/500)/math.log(2)+1)
        else
            game.forces.player.technologies["KP-sci-prod"].researched = false
        end
    end
end