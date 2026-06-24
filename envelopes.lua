---@diagnostic disable: undefined-global
TaoistTalismans = TaoistTalismans or {}
TT = TaoistTalismans

TT.TALISMAN_SET = TT.TALISMAN_SET or "Talisman"
TT.TALISMAN_ENVELOPE_ATLAS = TT.TALISMAN_ENVELOPE_ATLAS or "talisman_envelopes"

-- Golden-yellow gameplay backdrop used while opening Talisman Envelopes.
-- These are RGBA values; the alpha matters because Balatro's ease_colour iterates over 4 channels.
TT.TALISMAN_ENVELOPE_BACKGROUND_C = TT.TALISMAN_ENVELOPE_BACKGROUND_C or { 0.92, 0.78, 0.24, 1.00 }
TT.TALISMAN_ENVELOPE_BACKGROUND_L = TT.TALISMAN_ENVELOPE_BACKGROUND_L or { 0.98, 0.88, 0.45, 1.00 }
TT.TALISMAN_ENVELOPE_BACKGROUND_D = TT.TALISMAN_ENVELOPE_BACKGROUND_D or { 0.55, 0.42, 0.08, 1.00 }

local function tt_merge_missing(dst, src)
    dst = dst or {}
    for k, v in pairs(src or {}) do
        if dst[k] == nil then dst[k] = v end
    end
    return dst
end

-- Sprite sheet positions are 0-indexed, matching the atlas:
-- row 0: small/basic variants, row 1: jumbo/mega variants, row 2: odd/special variants.
local DEFAULT_ENVELOPES = {
    basic1 = {
        name = "Talisman Envelope",
        choices = 3,
        choose = 1,
        cost = 4,
        pos = { x = 0, y = 0 },
        weight = 1,
    },
    basic2 = {
        name = "Talisman Envelope",
        choices = 3,
        choose = 1,
        cost = 4,
        pos = { x = 1, y = 0 },
        weight = 1,
    },
    mini = {
        name = "Mini Talisman Envelope",
        choices = 2,
        choose = 1,
        cost = 3,
        pos = { x = 0, y = 2 },
        weight = 1.5,
    },
    blister = {
        name = "Talisman Blister",
        choices = 1,
        choose = 1,
        cost = 2,
        pos = { x = 2, y = 2 },
        weight = 2,
    },

    jumbo1 = {
        name = "Jumbo Talisman Envelope",
        choices = 5,
        choose = 1,
        cost = 6,
        pos = { x = 0, y = 1 },
        weight = 0.75,
    },
    jumbo2 = {
        name = "Jumbo Talisman Envelope",
        choices = 5,
        choose = 1,
        cost = 6,
        pos = { x = 1, y = 1 },
        weight = 0.75,
    },
    mega = {
        name = "Mega Talisman Envelope",
        choices = 5,
        choose = 2,
        cost = 8,
        pos = { x = 2, y = 1 },
        weight = 0.5,
    },
    mega_jumbo = {
        name = "Mega Jumbo Talisman Envelope",
        choices = 8,
        choose = 3,
        cost = 12,
        pos = { x = 3, y = 1 },
        weight = 0.25,
    },
}

TT.ENVELOPES = tt_merge_missing(TT.ENVELOPES, DEFAULT_ENVELOPES)

TT.ENVELOPE_ORDER = TT.ENVELOPE_ORDER or {
    "basic1",
    "basic2",
    "mini",
    "blister",
    "jumbo1",
    "jumbo2",
    "mega",
    "mega_jumbo",
}

local function tt_int(value, fallback)
    value = tonumber(value)
    if not value then return fallback end
    return math.floor(value)
end

local function tt_envelope_choices(spec)
    local choices = math.max(1, tt_int(spec and spec.choices, 3))
    local choose = math.max(1, tt_int(spec and spec.choose, 1))
    if choose > choices then choose = choices end
    return choices, choose
end

local function tt_envelope_seed(key, i)
    return "tt_envelope_" .. tostring(key) .. "_" .. tostring(i or 1)
end

local function tt_rgba(colour, fallback)
    local c = colour or fallback or { 1, 1, 1, 1 }
    return {
        tonumber(c[1]) or 1,
        tonumber(c[2]) or 1,
        tonumber(c[3]) or 1,
        tonumber(c[4]) or 1,
    }
end

local function tt_safe_ease_colour(target, colour, fallback, delay)
    if not (ease_colour and target and colour) then return end
    pcall(ease_colour, target, tt_rgba(colour, fallback), delay or 0.5)
end

local function tt_ease_talisman_pack_background(spec)
    if not (G and G.C and G.C.BACKGROUND) then return end

    -- This changes the actual pack/gameplay background, not the shop sign/DYN_UI colors.
    tt_safe_ease_colour(G.C.BACKGROUND.C, spec and spec.bg_c or TT.TALISMAN_ENVELOPE_BACKGROUND_C, TT.TALISMAN_ENVELOPE_BACKGROUND_C, spec and spec.bg_delay or 0.5)
    tt_safe_ease_colour(G.C.BACKGROUND.L, spec and spec.bg_l or TT.TALISMAN_ENVELOPE_BACKGROUND_L, TT.TALISMAN_ENVELOPE_BACKGROUND_L, spec and spec.bg_delay or 0.5)
    tt_safe_ease_colour(G.C.BACKGROUND.D, spec and spec.bg_d or TT.TALISMAN_ENVELOPE_BACKGROUND_D, TT.TALISMAN_ENVELOPE_BACKGROUND_D, spec and spec.bg_delay or 0.5)
end

local function tt_random_talisman_key(seed)
    if TT.random_talisman_key then
        return TT.random_talisman_key(seed or "tt_random_talisman")
    end
    return nil
end

local function tt_create_pack_talisman(area, key, i)
    if not create_card then return nil end

    local seed = tt_envelope_seed(key, i)
    local forced_key = tt_random_talisman_key(seed)
    local target_area = area or (G and (G.pack_cards or G.consumeables))

    local ok, card = pcall(create_card, TT.TALISMAN_SET or "Talisman", target_area, nil, nil, true, true, forced_key, "tt_envelope")
    if not ok or not card then
        ok, card = pcall(create_card, TT.TALISMAN_SET or "Talisman", target_area, nil, nil, true, true, nil, "tt_envelope")
    end
    if ok and card and TT.apply_soul_projection_to_consumable then
        TT.apply_soul_projection_to_consumable(card, "tt_envelope_colour_" .. tostring(key) .. "_" .. tostring(i or 1))
    end
    return ok and card or nil
end

function TT.register_talisman_envelopes()
    if not (SMODS and SMODS.Booster) or TT.talisman_envelopes_registered then return end
    TT.talisman_envelopes_registered = true

    if SMODS.Atlas and not TT.talisman_envelope_atlas_registered then
        TT.talisman_envelope_atlas_registered = true
        SMODS.Atlas({
            key = TT.TALISMAN_ENVELOPE_ATLAS,
            path = "talisman_envelopes.png",
            px = 71,
            py = 95,
        })
    end

    for _, key in ipairs(TT.ENVELOPE_ORDER) do
        local spec = TT.ENVELOPES[key]
        if spec and spec.in_pool ~= false and spec.enabled ~= false then
            local choices, choose = tt_envelope_choices(spec)
            local cost = math.max(0, tt_int(spec.cost, 4))

            SMODS.Booster({
                key = "talisman_envelope_" .. key,
                atlas = TT.TALISMAN_ENVELOPE_ATLAS,
                pos = spec.pos or { x = 0, y = 0 },
                cost = cost,
                weight = spec.weight or 1,
                kind = spec.kind or "Talisman",
                group_key = spec.group_key or "k_talisman_envelope",
                config = { extra = choices, choose = choose },
                discovered = spec.discovered ~= false,
                unlocked = spec.unlocked ~= false,

                loc_txt = spec.loc_txt or {
                    name = spec.name or "Talisman Envelope",
                    text = {
                        "Choose {C:attention}#2#{}",
                        "from up to {C:attention}#1#{} Talismans",
                    },
                },

                loc_vars = function(self, info_queue, card)
                    local cfg = (card and card.ability) or self.config or {}
                    local extra = cfg.extra or choices
                    local pick = cfg.choose or choose
                    return { vars = { extra, pick } }
                end,

                create_card = function(self, card, i)
                    return tt_create_pack_talisman(G and G.pack_cards, key, i)
                end,

                ease_background_colour = spec.ease_background_colour or function(self)
                    tt_ease_talisman_pack_background(spec)
                end,

                particles = spec.particles,
                -- Keep the gameplay hand/cards drawn while the envelope is open.
                draw_hand = spec.draw_hand ~= false,
            })
        end
    end
end

function TT.create_talisman_consumable(area, seed)
    if not create_card then return nil end

    local create_seed = seed or "tt_create_talisman"
    local forced_key = tt_random_talisman_key(create_seed)
    local target_area = area or (G and G.consumeables)

    local ok, card = pcall(create_card, TT.TALISMAN_SET or "Talisman", target_area, nil, nil, nil, nil, forced_key, create_seed)
    if not ok or not card then
        ok, card = pcall(create_card, TT.TALISMAN_SET or "Talisman", target_area, nil, nil, nil, nil, nil, create_seed)
    end

    if ok and card and TT.apply_soul_projection_to_consumable then
        TT.apply_soul_projection_to_consumable(card, create_seed .. "_colour")
    end

    return ok and card or nil
end

function TT.grant_random_talisman(seed)
    local area = G and (G.consumeables or G.hand)
    local c = TT.create_talisman_consumable(area, seed or "tt_grant_random_talisman")
    if c and area and area.emplace then area:emplace(c) end
    return c
end

return TT
