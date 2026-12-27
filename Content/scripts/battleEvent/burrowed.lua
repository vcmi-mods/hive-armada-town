local Base = require("battleEvent/battleEvent")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

function Script:onUnitSpellcast(server, battle, unit, other, payload)
    if not unit:isAlive() then return end
    server:addUnitBonus(battle, unit, {
        type = "FLYING", subtype = "movementTeleporting",
        duration = "N_TURNS", turns = 1
    }, false)
    server:addUnitBonus(battle, unit, {
        type = "STACKS_SPEED", val = -2, stacking = "burrowed",
        duration = "N_TURNS", turns = 1
    }, false)
end
return Script
