---@diagnostic disable: undefined-global
TaoistTalismans = TaoistTalismans or {}
TT = TaoistTalismans

TT.TALISMANS = {
    bonus = { name = "Bonus Talisman", pos = {x=0,y=0}, vanilla = "m_bonus", text = {
        "{C:chips}+30{} Chips when scored",
        " ",
        "Stacked effects:",
        "{X:chips,C:white}X2{} Chips",
    }},
    mult = { name = "Mult Talisman", pos = {x=1,y=0}, vanilla = "m_mult", text = {
        "{C:mult}+4{} Mult when scored",
        " ",
        "Stacked effects:",
        "{X:mult,C:white}X1.5{} Mult",
    }},
    wild = { name = "Wild Talisman", pos = {x=2,y=0}, vanilla = "m_wild", text = {
        "Counts as any {C:attention}suit{}",
        " ",
        "Stacked effects:",
        "Counts as any {C:attention}rank{} and any {C:attention}suit{}",
    }},
    glass = { name = "Glass Talisman", pos = {x=3,y=0}, vanilla = "m_glass", text = {
        "{X:mult,C:white}X2{} Mult when scored",
        "{C:green}1 in 4{} chance to burn away",
        " ",
        "Stacked effects:",
        "{X:mult,C:white}X5{} Mult instead",
        "{C:green}1 in 3{} chance to burn away",
    }},
    steel = { name = "Steel Talisman", pos = {x=4,y=0}, vanilla = "m_steel", text = {
        "{X:mult,C:white}X1.5{} Mult while held",
        " ",
        "Stacked effects:",
        "{X:mult,C:white}X1.5{} Mult when scored",
    }},
    stone = { name = "Stone Talisman", pos = {x=5,y=0}, vanilla = "m_stone", text = {
        "{C:chips}+50{} Chips when scored",
        " ",
        "Stacked effects:",
        "{C:mult}+50{} Mult",
    }},
    gold = { name = "Gold Talisman", pos = {x=6,y=0}, vanilla = "m_gold", text = {
        "Earn {C:money}$3{} at",
        "end of round while held",
        " ",
        "Stacked effects:",
        "Earn {C:money}$3{} when scored",
    }},
    lucky = { name = "Lucky Talisman", pos = {x=7,y=0}, vanilla = "m_lucky", text = {
        "{C:green}1 in 5{} chance for {C:mult}+20{} Mult",
        "{C:green}1 in 15{} chance for {C:money}$20{}",
        " ",
        "Stacked effects:",
        "{C:green}1 in 2{} chance for {C:mult}+20{} Mult",
        "{C:green}1 in 5{} chance for {C:money}$20{}",
        "{C:green}1 in 10{} chance for {C:attention}1{} retrigger {C:inactive}(limit 1){}",
    }},
}
TT.TALISMAN_ORDER = {"bonus","mult","wild","glass","steel","stone","gold","lucky"}

-- Atlas layout:
-- x = 0..7 by talisman type in TT.TALISMAN_ORDER
-- y = 0 for base/yellow talismans only.
function TT.talisman_pos(key)
    key = TT.talisman_plain_key and TT.talisman_plain_key(key) or key
    local x = 0
    for i, k in ipairs(TT.TALISMAN_ORDER or {}) do
        if k == key then x = i - 1; break end
    end
    return {x = x, y = 0}
end


TT.TALISMAN_EDITIONS = TT.TALISMAN_EDITIONS or {
    foil = { name = "Foil", text = "{C:chips}X2{} Chips" },
    holo = { name = "Holographic", text = "{X:mult,C:white}X2.25{} Mult" },
    polychrome = { name = "Polychrome", text = "{X:dark_edition,C:white}^1.25{} Mult" },
    negative = { name = "Negative", text = "{C:dark_edition}+1{} slot" },
    refined = { name = "Refined", text = "Does nothing" },
}

function TT.talisman_plain_key(key)
    if not key then return nil end
    key = tostring(key)
    key = key:gsub("^c_tt_talisman_", "")
    key = key:gsub("^tt_talisman_", "")
    key = key:gsub("^talisman_", "")
    key = key:gsub("^c_", "")
    return TT.TALISMANS[key] and key or nil
end

function TT.talisman_center_key(key)
    key = TT.talisman_plain_key(key)
    return key and ("c_tt_talisman_" .. key) or nil
end

function TT.talisman_key_from_seal(seal)
    if type(seal) ~= "string" then return nil end
    local s = tostring(seal)
    local base = s:match("^tt_talisman_(.+)$") or s:match("^talisman_(.+)$")
    return base and TT.talisman_plain_key(base) or nil
end

function TT.registered_talisman_seal_key(key)
    key = TT.talisman_plain_key(key)
    if not key then return nil end

    local candidates = {
        "tt_talisman_" .. key,
        "talisman_" .. key,
    }

    if G and G.P_SEALS then
        for _, candidate in ipairs(candidates) do
            if G.P_SEALS[candidate] then return candidate end
        end
    end

    return "tt_talisman_" .. key
end

function TT.get_talisman(card)
    if not card then return nil end
    local ab = TT.ensure_ability(card)
    if ab and ab[TT.TALISMAN_FIELD] then return ab[TT.TALISMAN_FIELD] end
    local key = TT.talisman_key_from_seal(card.seal)
    if key and not TT.is_joker(card) then
        ab[TT.TALISMAN_FIELD] = { key = key }
        return ab[TT.TALISMAN_FIELD]
    end
    return nil
end

function TT.has_talisman(card, key)
    local t = TT.get_talisman(card)
    if not t then return false end
    key = key and TT.talisman_plain_key(key) or nil
    return not key or t.key == key
end

function TT.is_talisman_consumable(card)
    local key = TT.center_key(card)
    return (type(key) == "string" and key:match("^c_tt_talisman_"))
        or (card and card.ability and card.ability.set == TT.TALISMAN_SET)
        or TT.center_set(card) == TT.TALISMAN_SET
end

function TT.attach_talisman_seal(card, key)
    key = TT.talisman_plain_key(key)
    if not (card and key) then return false end
    if TT.is_joker(card) then return false end

    local t = TT.get_talisman(card)
    local seal = TT.registered_talisman_seal_key(key)
    if card.set_seal and seal then
        local ok = pcall(function() card:set_seal(seal, true, true) end)
        if ok and card.seal == seal then return true end
    end
    if G and G.P_SEALS and G.P_SEALS[seal] then card.seal = seal else card.seal = nil end
    return true
end

function TT.detach_talisman_seal(card)
    if card and TT.talisman_key_from_seal(card.seal) then card.seal = nil end
end

function TT.apply_talisman(card, key, args)
    key = TT.talisman_plain_key(key)
    if not (card and key and TT.TALISMANS[key]) then return false end
    if not TT.is_playing_card(card) then return false end

    args = args or {}

    local ab = TT.ensure_ability(card)
    if not ab then return false end

    local old_seal = card.seal
    local replaced_seal = old_seal and not TT.talisman_key_from_seal(old_seal) or false

    card.seal = nil
    ab[TT.TALISMAN_FIELD] = {
        key = key,
        edition = args.edition,
        created_by = args.created_by,
    }
    TT.attach_talisman_seal(card, key)
    TT.add_status(card, TT.TALISMANS[key].name, G and G.C and G.C.ATTENTION or nil)
    if TT.note_talisman_applied then TT.note_talisman_applied(card, key, replaced_seal) end
    return true
end

function TT.remove_talisman(card)
    if card and card.ability then card.ability[TT.TALISMAN_FIELD] = nil end
    TT.detach_talisman_seal(card)
end

function TT.get_consumable_talisman_data(card)
    if not card then return nil end
    local cfg = card.config and card.config.center and card.config.center.config or {}
    local ab = card.ability or {}
    return { key = ab.talisman_key or cfg.talisman_key, edition = ab.talisman_edition or cfg.talisman_edition }
end

function TT.apply_talisman_from_consumable(target, consumable)
    local data = TT.get_consumable_talisman_data(consumable)
    if not (target and data and data.key) then return false end
    return TT.apply_talisman(target, data.key, { edition = data.edition, created_by = TT.center_key(consumable) })
end

function TT.set_talisman_edition(card, edition_key)
    if not (card and TT.TALISMAN_EDITIONS[edition_key]) then return false end
    local t = TT.get_talisman(card)
    if not t then return false end
    t.edition = edition_key
    return true
end

function TT.set_consumable_talisman_edition(card, edition_key)
    if not (TT.is_talisman_consumable(card) and TT.TALISMAN_EDITIONS[edition_key]) then return false end
    card.ability = card.ability or {}
    card.ability.talisman_edition = edition_key
    return true
end

function TT.is_bonus_card(card) return TT.center_key(card) == "m_bonus" end
function TT.is_mult_card(card) return TT.center_key(card) == "m_mult" end
function TT.is_glass_card(card) return TT.center_key(card) == "m_glass" end
function TT.is_gold_card(card) return TT.center_key(card) == "m_gold" end
function TT.is_steel_card(card) return TT.center_key(card) == "m_steel" end
function TT.is_wild_card(card) return TT.center_key(card) == "m_wild" end
function TT.is_stone_card(card) return TT.center_key(card) == "m_stone" end
function TT.is_lucky_card(card) return TT.center_key(card) == "m_lucky" end
function TT.has_wild_talisman(card) return TT.has_talisman(card, "wild") end
function TT.card_has_wild_talisman(card) return TT.has_wild_talisman(card) end
function TT.card_can_be_any_suit(card) return TT.has_wild_talisman(card) or TT.is_wild_card(card) end
function TT.card_can_be_any_rank(card) return TT.has_wild_talisman(card) and TT.is_wild_card(card) end

function TT.is_stacked_talisman(card, key)
    key = TT.talisman_plain_key(key)
    local def = key and TT.TALISMANS and TT.TALISMANS[key]
    return def and def.vanilla and TT.has_talisman(card, key) and TT.center_key(card) == def.vanilla or false
end

function TT.extra_slots_from_talismans(area)
    local total = 0
    if not (area and area.cards) then return total end
    for _, c in ipairs(area.cards) do
        local t = TT.get_talisman(c)
        if t and t.edition == "negative" then total = total + 1 end
    end
    return total
end

local function tt_calc_has_values(ret)
    return type(ret) == "table" and next(ret) ~= nil
end

local function add_modifiers(ret, t)
    if not (type(ret) == "table" and t) then return ret end

    -- Editions/seal colours modify a talisman that already triggered.
    -- This prevents a solo Gold Talisman from "triggering" when scored just
    -- because a Gold colour seal was attached to it.
    if t.edition == "foil" then ret.x_chips = (ret.x_chips or 1) * 2 end
    if t.edition == "holo" then ret.x_mult = (ret.x_mult or 1) * 2.25 end
    if t.edition == "polychrome" then ret.e_mult = (ret.e_mult or 1) * 1.25 end
    return ret
end

local function tt_safe_calc_return(ret)
    return type(ret) == "table" and ret or nil
end

local function strip_non_repetition(ret)
    if not ret then return nil end
    local reps = ret.repetitions
    if not reps then return nil end
    return { repetitions = reps }
end

local function end_of_round_effect(card, context)
    local t = TT.get_talisman(card)
    if not t then return nil end
    local key = t.key
    local stacked = TT.is_stacked_talisman(card, key)

    -- Gold Talisman's base effect is end-of-round while held, not scored.
    if key == "gold" and not stacked and context.cardarea == G.hand then
        return { dollars = 3 }
    end

    return nil
end

local function scored_effect(card, context)
    local t = TT.get_talisman(card)
    if not t then return nil end
    local key = t.key
    local stacked = TT.is_stacked_talisman(card, key)
    local ret = {}

    if key == "bonus" then
        if stacked then ret.x_chips = 2 else ret.chips = 30 end
    elseif key == "mult" then
        if stacked then ret.x_mult = 1.5 else ret.mult = 4 end
    elseif key == "glass" then
        ret.x_mult = stacked and 5 or 2
        if TT.roll("tt_glass_talisman_burn", stacked and 3 or 4) then ret.tt_destroy_talisman = true end
    elseif key == "stone" then
        if stacked then ret.mult = 50 else ret.chips = 50 end
    elseif key == "lucky" then
        if TT.roll("tt_lucky_talisman_mult", stacked and 2 or 5) then ret.mult = (ret.mult or 0) + 20 end
        if TT.roll("tt_lucky_talisman_money", stacked and 5 or 15) then ret.dollars = (ret.dollars or 0) + 20 end
        if stacked and TT.roll("tt_lucky_talisman_retrigger", 10) then ret.repetitions = 1 end
    elseif key == "gold" then
        if stacked then ret.dollars = 3 end
    elseif key == "steel" then
        if stacked then ret.x_mult = 1.5 end
    end

    if tt_calc_has_values(ret) then
        if stacked and TT.note_stacked_talisman_scored then TT.note_stacked_talisman_scored(card, key, context) end
        add_modifiers(ret, t)
        return ret
    end
    return nil
end

local function held_effect(card, context)
    local t = TT.get_talisman(card)
    if not t then return nil end
    local key = t.key
    local stacked = TT.is_stacked_talisman(card, key)
    local ret = {}

    if key == "steel" then
        if stacked then ret.repetitions = 1 else ret.x_mult = 1.5 end
    elseif key == "gold" then
        if stacked then ret.repetitions = 0 end
    end

    if context and context.repetition then return strip_non_repetition(ret) end
    return next(ret) and ret or nil
end

function TT.schedule_talisman_burn(card)
    if not card then return end
    local ab = TT.ensure_ability(card)
    if not ab or ab.tt_talisman_burn_queued then return end
    ab.tt_talisman_burn_queued = true
    local function burn_now()
        if card and card.ability then
            card.ability.tt_talisman_burn_queued = nil
            if TT.has_talisman(card) then
                if TT.note_talisman_burn then TT.note_talisman_burn(card) end
                TT.remove_talisman(card)
                TT.add_status(card, "Talisman burned", G and G.C and G.C.RED or nil)
            end
        end
        return true
    end
    if G and G.E_MANAGER and Event then
        G.E_MANAGER:add_event(Event({ trigger = "after", delay = 0.15, func = burn_now }))
    else
        burn_now()
    end
end

function TT.card_calculate_talisman(card, context)
    if not (card and context and TT.has_talisman(card)) then return nil end

    local ab = TT.ensure_ability(card)
    if not ab then return nil end

    if ab.tt_talisman_calculating then return nil end
    ab.tt_talisman_calculating = true

    local ret = nil

    if TT.is_playing_card(card) then
        if context.main_scoring and context.cardarea == G.play then
            if TT.note_scoring_hand and not context.tt_talisman_achievements_checked then
                context.tt_talisman_achievements_checked = true
                TT.note_scoring_hand(context)
            end
            ret = scored_effect(card, context)

        elseif context.main_scoring and context.cardarea == G.hand then
            ret = held_effect(card, context)

        elseif context.end_of_round and context.cardarea == G.hand then
            local t = TT.get_talisman(card)

            -- Prevent Gold Talisman from paying twice if both the seal
            -- calculate and another hook call this function.
            if t and t.key == "gold" and not TT.is_stacked_talisman(card, "gold") then
                if ab.tt_gold_talisman_paid_eor then
                    ab.tt_talisman_calculating = nil
                    return nil
                end

                ret = end_of_round_effect(card, context)

                if ret and ret.dollars then
                    ab.tt_gold_talisman_paid_eor = true
                end
            else
                ret = end_of_round_effect(card, context)
            end

        elseif context.repetition and (context.cardarea == G.play or context.cardarea == G.hand) then
            local source = scored_effect(card, context) or held_effect(card, context)
            ret = strip_non_repetition(source)
        end
    end

    if ret and ret.tt_destroy_talisman then
        ret.tt_destroy_talisman = nil
        TT.schedule_talisman_burn(card)
    end

    ab.tt_talisman_calculating = nil
    return tt_safe_calc_return(ret)
end

function TT.merge_talisman_calc(base, extra)
    if type(extra) ~= "table" then return type(base) == "table" and base or nil end
    if type(base) ~= "table" then return extra end
    for _, k in ipairs({"chips", "mult", "dollars", "repetitions"}) do
        if extra[k] ~= nil then base[k] = (base[k] or 0) + extra[k] end
    end
    for _, k in ipairs({"x_chips", "x_mult", "e_mult"}) do
        if extra[k] ~= nil then base[k] = (base[k] or 1) * extra[k] end
    end
    for k, v in pairs(extra) do if base[k] == nil then base[k] = v end end
    return base
end

local function edition_table(edition_key)
    if edition_key == "foil" then return {foil = true} end
    if edition_key == "holo" or edition_key == "holographic" then return {holo = true} end
    if edition_key == "polychrome" then return {polychrome = true} end
    if edition_key == "negative" then return {negative = true} end
    if edition_key == "refined" then return {tt_refined = true} end
    return nil
end

function TT.apply_edition_to_target(target, edition_key)
    if TT.is_talisman_consumable(target) then return TT.set_consumable_talisman_edition(target, edition_key) end
    if TT.has_talisman(target) then return TT.set_talisman_edition(target, edition_key) end
    local ed = edition_table(edition_key)
    if target and ed and target.set_edition then target:set_edition(ed, true); return true end
    if target and ed then target.edition = ed; return true end
    return false
end

function TT.random_talisman_base_key(seed)
    local pool = {}
    for _, key in ipairs(TT.TALISMAN_ORDER or {}) do
        if TT.TALISMANS[key] then pool[#pool + 1] = key end
    end
    if #pool == 0 then return "bonus" end
    local safe_seed = (type(seed) == "string" or type(seed) == "number") and tostring(seed) or "tt_random_talisman"
    if pseudorandom_element and pseudoseed then return pseudorandom_element(pool, pseudoseed(safe_seed)) end
    return pool[math.random(#pool)]
end

function TT.random_talisman_key(seed)
    return TT.talisman_center_key(TT.random_talisman_base_key(seed))
end

local function talisman_loc_text(def)
    local out = {"Apply to {C:attention}1{} selected", "playing card"}
    for _, line in ipairs(def.text or {}) do out[#out + 1] = line end
    return out
end

function TT.talisman_display_name(talisman)
    if not talisman then return "Talisman" end
    local def = TT.TALISMANS[talisman.key]
    local name = def and def.name or "Talisman"
    if talisman.edition and TT.TALISMAN_EDITIONS[talisman.edition] then name = TT.TALISMAN_EDITIONS[talisman.edition].name .. " " .. name end
    return name
end

function TT.register_talisman_type()
    if SMODS and SMODS.Atlas and not TT.talisman_atlas_registered then
        TT.talisman_atlas_registered = true
        SMODS.Atlas({ key = TT.TALISMAN_ATLAS_KEY, path = TT.TALISMAN_ATLAS_PATH, px = TT.TALISMAN_ATLAS_PX, py = TT.TALISMAN_ATLAS_PY })
    end

    if SMODS and SMODS.Seal and not TT.talisman_seals_registered then
        TT.talisman_seals_registered = true
        for _, key in ipairs(TT.TALISMAN_ORDER or {}) do
            local def = TT.TALISMANS[key]
            if def and not def.framework_only then
                -- Base/yellow seal
                SMODS.Seal({
                    key = "talisman_" .. key,
                    atlas = TT.TALISMAN_ATLAS_KEY,
                    pos = TT.talisman_pos(key, "base"),
                    badge_colour = G and G.C and (G.C.IMPORTANT or G.C.ORANGE) or HEX("F2C14E"),
                    loc_txt = { name = def.name, label = def.name, text = def.text },
                    in_pool = function(self, args) return false end,
                    calculate = function(self, card, context)
                        local ret = TT.card_calculate_talisman(card, context)
                        return type(ret) == "table" and ret or nil
                    end,
                })
            end
        end
    end

    if SMODS and SMODS.ConsumableType and not TT.talisman_type_registered then
        TT.talisman_type_registered = true
        SMODS.ConsumableType({
            key = TT.TALISMAN_SET,
            primary_colour = G and G.C and (G.C.IMPORTANT or G.C.ORANGE) or HEX("F2C14E"),
            secondary_colour = G and G.C and (G.C.MONEY or G.C.YELLOW) or HEX("D89B2B"),
            collection_rows = {4, 4},
            shop_rate = TT.TALISMAN_SHOP_RATE or 0,
            loc_txt = { name = "Talismans", collection = "Talismans" },
        })
    end
end

local function register_one_talisman(key, def)
    if not (SMODS and SMODS.Consumable and key and def) then return end
    SMODS.Consumable({
        key = "tt_talisman_" .. key,
        set = TT.TALISMAN_SET,
        atlas = TT.TALISMAN_ATLAS_KEY,
        pos = TT.talisman_pos(key),
        discovered = true,
        unlocked = true,
        cost = def.cost or 3,
        config = { max_highlighted = 1, talisman_key = key },
        loc_txt = { name = def.name, label = def.name, text = talisman_loc_text(def) },
        loc_vars = function(self, info_queue, card)
            return { vars = {} }
        end,
        can_use = function(self, card)
            local target = TT.highlighted_talisman_target()
            return target and TT.is_playing_card(target) and not TT.is_talisman_consumable(target)
        end,
        use = function(self, card, area, copier)
            local target = TT.highlighted_talisman_target()
            if target and TT.is_playing_card(target) and not TT.is_talisman_consumable(target) then
                TT.apply_talisman(target, key, {
                    edition = card and card.ability and card.ability.talisman_edition or nil,
                })
            end
        end,
    })
end


-- Wild Wild poker hands
-- A "Wild Wild" is a vanilla Wild Card with a Wild Talisman attached.
-- These are intentionally hardcoded now. No config, no presets, no UI.
TT.WILD_WILD_HANDS = TT.WILD_WILD_HANDS or {
    [2] = { key = "wild_wild_2", name = "Dynamite", mult = 4, chips = 50, l_mult = 2, l_chips = 25, visible = false },
    [3] = { key = "wild_wild_3", name = "Mine", mult = 9, chips = 80, l_mult = 3, l_chips = 40, visible = false },
    [4] = { key = "wild_wild_4", name = "Bomb", mult = 16, chips = 120, l_mult = 4, l_chips = 60, visible = false },
    [5] = { key = "wild_wild_5", name = "Rocket", mult = 25, chips = 200, l_mult = 5, l_chips = 90, visible = false },
    [6] = { key = "wild_wild_6", name = "Warhead", mult = 36, chips = 300, l_mult = 6, l_chips = 120, visible = false },
}

function TT.is_wild_wild_card(card)
    return card and TT.is_wild_card(card) and TT.has_wild_talisman(card)
end

function TT.find_wild_wild_cards(hand, needed)
    local found = {}
    for _, card in ipairs(hand or {}) do
        if TT.is_wild_wild_card(card) then
            found[#found + 1] = card
            if #found >= needed then return found end
        end
    end
    return nil
end

function TT.register_wild_wild_hands()
    if not (SMODS and SMODS.PokerHand) or TT.wild_wild_hands_registered then return end
    TT.wild_wild_hands_registered = true

    for count = 2, 6 do
        local spec = TT.WILD_WILD_HANDS[count]
        if spec then
            SMODS.PokerHand({
                key = "tt_" .. spec.key,
                chips = spec.chips,
                mult = spec.mult,
                l_chips = spec.l_chips,
                l_mult = spec.l_mult,
                visible = spec.visible,
                example = {},
                loc_txt = {
                    name = spec.name,
                    description = {
                        "Contains {C:attention}" .. tostring(count) .. "{} Wild Wild cards",
                    },
                },
                evaluate = function(parts, hand)
                    local cards = TT.find_wild_wild_cards(hand, count)
                    if cards and TT.note_wild_wild_hand then TT.note_wild_wild_hand(count) end
                    return cards and { cards } or {}
                end,
            })
        end
    end
end


function TT.register_talismans()
    TT.register_talisman_type()
    TT.register_wild_wild_hands()
    if TT.register_wild_wild_planets then TT.register_wild_wild_planets() end
    if not TT.talisman_consumables_registered then
        TT.talisman_consumables_registered = true
        for _, key in ipairs(TT.TALISMAN_ORDER or {}) do
            register_one_talisman(key, TT.TALISMANS[key])
        end
    end
end

return TT
