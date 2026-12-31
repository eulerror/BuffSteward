local wow = require("spec.support.wow")

describe("loading the addon", function()
    for _, class in ipairs({ "PALADIN", "PRIEST", "DRUID", "MAGE" }) do
        it("starts for a " .. class, function()
            local ns = wow.loadAddon(class)

            assert.is_nil(ns.dormant)
            assert.equal(ns, BuffSteward)
            assert.equal("1.2.3", ns.version)
        end)
    end

    for _, class in ipairs({ "WARRIOR", "HUNTER", "ROGUE", "SHAMAN", "WARLOCK" }) do
        it("stays asleep for a " .. class, function()
            local ns = wow.loadAddon(class)

            assert.is_true(ns.dormant)
            assert.is_nil(BuffSteward)
            assert.equal(0, wow.frameCount())
        end)
    end
end)
