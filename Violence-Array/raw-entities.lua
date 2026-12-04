require("entity-catagories")
-- assign what types impact an entity
-- open side by side with entity catigories while extending

-- types are multiplied togeather.
-- fist type is its "primary" type, which is used to place it in a catagory
local entities = {}
entities["base"] = {
    ["small-biter"] = {"small", "biter"},
    ["small-spitter"] = {"small", "spitter"},
    ["small-worm-turret"] = {"small", "worm"},

    ["medium-biter"] = {"medium", "biter"},
    ["medium-spitter"] = {"medium", "spitter"},
    ["medium-worm-turret"] = {"medium", "worm"},

    ["big-biter"] = {"big", "biter"},
    ["big-spitter"] = {"big", "spitter"},
    ["big-worm-turret"] = {"big", "worm"},

    ["behemoth-biter"] = {"behemoth", "biter"},
    ["behemoth-spitter"] = {"behemoth", "spitter"},
    ["behemoth-worm-turret"] = {"behemoth", "worm"},

    ["biter-spawner"] = {"nest", "devitalized"},
    ["spitter-spawner"] = {"nest", "devitalized"}
}
entities["space-age"] = {
    ["small-demolisher"] = {"demolisher", "small"},
    ["medium-demolisher"] = {"demolisher", "medium"},
    ["big-demolisher"] = {"demolisher", "big"},
    
    ["small-strafer-pentapod"] = {"strafer", "pentapod-s"},
    ["medium-strafer-pentapod"] = {"strafer", "pentapod-m"},
    ["big-strafer-pentapod"] = {"strafer", "pentapod-l"},

    ["small-stomper-pentapod"] = {"stomper", "pentapod-s"},
    ["medium-stomper-pentapod"] = {"stomper", "pentapod-m"},
    ["big-stomper-pentapod"] = {"stomper", "pentapod-l"},

    ["small-wriggler-pentapod"] = {"wriggler", "pentapod-s"},
    ["medium-wriggler-pentapod"] = {"wriggler", "pentapod-m"},
    ["big-wriggler-pentapod"] = {"wriggler", "pentapod-l"},

    ["small-wriggler-pentapod-premature"] = {"premature", "pentapod-s"},
    ["medium-wriggler-pentapod-premature"] = {"premature", "pentapod-m"},
    ["big-wriggler-pentapod-premature"] = {"premature", "pentapod-l"},

    ["gleba-spawner"] = {"raft", "pentapod-s"},
    ["gleba-spawner-small"] = {"raft", "pentapod-t"}
}
entities["bobenemies"] = {
    ["bob-huge-biter"] = {"huge", "biter"},
    ["bob-huge-spitter"] = {"huge", "spitter"},
    ["bob-huge-worm-turret"] = {"huge", "worm"},

    ["giant-huge-biter"] = {"giant", "biter"},
    ["giant-huge-spitter"] = {"giant", "spitter"},
    ["giant-huge-worm-turret"] = {"giant", "worm"},

    ["titian-huge-biter"] = {"titian", "biter"},
    ["titian-huge-spitter"] = {"titian", "spitter"},
    ["titian-huge-worm-turret"] = {"titian", "worm"},

    ["leviathian-huge-biter"] = {"leviathian", "biter"},
    ["leviathian-huge-spitter"] = {"leviathian", "spitter"},
    ["leviathian-huge-worm-turret"] = {"leviathian", "worm"},

    ["bob-0-biter-spawner"] = {"nest", "devitalized"},
    ["bob-0-spitter-spawner"] = {"nest", "devitalized"},
    ["bob-biter-spawner"] = {"nest"},
    ["bob-spitter-spawner"] = {"nest"},
    ["bob-super-spawner"] = {"nest", "super"},
}

-- bulk type assigners
local bulk = {}
bulk["bobenemies"] = {
    ["sizes"] = {"small", "medium", "big", "huge", "giant", "titian", "behemoth", "leviathian"},
    ["elaments"] = {"piercing", "electric", "acid", "explosive", "poison", "fire"},
    ["prefix"] = "bob-"
}

-- bulk entity generation code. look up string constructors to determin if its worth it to design a general constructor, or if each mod should have its own
-- im leaning twords each mod having its own
for i, v in pairs(bulk) do
    if script.active_mods[i] then
        for p, l in pairs(v["elaments"]) do
            for j, k in pairs(v["sizes"]) do
                -- if this is chashing, check for typoes
                -- adds bulk entities to the entities array, add nests
                entities[i]--[[@cast -?]][v["prefix"].. k .."-" .. l .. "-biter"] = {l, k, "biter"}
                entities[i]--[[@cast -?]][v["prefix"].. k .."-" .. l .. "-spitter"] = {l, k, "spitter"}
                entities[i]--[[@cast -?]][v["prefix"].. k .."-" .. l .. "-worm-turret"] = {l, k, "worm"}
            end
            -- nests. not worth looping this atm
            entities[i]--[[@cast -?]]["bob-" .. l .. "-biter-spawner"] = {"nest", l}
            entities[i]--[[@cast -?]]["bob-" .. l .. "-spitter-spawner"] = {"nest", l}
            entities[i]--[[@cast -?]]["bob-0-" .. l .. "-biter-spawner"] = {"nest", l, "devitalized"}
            entities[i]--[[@cast -?]]["bob-0-" .. l .. "-spitter-spawner"] = {"nest", l, "devitalized"}
            entities[i]--[[@cast -?]]["bob-" .. l .. "-super-spawner"] = {"nest", l, "super"}
        end
    end
end
-- make for loop where entity names can be modified into elimental, and have elamental name mach whats needed to create them

return entities