---@diagnostic disable: undefined-global

TaoistTalismans = TaoistTalismans or {}
TT = TaoistTalismans
_G.TaoistTalismans = TT
_G.TT = TT

TT.TALISMAN_FIELD = TT.TALISMAN_FIELD or "tt_talisman"
TT.TALISMAN_SET = TT.TALISMAN_SET or "Talisman"
TT.TALISMAN_ATLAS_KEY = TT.TALISMAN_ATLAS_KEY or "talismans"
TT.TALISMAN_ATLAS_PATH = TT.TALISMAN_ATLAS_PATH or "talismans.png"
TT.TALISMAN_ATLAS_PX = TT.TALISMAN_ATLAS_PX or 71
TT.TALISMAN_ATLAS_PY = TT.TALISMAN_ATLAS_PY or 95
TT.MOD_PREFIX = TT.MOD_PREFIX or "tt"

TT.TALISMAN_SHOP_RATE = TT.TALISMAN_SHOP_RATE or 0.18
TT.talisman_shop_rate = TT.talisman_shop_rate or TT.TALISMAN_SHOP_RATE
TT.talisman_booster_rate = TT.talisman_booster_rate or 0.20

function TT.get_center(card) return card and card.config and card.config.center end
function TT.center_key(card) local c = TT.get_center(card); return c and c.key end
function TT.center_set(card) local c = TT.get_center(card); return c and c.set end
function TT.ensure_ability(card) if not card then return nil end; card.ability = card.ability or {}; return card.ability end

function TT.is_joker(card)
    local k = TT.center_key(card)
    return TT.center_set(card) == "Joker" or (card and card.ability and card.ability.set == "Joker") or (type(k) == "string" and k:sub(1, 2) == "j_")
end

function TT.is_playing_card(card)
    if not card or TT.is_joker(card) then return false end
    local k = TT.center_key(card)
    if type(k) == "string" and k:match("^c_tt_talisman_") then return false end
    if card.base or (card.config and card.config.card) then return true end
    return k == "c_base" or (type(k) == "string" and k:sub(1, 2) == "m_")
end

function TT.highlighted_talisman_target()
    local h = G and G.hand and G.hand.highlighted or nil
    if h and #h == 1 then return h[1] end
    return nil
end

function TT.prob_normal()
    return (G and G.GAME and G.GAME.probabilities and G.GAME.probabilities.normal) or 1
end

function TT.roll(seed, odds)
    odds = math.max(1, tonumber(odds) or 1)
    if pseudorandom then return pseudorandom(seed or "tt_talisman_roll") < TT.prob_normal() / odds end
    return math.random() < 1 / odds
end

function TT.add_status(card, text, colour)
    if card and card_eval_status_text then
        card_eval_status_text(card, "extra", nil, nil, nil, { message = text, colour = colour })
    end
end

function TT.voucher_key(key) return "v_tt_" .. key end

function TT.has_voucher(key)
    return G and G.GAME and G.GAME.used_vouchers and G.GAME.used_vouchers[TT.voucher_key(key)]
end

function TT.cryptid_loaded()
    return (SMODS and SMODS.Mods and (SMODS.Mods["Cryptid"] or SMODS.Mods["cryptid"]))
        or rawget(_G, "Cryptid") ~= nil
end

return TT
