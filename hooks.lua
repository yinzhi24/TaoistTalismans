---@diagnostic disable: undefined-global
TaoistTalismans = TaoistTalismans or {}
TT = TaoistTalismans

function TT.install_talisman_wild_suit_hook()
    if TT.talisman_wild_suit_hook_installed then return end
    if not (Card and Card.is_suit) then return end
    TT.talisman_wild_suit_hook_installed = true

    local vanilla_is_suit = Card.is_suit
    function Card:is_suit(suit, bypass_debuff, flush_calc, ...)
        local ret = vanilla_is_suit(self, suit, bypass_debuff, flush_calc, ...)
        if ret then return ret end
        if TT and TT.card_can_be_any_suit and TT.card_can_be_any_suit(self) and (bypass_debuff or not self.debuff) then
            return true
        end
        return false
    end
end

function TT.install_talisman_set_seal_hook()
    if TT.talisman_set_seal_hook_installed then return end
    if not (Card and Card.set_seal) then return end
    TT.talisman_set_seal_hook_installed = true

    local vanilla_set_seal = Card.set_seal
    function Card:set_seal(seal, silent, immediate, ...)
        -- Seals and Talismans are mutually exclusive.
        -- If another effect applies a normal Seal to a card with a Talisman, remove the Talisman first.
        if TT and TT.has_talisman and TT.has_talisman(self) and not TT.talisman_key_from_seal(seal) then
            if TT.note_talisman_replaced_by_seal then TT.note_talisman_replaced_by_seal(self, seal) end
            if TT.remove_talisman then TT.remove_talisman(self) end
        end
        return vanilla_set_seal(self, seal, silent, immediate, ...)
    end
end

function TT.talisman_colour_pool()
    local pool = {"red", "blue", "purple", "gold"}
    if TT.cryptid_loaded and TT.cryptid_loaded() then
        pool[#pool + 1] = "green"
        pool[#pool + 1] = "azure"
    end
    return pool
end

function TT.random_talisman_colour(seed)
    local pool = TT.talisman_colour_pool()
    if #pool == 0 then return nil end
    if pseudorandom_element and pseudoseed then return pseudorandom_element(pool, pseudoseed(tostring(seed or "tt_talisman_colour"))) end
    return pool[math.random(#pool)]
end

function TT.apply_soul_projection_to_consumable(card, seed)
    if not (card and TT.is_talisman_consumable(card) and TT.can_spawn_coloured_talismans and TT.can_spawn_coloured_talismans()) then return card end
    local chance = TT.soul_projection_rate or 0.15
    local r = pseudorandom and pseudorandom(tostring(seed or "tt_soul_projection")) or math.random()
    if r < chance then
        card.ability = card.ability or {}
        card.ability.talisman_seal = TT.random_talisman_colour(seed or "tt_soul_projection_colour")
    end
    return card
end

function TT.install_talisman_create_card_hook()
    if TT.talisman_create_card_hook_installed then return end
    if not create_card then return end
    TT.talisman_create_card_hook_installed = true

    local vanilla_create_card = create_card
    function create_card(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)
        if TT.should_force_booster_talisman and TT.should_force_booster_talisman(_type, area, forced_key) then
            _type, forced_key = TT.force_talisman_create_args(_type, forced_key, "tt_booster_talisman_key")
        elseif TT.should_force_shop_talisman and TT.should_force_shop_talisman(_type, area, forced_key) then
            _type, forced_key = TT.force_talisman_create_args(_type, forced_key, "tt_shop_talisman_key")
        end

        local card = vanilla_create_card(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)
        if card and TT.apply_soul_projection_to_consumable then TT.apply_soul_projection_to_consumable(card, key_append or forced_key or _type) end
        return card
    end
end


function TT.install_achievement_poll_hook()
    if TT.achievement_poll_hook_installed then return end
    if not (Game and Game.update) then return end
    TT.achievement_poll_hook_installed = true
    local vanilla_update = Game.update
    function Game:update(dt, ...)
        local ret = vanilla_update(self, dt, ...)
        if TT and TT.check_wild_wild_levels then TT.check_wild_wild_levels() end
        if TT and TT.check_meta_achievements then TT.check_meta_achievements() end
        return ret
    end
end

function TT.install_achievement_win_hook()
    if TT.achievement_win_hook_installed then return end
    if not (Game and Game.won) then return end
    TT.achievement_win_hook_installed = true
    local vanilla_won = Game.won
    function Game:won(...)
        if TT and TT.check_run_win_achievements then TT.check_run_win_achievements() end
        return vanilla_won(self, ...)
    end
end

function TT.install_hooks()
    TT.install_talisman_wild_suit_hook()
    TT.install_talisman_set_seal_hook()
    TT.install_talisman_create_card_hook()
    if TT.install_achievement_poll_hook then TT.install_achievement_poll_hook() end
    if TT.install_achievement_win_hook then TT.install_achievement_win_hook() end
end

return TT
