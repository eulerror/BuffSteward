-- Starts the addon, and decides whether it should run at all.
local addonName, ns = ...

-- The classes that can put lasting buffs on other players
local BUFFERS = { PALADIN = true, PRIEST = true, DRUID = true, MAGE = true }

-- UnitClass returns the class name in the player's language, and then one
-- that's the same in every language. Only the second is safe to compare.
local _, class = UnitClass("player")
if not BUFFERS[class] then
    -- Every other file checks this first, and stops if it's set
    ns.dormant = true
    return
end

-- Makes the addon visible to /dump, which helps when something looks wrong
BuffSteward = ns

ns.version = C_AddOns.GetAddOnMetadata(addonName, "Version")
