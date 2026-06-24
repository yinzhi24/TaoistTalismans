---@diagnostic disable: undefined-global
TaoistTalismans = TaoistTalismans or {}
TT = TaoistTalismans

-- Wild Wild Planet cards
-- These level the custom Wild Wild poker hands from talismans.lua.
-- They appear in the Planet collection but display a Star badge.

TT.WILD_WILD_PLANETS = TT.WILD_WILD_PLANETS or {
    [2] = {
        key = "sol",
        name = "Sol",
        hand_key = "tt_wild_wild_2",
        count = 2,
        pos = { x = 0, y = 0 },
    },
    [3] = {
        key = "sirius",
        name = "Sirius",
        hand_key = "tt_wild_wild_3",
        count = 3,
        pos = { x = 1, y = 0 },
    },
    [4] = {
        key = "polaris",
        name = "Polaris",
        hand_key = "tt_wild_wild_4",
        count = 4,
        pos = { x = 2, y = 0 },
    },
    [5] = {
        key = "vega",
        name = "Vega",
        hand_key = "tt_wild_wild_5",
        count = 5,
        pos = { x = 3, y = 0 },
    },
    [6] = {
        key = "betelgeuse",
        name = "Betelgeuse",
        hand_key = "tt_wild_wild_6",
        count = 6,
        pos = { x = 4, y = 0 },
    },
}

-- IMPORTANT:
-- Atlas key must be unique. Do NOT use "planets" because that is vanilla's key.
-- The file can still be named planets.png.
TT.WILD_WILD_PLANET_ATLAS_KEY = TT.WILD_WILD_PLANET_ATLAS_KEY or "tt_wild_wild_planets"
TT.WILD_WILD_PLANET_ATLAS_PATH = TT.WILD_WILD_PLANET_ATLAS_PATH or "planets.png"
TT.WILD_WILD_PLANET_ATLAS_PX = TT.WILD_WILD_PLANET_ATLAS_PX or 71
TT.WILD_WILD_PLANET_ATLAS_PY = TT.WILD_WILD_PLANET_ATLAS_PY or 95
TT.WILD_WILD_PLANETS_USE_CUSTOM_ATLAS = true

local function tt_hand_name(count, hand_key)
    if TT.WILD_WILD_HANDS
        and TT.WILD_WILD_HANDS[count]
        and TT.WILD_WILD_HANDS[count].name
    then
        return TT.WILD_WILD_HANDS[count].name
    end

    if G and G.P_HANDS and hand_key
        and G.P_HANDS[hand_key]
        and G.P_HANDS[hand_key].name
    then
        return G.P_HANDS[hand_key].name
    end

    return tostring(count) .. " Wild Wilds"
end

local function tt_hand_state(hand_key)
    if G and G.GAME and G.GAME.hands and hand_key then
        return G.GAME.hands[hand_key]
    end
    return nil
end

local function tt_level_up_custom_hand(card, hand_key)
    if level_up_hand then
        level_up_hand(card, hand_key, nil, 1)
        return true
    end

    local hand = tt_hand_state(hand_key)
    if hand then
        hand.level = (hand.level or 1) + 1
        hand.chips = (hand.chips or 0) + (hand.l_chips or 0)
        hand.mult = (hand.mult or 0) + (hand.l_mult or 0)
        return true
    end

    return false
end

local function tt_update_planet_hand_text(hand_key)
    if not (
        update_hand_text
        and G
        and G.GAME
        and G.GAME.hands
        and G.GAME.hands[hand_key]
    ) then
        return
    end

    local hand = G.GAME.hands[hand_key]

    update_hand_text(
        {
            sound = "button",
            volume = 0.7,
            pitch = 0.8,
            delay = 0.3,
        },
        {
            handname = hand.name or hand_key,
            chips = hand.chips,
            mult = hand.mult,
            level = hand.level,
        }
    )
end

function TT.register_wild_wild_planets()
    if not (SMODS and SMODS.Consumable)
        or TT.wild_wild_planets_registered
    then
        return
    end

    TT.wild_wild_planets_registered = true

    if TT.WILD_WILD_PLANETS_USE_CUSTOM_ATLAS
        and SMODS.Atlas
        and not TT.wild_wild_planet_atlas_registered
    then
        TT.wild_wild_planet_atlas_registered = true

        SMODS.Atlas({
            key = TT.WILD_WILD_PLANET_ATLAS_KEY,
            path = TT.WILD_WILD_PLANET_ATLAS_PATH,
            px = TT.WILD_WILD_PLANET_ATLAS_PX,
            py = TT.WILD_WILD_PLANET_ATLAS_PY,
        })
    end

    for count = 2, 6 do
        local spec = TT.WILD_WILD_PLANETS[count]

        if spec then
            local consumable_def = {
                key = "tt_planet_" .. spec.key,
                set = "Planet",

                badge_colour = G and G.C and G.C.MONEY
                    or HEX("E6B422"),

                set_card_type_badge = function(self, card, badges)
                    badges[#badges + 1] = create_badge(
                        "Star",
                        G and G.C and G.C.MONEY
                            or HEX("E6B422"),
                        G and G.C and G.C.WHITE
                            or HEX("FFFFFF"),
                        1.2
                    )
                end,

                atlas = TT.WILD_WILD_PLANET_ATLAS_KEY,
                pos = spec.pos,

                cost = spec.cost or 3,
                discovered = true,
                unlocked = true,

                config = {
                    hand_type = spec.hand_key,
                    softlock = true,
                },

                loc_txt = {
                    name = spec.name,
                    text = {
                        "Level up",
                        "{C:attention}#1#{}",
                    },
                },

                loc_vars = function(self, info_queue, card)
                    return {
                        vars = {
                            tt_hand_name(
                                spec.count,
                                spec.hand_key
                            ),
                        },
                    }
                end,

                can_use = function(self, card)
                    return tt_hand_state(spec.hand_key) ~= nil
                end,

                use = function(self, card, area, copier)
                    tt_update_planet_hand_text(spec.hand_key)
                    tt_level_up_custom_hand(card, spec.hand_key)

                    if update_hand_text then
                        update_hand_text(
                            { delay = 0 },
                            {
                                mult = 0,
                                chips = 0,
                                handname = "",
                                level = "",
                            }
                        )
                    end
                end,
            }

            SMODS.Consumable(consumable_def)
        end
    end
end

if type(TT.register_talismans) == "function"
    and not TT.wild_wild_planets_register_hooked
then
    TT.wild_wild_planets_register_hooked = true

    local old_register_talismans = TT.register_talismans

    TT.register_talismans = function(...)
        local ret = old_register_talismans(...)
        TT.register_wild_wild_planets()
        return ret
    end
end

return TT