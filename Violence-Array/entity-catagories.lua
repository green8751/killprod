require("functions.functions")

-- catagories of entities
function types(mode)
    local types = {}
    
    types["small"] = 1
    types["medium"] = 3
    types["big"] = 9
    types["behemoth"] = 18
    types["biter"] = 1
    types["spitter"] = 1
    types["nest"] = 15
    types["worm"] = 3

    if checkmod("space-age", mode) then
        types["demolisher"] = 100
        types["pentapod-s"] = 2
        types["pentapod-m"] = 3
        types["pentapod-l"] = 6
        types["strafer"] = 8
        types["stomper"] = 10
        types["wriggler"] = 2
        types["premature"] = 0.2
        types["raft"] = 10
        types["pentapod-t"] = 0.5
    end

    if checkmod("bobenemies", mode) then
        types["big"] = 6
        types["huge"] = 12
        types["giant"] = 24
        types["titian"] = 48
        types["behemoth"] = 96
        types["leviathian"] = 192
        types["devitalized"] = 0.5
        types["super"] = 5
        types["nest"] = 20
        types["piercing"] = 1.5
        types["electric"] = 1.5
        types["acid"] = 1.5
        types["explosive"] = 1.5
        types["poison"] = 1.5
        types["fire"] = 1.5
    end

    if not mode then
        for i, v in pairs(types) do
            ---@diagnostic disable-next-line: assign-type-mismatch
            types[i] = settings.global["KP-" .. i].value
        end
    end

    return types
end