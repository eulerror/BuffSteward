-- The settings: what they start as, and loading what the player saved.
local addonName, ns = ...
if ns.dormant then return end

-- Players of the old BuffSteward already have these names in their saved
-- settings. Renaming one resets it for everybody.
ns.defaults = {
    frame = { point = "CENTER", x = 0, y = 0, shown = true }, -- where the bar is
    locked = false, -- true stops the bar from being dragged
}

-- Adds the settings that are missing, and leaves the rest alone.
function ns.fillDefaults(settings, defaults)
    for key, value in pairs(defaults) do
        if type(value) == "table" then
            -- Fill a table of the player's own. Handing out the default
            -- itself would let their changes end up in it.
            if type(settings[key]) ~= "table" then settings[key] = {} end
            ns.fillDefaults(settings[key], value)
        elseif settings[key] == nil then
            -- Not "if not settings[key]": a box the player unticked is saved
            -- as false, and that would tick it again
            settings[key] = value
        end
    end
end

-- Settings are kept in named profiles, and characters can share one. Returns
-- the profile this character uses, and makes it if it's new.
local function findProfile(db)
    db.profiles = db.profiles or {}
    db.profileKeys = db.profileKeys or {}

    local character = UnitName("player") .. " - " .. GetRealmName()
    local name = db.profileKeys[character] or db.defaultProfile or "Default"
    db.profiles[name] = db.profiles[name] or {}
    return db.profiles[name]
end

-- WoW reads the saved settings after it has run the addon's files, and then
-- fires ADDON_LOADED. Before that, BuffStewardDB is always empty.
local loader = CreateFrame("Frame")
loader:RegisterEvent("ADDON_LOADED")
loader:SetScript("OnEvent", function(self, _, loadedName)
    -- It fires for every addon, not just this one
    if loadedName ~= addonName then return end
    self:UnregisterEvent("ADDON_LOADED")

    BuffStewardDB = BuffStewardDB or {}
    ns.profile = findProfile(BuffStewardDB)
    ns.fillDefaults(ns.profile, ns.defaults)
end)
