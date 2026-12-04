-- formatts a message as a warning
local function warning(message)
    game.print("[font=default-large-bold][color=red]WARNING: " .. message .. "[/color][/font]")
end

function migration_messages(event)
    -- abort if new save or fresh install
    if not event.old_version then return end

    -- check if modlist change was becasue killprod updated, if so, display any update related messages and update stored version
    if helpers.compare_versions("1.7.4", event.old_version) > 0 then
        warning("The settings system has been mearly entirely redone, if you were using Violence Override values your settings your changes have been lost")
        warning("The Science Productivity setting has been changed, your old value has been lost, but in exchange pack and lab productivity have been seperated. You can now have eather or both boosted.")
        if script.active_mods["space-age"] then
            game.print("There has been major default ballence changes for Space Age, your bonuses are likely different.")
        else
            game.print("There has been a minor default ballence change, your bonuses may be different.")
        end
    end
end