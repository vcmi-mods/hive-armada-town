local Base = require("battleEvent/battleEvent")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

function Script:onUnitSpellcast(server, battle, unit, other, payload)
    if not unit:isAlive() then return end
    local duration = {"UNTIL_AFTER_ATTACK_SEQUENCE", "N_TURNS"}
    server:addUnitBonus(battle, unit, {
        type = "SPELL_LIKE_ATTACK", subtype = "spell.splitShotHit", val = 0,
        duration = duration, turns = 1
    }, false)
    server:addUnitBonus(battle, unit, {
        type = "GENERAL_ATTACK_REDUCTION", val = 40,
        stacking = "splitShot", effectRange = "ONLY_DISTANCE_FIGHT",
        duration = duration, turns = 1
    }, false)
    server:addUnitBonus(battle, unit, {
        type = "SPELL_BEFORE_ATTACK", subtype = "spell.splitShotFocus", val = 100,
        stacking = "splitShot", addInfo = {0, 1, -1},
        duration = duration, turns = 1
    }, false)
end
return Script
