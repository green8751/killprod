function generate_commands()
    commands.add_command("KP-Violence", "prints out violence data", function()
        print_violence()
    end)
    commands.add_command("KP-Detailed-Violence", "prints out violence data for a catagory", function(catagory)
        detailed_violence(catagory)
    end)
    commands.add_command("KP-Violence-Dump", "dumps all violence data to log. needs gui update. also dumps all data to log", function()
        violence_dump()
    end)
    commands.add_command("KP-Violence-Explorer", "opens Violence explorer, incomplete do not use", function()
        violence_explorer()
    end)
end

function print_violence()
    --score variables
    for i, v in pairs(storage.Final_Array) do
        game.print(i .. " Violence = " .. storage[i .. "_score"])
    end
    game.print("total Violence = " .. storage.total_score)
end

function detailed_violence(catagory)
    local total_kills = 0.0
    local total_violence = 0.0
    if not storage.Final_Array[catagory.parameter] then game.print("unknown catagory") return end
    for _1, v in pairs(storage.Final_Array[catagory.parameter]) do
        local kills = 0.0
        for _2, surface in pairs(game.surfaces) do
            kills = kills + game.forces["player"].get_kill_count_statistics(surface).get_input_count(v[1])
        end
        local Violence = kills * v[2]
        game.print(v[1] .." are worth ".. v[2] .." Violence per kill, you have killed ".. kills .." for a total score of ".. Violence)
        total_kills = total_kills + kills
        total_violence = total_violence + Violence
    end
    game.print("the catagory " .. catagory.parameter .. " has a total of ".. total_kills .." kills for a total Violence score of ".. total_violence)
end

function violence_dump()
    -- KP_array_builder()
    local total_kills = 0.0
    local total_violence = 0.0
    for n, i in pairs(storage.Final_Array) do
        log("catagory " .. n .. ", recorded score of " .. storage[n .. "_score"])
        for q, j in pairs(i) do
            local kills = 0.0
            for _, surface in pairs(game.surfaces) do
                kills = kills + game.forces["player"].get_kill_count_statistics(surface).get_input_count(j[1])
            end
            local Violence = kills * j[2]
            log(j[1] .." are worth ".. j[2] .." Violence per kill, you have killed ".. kills .." for a total score of ".. Violence)
            total_kills = total_kills + kills
            total_violence = total_violence + Violence
        end
    end
    log("you have a total of ".. total_kills .." kills for a total Violence score of ".. total_violence)
    log("checkmods datadump: " .. serpent.line(storage.checkmods))
    game.print("All Violence data dumped to log")
end

function violence_explorer()
    game.print("function not built, finish your code midori")
end