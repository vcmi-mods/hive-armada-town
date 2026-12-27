local Base = require("battleEvent/battleEvent")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

function Script:onUnitSpellcast(server, battle, unit, other, payload)
    if not unit:isAlive() then return end
    -- Preserve the old cast-event effect (no spell filter in original JSON).
    server:addUnitBonus(battle, unit, {
        type = "SHOOTER", duration = {"UNTIL_AFTER_ATTACK_SEQUENCE", "N_TURNS"},
        turns = 1
    }, false)
end
return Script
