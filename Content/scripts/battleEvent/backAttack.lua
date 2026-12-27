local Base = require("battleEvent/battleEvent")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

function Script:onBeforeAttack(server, battle, unit, other, payload)
    if not unit:isAlive() or not payload then return end
    -- Apply to every attacked target, including secondary targets.
    for _, entry in ipairs(payload.targets or {}) do
        if entry.unit and entry.unit:isAlive() then
            server:addUnitBonus(battle, entry.unit, {
                type = "VULNERABLE_FROM_BACK", val = self.val or 50,
                duration = "UNTIL_BEING_ATTACKED"
            }, false)
        end
    end
end
return Script
