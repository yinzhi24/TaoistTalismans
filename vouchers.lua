---@diagnostic disable: undefined-global
TaoistTalismans = TaoistTalismans or {}
TT = TaoistTalismans

TT.TALISMAN_ALLOWED_BOOSTER_TYPES = TT.TALISMAN_ALLOWED_BOOSTER_TYPES or {
    Tarot = true,
    Spectral = true,
    Talisman = true,
}

function TT.can_spawn_talismans()
    return TT.has_voucher("otherworldly_veil") or (G and G.GAME and G.GAME.tt_otherworldly_veil)
end

function TT.can_spawn_talismans_in_boosters()
    return TT.has_voucher("cultist_ritual") or (G and G.GAME and G.GAME.tt_cultist_ritual)
end

function TT.is_talisman_center(center)
    return center and center.set == (TT.TALISMAN_SET or "Talisman")
end

function TT.is_talisman_allowed_booster_type(_type)
    return TT.TALISMAN_ALLOWED_BOOSTER_TYPES and TT.TALISMAN_ALLOWED_BOOSTER_TYPES[_type] or false
end

function TT.is_shop_consumable_create(_type, area, forced_key)
    return not forced_key
        and G and G.shop_jokers and area == G.shop_jokers
        and (_type == "Tarot" or _type == "Planet" or _type == "Spectral" or _type == "Talisman" or _type == "Consumeables" or _type == "Consumable")
end

function TT.should_force_shop_talisman(_type, area, forced_key)
    return TT.can_spawn_talismans()
        and TT.is_shop_consumable_create(_type, area, forced_key)
        and (pseudorandom and pseudorandom("tt_shop_talisman") or math.random()) < (TT.talisman_shop_rate or 0.18)
end

function TT.should_force_booster_talisman(_type, area, forced_key)
    return TT.can_spawn_talismans_in_boosters()
        and not forced_key
        and G and G.pack_cards and area == G.pack_cards
        and TT.is_talisman_allowed_booster_type(_type)
        and (pseudorandom and pseudorandom("tt_booster_talisman") or math.random()) < (TT.talisman_booster_rate or 0.20)
end

function TT.force_talisman_create_args(_type, forced_key, seed)
    local talisman_key = TT.random_talisman_key(seed)
    if talisman_key then return TT.TALISMAN_SET or "Talisman", talisman_key end
    return _type, forced_key
end

function TT.register_talisman_vouchers()
    if not (SMODS and SMODS.Voucher) or TT.talisman_vouchers_registered then return end
    TT.talisman_vouchers_registered = true

    if SMODS.Atlas and not TT.talisman_voucher_atlas_registered then
        TT.talisman_voucher_atlas_registered = true
        SMODS.Atlas({ key = "vouchers", path = "vouchers.png", px = 71, py = 95 })
    end

    SMODS.Voucher({
        key = "otherworldly_veil", atlas = "vouchers", pos = {x=0,y=0}, cost = 10,
        discovered = true, unlocked = true,
        loc_txt = { name = "Otherworldly Veil", text = { "{C:attention}Talismans{} may", "appear in the {C:attention}Shop{}" } },
        redeem = function(self, card) G.GAME.tt_otherworldly_veil = true end,
    })

    SMODS.Voucher({
        key = "cultist_ritual", atlas = "vouchers", pos = {x=1,y=0}, cost = 10,
        requires = { "v_tt_otherworldly_veil" }, discovered = true, unlocked = true,
        loc_txt = { name = "Cultist Ritual", text = { "{C:attention}Talismans{} may", "appear in {C:tarot}Tarot{} and", "{C:spectral}Spectral{} Packs" } },
        redeem = function(self, card) G.GAME.tt_cultist_ritual = true end,
    })
end

return TT
