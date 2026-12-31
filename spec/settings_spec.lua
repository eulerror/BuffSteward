local wow = require("spec.support.wow")

describe("filling in defaults", function()
    local ns

    before_each(function()
        ns = wow.loadAddon("PALADIN")
    end)

    it("adds a setting that's missing", function()
        local settings = {}
        ns.fillDefaults(settings, { scale = 1 })
        assert.equal(1, settings.scale)
    end)

    it("keeps what the player chose", function()
        local settings = { scale = 1.5 }
        ns.fillDefaults(settings, { scale = 1 })
        assert.equal(1.5, settings.scale)
    end)

    it("keeps a box the player unticked", function()
        local settings = { timers = false }
        ns.fillDefaults(settings, { timers = true })
        assert.is_false(settings.timers)
    end)

    it("keeps settings it doesn't know", function()
        local settings = { fromAnotherVersion = "still here" }
        ns.fillDefaults(settings, { scale = 1 })
        assert.equal("still here", settings.fromAnotherVersion)
    end)

    it("looks inside tables for what's missing", function()
        local settings = { frame = { x = 50 } }
        ns.fillDefaults(settings, { frame = { x = 0, y = 0 } })
        assert.same({ x = 50, y = 0 }, settings.frame)
    end)

    it("copies a table, so the default can't change", function()
        local defaults = { frame = { x = 0 } }
        local settings = {}
        ns.fillDefaults(settings, defaults)

        settings.frame.x = 50
        assert.equal(0, defaults.frame.x)
    end)
end)

describe("loading the settings", function()
    it("starts a new player on the defaults", function()
        local ns = wow.loadAddon("PALADIN")
        wow.finishLoading()

        assert.same(ns.defaults, ns.profile)
        assert.equal(BuffStewardDB.profiles.Default, ns.profile)
    end)

    it("uses the saved table itself, so changes get saved", function()
        local ns = wow.loadAddon("PALADIN")
        local saved = { profiles = { Default = { locked = true } } }
        wow.finishLoading(saved)

        assert.equal(saved.profiles.Default, ns.profile)
        assert.is_true(ns.profile.locked)
    end)

    it("uses the profile this character picked", function()
        local ns = wow.loadAddon("PALADIN")
        local saved = {
            profiles = { Tank = {}, Healer = {} },
            profileKeys = { ["Tester - Home"] = "Tank" },
            defaultProfile = "Healer",
        }
        wow.finishLoading(saved)

        assert.equal(saved.profiles.Tank, ns.profile)
    end)

    it("uses the default profile for a character without a pick", function()
        local ns = wow.loadAddon("PALADIN")
        local saved = {
            profiles = { Tank = {}, Healer = {} },
            profileKeys = { ["Somebody - Home"] = "Tank" },
            defaultProfile = "Healer",
        }
        wow.finishLoading(saved)

        assert.equal(saved.profiles.Healer, ns.profile)
    end)

    it("waits for its own turn", function()
        local ns = wow.loadAddon("PALADIN")
        wow.fire("ADDON_LOADED", "Questie")
        assert.is_nil(ns.profile)
    end)
end)
