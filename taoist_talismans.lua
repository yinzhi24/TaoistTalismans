---@diagnostic disable: undefined-global

-- Taoist Talismans split loader.
-- Load order matters:
-- shared -> talismans -> Wild Wild planets -> content -> systems -> hooks -> registration.

TaoistTalismans = TaoistTalismans or {}
TT = TaoistTalismans
_G.TaoistTalismans = TT
_G.TT = TT

local mod_path = SMODS and SMODS.current_mod and SMODS.current_mod.path or ""

local files = {
    "shared.lua",
    "talismans.lua",
    "planets.lua",
    "vouchers.lua",
    "envelopes.lua",
    "hooks.lua",
    "compat.lua",
}

for _, file in ipairs(files) do
    local path = mod_path .. file
    local ok, err = pcall(function()
        local chunk, load_err = loadfile(path)
        assert(chunk, load_err)
        chunk()
    end)

    if not ok then
        print("[Taoist Talismans] Failed loading " .. file .. ": " .. tostring(err))
    end
end

function TT.register_all()
    if TT.register_talismans then
        TT.register_talismans()
    end

    if TT.register_wild_wild_planets then
        TT.register_wild_wild_planets()
    end

    if TT.register_talisman_vouchers then
        TT.register_talisman_vouchers()
    end

    if TT.register_talisman_envelopes then
        TT.register_talisman_envelopes()
    end

    if TT.install_hooks then
        TT.install_hooks()
    end
end

TT.register_all()

return TT