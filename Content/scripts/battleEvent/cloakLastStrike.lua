local Base = require("battleEvent/battleEvent")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

function Script:onBeforeAttack(server, battle, unit, other, payload)
    if not unit:isAlive() then return end
    -- The original JSON limiter remains responsible for requiring the cloak spell.
    server:addUnitBonus(battle, unit, {
        type = "BLOCKS_RETALIATION", hidden = true,
        duration = {"STACK_GETS_TURN", "N_TURNS"}, turns = 1
    }, false)
    server:addUnitBonus(battle, unit, {
        type = "STACKS_SPEED", val = 0, hidden = true,
        duration = "ONE_BATTLE", sourceType = "SPELL_EFFECT",
        sourceID = "spell.huntersCloakFaded"
    }, false)
end
return Script
