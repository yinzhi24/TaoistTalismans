---@diagnostic disable: undefined-global
TaoistTalismans = TaoistTalismans or {}
TT = TaoistTalismans

TT.ACHIEVEMENT_ATLAS_KEY = TT.ACHIEVEMENT_ATLAS_KEY or "tt_achievements"
TT.ACHIEVEMENT_ATLAS_PATH = TT.ACHIEVEMENT_ATLAS_PATH or "achievements.png"
TT.ACHIEVEMENT_ATLAS_PX = TT.ACHIEVEMENT_ATLAS_PX or 66
TT.ACHIEVEMENT_ATLAS_PY = TT.ACHIEVEMENT_ATLAS_PY or 66

TT.achievement_state = TT.achievement_state or {
    talismans_applied_this_run = 0,
    glass_talismans_destroyed_this_run = 0,
    scored_plain_card_this_run = false,
    wild_wild_hands_this_run = {},
    stacked_effects_this_blind = 0,
}

local TROPHY_POS = {
    bronze = { x = 3, y = 0 },
    silver = { x = 2, y = 0 },
    gold = { x = 1, y = 0 },
    platinum = { x = 1, y = 1 },
}

local function get_trophy_pos(a)
    return TROPHY_POS[a.rank] or TROPHY_POS.bronze
end

TT.ACHIEVEMENTS = {
    -- Bronze
    { key = "gift_from_lord", rank = "bronze", name = "A Gift From the Lord!", text = { "Apply your first {C:attention}Talisman{}." } },
    { key = "two_fold", rank = "bronze", name = "Two Fold", text = { "Play a card with a", "{C:attention}stacked Talisman{} effect." } },
    { key = "stacked", rank = "bronze", name = "Stacked", text = { "Play a scoring hand with", "{C:attention}5{} cards with Talismans." } },
    { key = "more_merrier", rank = "bronze", name = "The More, the Merrier", text = { "Apply {C:attention}10{} Talismans", "in a single run." } },
    { key = "whoopsies", rank = "bronze", name = "Whoopsies!", text = { "Destroy {C:attention}5{} Glass Cards", "with Talismans in a single run." } },

    { key = "retirement_bonus", rank = "bronze", name = "Retirement Bonus", text = { "Play a hand containing", "{C:attention}5{} scored stacked Bonus Cards." } },
    { key = "steel_temu", rank = "bronze", name = "Steel Cards from Temu", text = { "Play a hand containing", "{C:attention}5{} scored stacked Mult Cards." } },
    { key = "extra_crispy", rank = "bronze", name = "Extra Crispy", text = { "Play a hand containing", "{C:attention}5{} scored stacked Glass Cards." } },
    { key = "stalest_stone", rank = "bronze", name = "Stalest Stone Statue", text = { "Play a hand containing", "{C:attention}5{} scored stacked Stone Cards." } },
    { key = "lead_leader", rank = "bronze", name = "Lead (Pb) Leader", text = { "Play a hand containing", "{C:attention}5{} scored stacked Steel Cards." } },
    { key = "shiniest_gold", rank = "bronze", name = "Shiniest Gold", text = { "Play a hand containing", "{C:attention}5{} scored stacked Gold Cards." } },
    { key = "gambler_never_quit", rank = "bronze", name = "The Gambler that Never Quit", text = { "Play a hand containing", "{C:attention}5{} scored stacked Lucky Cards." } },

    -- Secret Bronze
    { key = "replace_seal_with_talisman", rank = "bronze", secret = true, name = "I Don't Want to Play With You Anymore", text = { "Replace a Seal with", "a Talisman." } },
    { key = "liberator", rank = "bronze", secret = true, name = "Liberator", text = { "Replace a Talisman", "with a Seal." } },

    -- Silver
    { key = "supernatural_apprentice", rank = "silver", name = "Supernatural Apprentice", text = { "Complete all", "{C:attention}Bronze{} achievements." } },
    { key = "so_thats", rank = "silver", name = "So That's What It Does!", text = { "Play any secret hand", "involving {C:attention}Wild Wild{} cards." } },
    { key = "super_flush_five", rank = "silver", name = "Super Flush Five", text = { "Play a {C:attention}Flush Five{}", "using only stacked effects." } },
    { key = "talisman_collector", rank = "silver", name = "Talisman Collector", text = { "Own at least one card of", "every Talisman type in a single run." } },
    { key = "double_trouble", rank = "silver", name = "Double Trouble", text = { "Trigger {C:attention}10{} stacked Talisman", "effects in a single hand." } },
    { key = "one_with_flow", rank = "silver", name = "One With the Flow", text = { "Upgrade any {C:attention}Wild Wild{}", "hand to Level {C:attention}10{}." } },
    { key = "by_power_satan", rank = "silver", name = "By the Power of Satan", text = { "Win any run without scoring", "cards that lack Talismans." } },
    { key = "heavy_metal_lover", rank = "silver", name = "Heavy Metal Lover", text = { "Play only scored {C:attention}Gold Steel{}", "or {C:attention}Steel Gold{} cards." } },
    { key = "indestructible", rank = "silver", name = "Indestructible", text = { "Play only scored {C:attention}Steel Stone{}", "or {C:attention}Stone Steel{} cards." } },
    { key = "real_lovers", rank = "silver", name = "The Real Lovers", text = { "Play only scored {C:attention}Mult Bonus{}", "or {C:attention}Bonus Mult{} cards." } },

    -- Secret Silver
    { key = "jack_of_all_trades", rank = "silver", secret = true, name = "Jack of All Trades", text = { "Complete every stacked", "Enhancement mastery achievement." } },

    -- Gold
    { key = "celestial_intern", rank = "gold", name = "Celestial Intern", text = { "Complete all", "{C:attention}Silver{} achievements." } },
    { key = "ultra_flush_five", rank = "gold", name = "Ultra Flush Five", text = { "Play a Flush Five with the same", "exact cards and stacked effects." } },
    { key = "professional_exorcist", rank = "gold", name = "Professional Exorcist", text = { "Win a {C:attention}Gold Stake{} run with", "a deck full of Talismans." } },
    { key = "beyond_fate", rank = "gold", name = "Beyond Fate", text = { "Play every Wild Wild hand", "from {C:attention}2{} through {C:attention}6{} in one run." } },
    { key = "stars_aligned", rank = "gold", name = "The Stars Have Aligned", text = { "Play a {C:attention}Wild Wild Six{}." } },
    { key = "how_did_we_get_here", rank = "gold", name = "How Did We Get Here?", text = { "Play a hand containing", "every Enhancement." } },

    -- Secret Gold
    { key = "picky_fashion", rank = "gold", secret = true, name = "Picky Fashion", text = { "Have a single card cycle through", "every Talisman in one run." } },
    { key = "lot_damage", rank = "gold", secret = true, name = "That's a Lot of Damage!", text = { "Score {C:attention}naneinf{} with a hand", "containing only stacked Enhancement cards." } },
    { key = "overly_obsessed", rank = "gold", secret = true, name = "Overly Obsessed", text = { "Have at least {C:attention}100{} copies of", "the same exact card and Talisman." } },

    -- Platinum
    { key = "master_tao", rank = "platinum", name = "Master of the Tao", text = { "Complete all achievements." } },

    -- Secret Platinum
    { key = "holy_chernobyl", rank = "platinum", secret = true, name = "Holy Chernobyl!", text = { "Have {C:attention}100{} Wild Wild cards in hand", "and all Wild Wild hands Level {C:attention}100{}." } },
}

local function ach_full_key(key)
    key = tostring(key or "")
    if key:match("^tt_") then return key end
    return "tt_" .. key
end

local function profile_achievements()
    if G and G.PROFILES and G.SETTINGS and G.SETTINGS.profile and G.PROFILES[G.SETTINGS.profile] then
        return G.PROFILES[G.SETTINGS.profile].achievements
    end
    return nil
end

function TT.achievement_is_unlocked(key)
    local full = ach_full_key(key)
    local a = profile_achievements()
    return a and (a[full] or a[key]) or false
end

function TT.unlock_achievement(key)
    key = tostring(key or "")
    if key == "" then return end
    if TT.achievement_is_unlocked(key) then return end

    if check_for_unlock then
        check_for_unlock({ type = "tt_achievement", key = key })
    end
end

local function unlock_if_all(keys, achievement_key)
    for _, key in ipairs(keys or {}) do
        if not TT.achievement_is_unlocked(key) then return false end
    end
    TT.unlock_achievement(achievement_key)
    return true
end

TT.BRONZE_ACHIEVEMENTS = {
    "gift_from_lord",
    "two_fold",
    "stacked",
    "more_merrier",
    "whoopsies",
    "retirement_bonus",
    "steel_temu",
    "extra_crispy",
    "stalest_stone",
    "lead_leader",
    "shiniest_gold",
    "gambler_never_quit",
}

TT.SILVER_ACHIEVEMENTS = {
    "supernatural_apprentice",
    "so_thats",
    "super_flush_five",
    "talisman_collector",
    "double_trouble",
    "one_with_flow",
    "by_power_satan",
    "heavy_metal_lover",
    "indestructible",
    "real_lovers",
}

TT.ENHANCEMENT_MASTERY_ACHIEVEMENTS = {
    "retirement_bonus",
    "steel_temu",
    "extra_crispy",
    "stalest_stone",
    "lead_leader",
    "shiniest_gold",
    "gambler_never_quit",
}

function TT.check_meta_achievements()
    unlock_if_all(TT.BRONZE_ACHIEVEMENTS, "supernatural_apprentice")
    unlock_if_all(TT.SILVER_ACHIEVEMENTS, "celestial_intern")
    unlock_if_all(TT.ENHANCEMENT_MASTERY_ACHIEVEMENTS, "jack_of_all_trades")

    local all = {}
    for _, a in ipairs(TT.ACHIEVEMENTS or {}) do
        if a.key ~= "master_tao" then
            all[#all + 1] = a.key
        end
    end
    unlock_if_all(all, "master_tao")
end

function TT.achievement_event(key)
    TT.unlock_achievement(key)
    TT.check_meta_achievements()
end

local function hand_name_from_context(context)
    if not context then return nil end
    return context.scoring_name
        or context.poker_hand
        or context.handname
        or context.hand_name
        or (G and G.GAME and G.GAME.current_round and G.GAME.current_round.current_hand and G.GAME.current_round.current_hand.handname)
end

local function scoring_cards_from_context(context)
    if not context then return nil end
    return context.scoring_hand or context.full_hand or (context.cardarea and context.cardarea.cards) or nil
end

local function card_rank_id(card)
    return card and card.base and (card.base.id or card.base.value or card.base.nominal) or nil
end

local function card_suit_id(card)
    return card and card.base and (card.base.suit or card.base.original_suit) or nil
end

local function exact_card_signature(card)
    return tostring(card_rank_id(card) or "?") .. ":" .. tostring(card_suit_id(card) or "?")
end

local function center_plain(card)
    local k = TT.center_key and TT.center_key(card) or nil
    if type(k) ~= "string" then return nil end
    return k:gsub("^m_", "")
end

local function all_scored(cards, pred)
    if not cards or #cards == 0 then return false end
    for _, c in ipairs(cards) do
        if not pred(c) then return false end
    end
    return true
end

local function count_stacked(cards, key)
    local n = 0
    for _, c in ipairs(cards or {}) do
        if TT.is_stacked_talisman and TT.is_stacked_talisman(c, key) then
            n = n + 1
        end
    end
    return n
end

local function combo(card, a, b)
    local center = center_plain(card)
    local t = TT.get_talisman and TT.get_talisman(card)
    local tk = t and t.key
    return (center == a and tk == b) or (center == b and tk == a)
end

function TT.note_talisman_applied(card, key, replaced_seal)
    TT.achievement_state.talismans_applied_this_run = (TT.achievement_state.talismans_applied_this_run or 0) + 1

    TT.achievement_event("gift_from_lord")

    if replaced_seal then
        TT.achievement_event("replace_seal_with_talisman")
    end

    if TT.achievement_state.talismans_applied_this_run >= 10 then
        TT.achievement_event("more_merrier")
    end

    if card and card.ability then
        local ab = card.ability
        ab.tt_talisman_history = ab.tt_talisman_history or {}
        ab.tt_talisman_history[key] = true

        local seen = 0
        for _, k in ipairs(TT.TALISMAN_ORDER or {}) do
            if ab.tt_talisman_history[k] then seen = seen + 1 end
        end

        if seen >= #(TT.TALISMAN_ORDER or {}) then
            TT.achievement_event("picky_fashion")
        end
    end
end

function TT.note_talisman_replaced_by_seal(card, seal)
    TT.achievement_event("liberator")
end

function TT.note_talisman_burn(card)
    if TT.is_glass_card and TT.is_glass_card(card) then
        TT.achievement_state.glass_talismans_destroyed_this_run = (TT.achievement_state.glass_talismans_destroyed_this_run or 0) + 1
        if TT.achievement_state.glass_talismans_destroyed_this_run >= 5 then
            TT.achievement_event("whoopsies")
        end
    end
end

function TT.note_stacked_talisman_scored(card, key, context)
    TT.achievement_event("two_fold")

    local st = TT.achievement_state
    st.current_hand_stacked = st.current_hand_stacked or 0
    st.current_hand_stacked = st.current_hand_stacked + 1
    st.stacked_effects_this_blind = (st.stacked_effects_this_blind or 0) + 1

    if st.current_hand_stacked >= 10 then
        TT.achievement_event("double_trouble")
    end
end

function TT.note_scoring_hand(context)
    if not context then return end

    local cards = scoring_cards_from_context(context)
    if not cards or #cards == 0 then return end

    local hand_name = hand_name_from_context(context) or ""
    local st = TT.achievement_state
    st.current_hand_stacked = 0

    local talisman_count = 0
    for _, c in ipairs(cards) do
        if TT.has_talisman and TT.has_talisman(c) then
            talisman_count = talisman_count + 1
        else
            st.scored_plain_card_this_run = true
        end
    end

    if talisman_count >= 5 then
        TT.achievement_event("stacked")
    end

    if count_stacked(cards, "bonus") >= 5 then TT.achievement_event("retirement_bonus") end
    if count_stacked(cards, "mult") >= 5 then TT.achievement_event("steel_temu") end
    if count_stacked(cards, "glass") >= 5 then TT.achievement_event("extra_crispy") end
    if count_stacked(cards, "stone") >= 5 then TT.achievement_event("stalest_stone") end
    if count_stacked(cards, "steel") >= 5 then TT.achievement_event("lead_leader") end
    if count_stacked(cards, "gold") >= 5 then TT.achievement_event("shiniest_gold") end
    if count_stacked(cards, "lucky") >= 5 then TT.achievement_event("gambler_never_quit") end

    if all_scored(cards, function(c) return combo(c, "gold", "steel") end) then
        TT.achievement_event("heavy_metal_lover")
    end

    if all_scored(cards, function(c) return combo(c, "steel", "stone") end) then
        TT.achievement_event("indestructible")
    end

    if all_scored(cards, function(c) return combo(c, "mult", "bonus") end) then
        TT.achievement_event("real_lovers")
    end

    local is_flush_five = tostring(hand_name):lower():find("flush five", 1, true) ~= nil
    if is_flush_five then
        if all_scored(cards, function(c)
            local t = TT.get_talisman and TT.get_talisman(c)
            return t and TT.is_stacked_talisman and TT.is_stacked_talisman(c, t.key)
        end) then
            TT.achievement_event("super_flush_five")

            local sig = exact_card_signature(cards[1])
            local first_t = TT.get_talisman(cards[1])
            local tk = first_t and first_t.key

            if all_scored(cards, function(c)
                local t = TT.get_talisman(c)
                return exact_card_signature(c) == sig
                    and t
                    and t.key == tk
                    and TT.is_stacked_talisman(c, t.key)
            end) then
                TT.achievement_event("ultra_flush_five")
            end
        end
    end

    local enh = {}
    for _, c in ipairs(cards) do
        local center = center_plain(c)
        if center then enh[center] = true end

        local t = TT.get_talisman and TT.get_talisman(c)
        if t and t.key then enh[t.key] = true end
    end

    local all_enh = true
    for _, k in ipairs({ "bonus", "mult", "wild", "glass", "steel", "stone", "gold", "lucky" }) do
        if not enh[k] then
            all_enh = false
            break
        end
    end

    if all_enh then
        TT.achievement_event("how_did_we_get_here")
    end

    TT.check_talisman_collector()
    TT.check_overly_obsessed()
    TT.check_holy_chernobyl()
end

function TT.note_wild_wild_hand(count)
    count = tonumber(count)
    if not count then return end

    TT.achievement_state.wild_wild_hands_this_run[count] = true
    TT.achievement_event("so_thats")

    if count >= 6 then
        TT.achievement_event("stars_aligned")
    end

    local all = true
    for i = 2, 6 do
        if not TT.achievement_state.wild_wild_hands_this_run[i] then
            all = false
            break
        end
    end

    if all then
        TT.achievement_event("beyond_fate")
    end
end

function TT.check_talisman_collector()
    local found = {}
    local areas = { G and G.deck, G and G.hand, G and G.play, G and G.discard }

    for _, area in ipairs(areas) do
        for _, c in ipairs(area and area.cards or {}) do
            local t = TT.get_talisman and TT.get_talisman(c)
            if t and t.key then
                found[t.key] = true
            end
        end
    end

    local ok = true
    for _, k in ipairs(TT.TALISMAN_ORDER or {}) do
        if not found[k] then
            ok = false
            break
        end
    end

    if ok then
        TT.achievement_event("talisman_collector")
    end
end

function TT.check_wild_wild_levels()
    if not (G and G.GAME and G.GAME.hands) then return end

    for i = 2, 6 do
        local h = G.GAME.hands["tt_wild_wild_" .. tostring(i)] or G.GAME.hands["wild_wild_" .. tostring(i)]
        local level = h and tonumber(h.level or h.lvl or 1) or 1

        if level >= 10 then
            TT.achievement_event("one_with_flow")
        end
    end
end

function TT.check_overly_obsessed()
    local counts = {}

    for _, c in ipairs(G and G.deck and G.deck.cards or {}) do
        local t = TT.get_talisman and TT.get_talisman(c)

        if t and t.key then
            local sig = exact_card_signature(c) .. ":" .. tostring(t.key)
            counts[sig] = (counts[sig] or 0) + 1

            if counts[sig] >= 100 then
                TT.achievement_event("overly_obsessed")
            end
        end
    end
end

function TT.check_holy_chernobyl()
    local ww = 0

    for _, c in ipairs(G and G.hand and G.hand.cards or {}) do
        if TT.is_wild_wild_card and TT.is_wild_wild_card(c) then
            ww = ww + 1
        end
    end

    if ww < 100 then return end
    if not (G and G.GAME and G.GAME.hands) then return end

    for i = 2, 6 do
        local h = G.GAME.hands["tt_wild_wild_" .. tostring(i)] or G.GAME.hands["wild_wild_" .. tostring(i)]
        local level = h and tonumber(h.level or h.lvl or 1) or 1

        if level < 100 then
            return
        end
    end

    TT.achievement_event("holy_chernobyl")
end

function TT.check_run_win_achievements()
    if TT.achievement_state and not TT.achievement_state.scored_plain_card_this_run then
        TT.achievement_event("by_power_satan")
    end

    local stake = G and G.GAME and (G.GAME.stake or G.GAME.stake_level)
    local gold_stake = tonumber(stake or 0) and tonumber(stake or 0) >= 8
    local cards = G and G.deck and G.deck.cards or {}

    if gold_stake and #cards > 0 then
        local all_t = true

        for _, c in ipairs(cards) do
            if not (TT.has_talisman and TT.has_talisman(c)) then
                all_t = false
                break
            end
        end

        if all_t then
            TT.achievement_event("professional_exorcist")
        end
    end
end

function TT.check_score_achievement(context)
    local cards = scoring_cards_from_context(context)
    if not cards or #cards == 0 then return end

    if not all_scored(cards, function(c)
        local t = TT.get_talisman and TT.get_talisman(c)
        return t and TT.is_stacked_talisman and TT.is_stacked_talisman(c, t.key)
    end) then
        return
    end

    local score = nil

    if G and G.GAME then
        score = G.GAME.chips or G.GAME.current_round_score
    end

    score = tonumber(score or 0) or 0

    if score >= 1.8e308 or score == math.huge or tostring(score):lower():find("inf", 1, true) then
        TT.achievement_event("lot_damage")
    end
end

function TT.register_achievements()
    if SMODS and SMODS.Atlas and not TT.achievement_atlas_registered then
        TT.achievement_atlas_registered = true
        SMODS.Atlas({
            key = TT.ACHIEVEMENT_ATLAS_KEY,
            path = TT.ACHIEVEMENT_ATLAS_PATH,
            px = TT.ACHIEVEMENT_ATLAS_PX,
            py = TT.ACHIEVEMENT_ATLAS_PY,
        })
    end

    if not (SMODS and SMODS.Achievement) or TT.achievements_registered then return end

    TT.achievements_registered = true

    for _, a in ipairs(TT.ACHIEVEMENTS or {}) do
        local ach = a
        local trophy = get_trophy_pos(ach)

        SMODS.Achievement({
            key = "tt_" .. ach.key,
            atlas = TT.ACHIEVEMENT_ATLAS_KEY,
            pos = trophy,
            hidden_pos = trophy,
            hidden_name = ach.secret and "???" or nil,
            hidden_text = ach.secret and { "Discover this achievement", "to reveal it." } or nil,
            bypass_all_unlocked = true,
            unlock_condition = {
                type = "tt_achievement",
                key = ach.key,
            },
            loc_txt = {
                name = ach.name,
                text = ach.text,
            },
            check_for_unlock = function(self, args)
                if args and args.type == "tt_achievement" and args.key == ach.key then
                    return true
                end
            end,
        })
    end
end

return TT