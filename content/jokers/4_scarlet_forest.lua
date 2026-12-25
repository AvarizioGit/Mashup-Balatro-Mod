SMODS.Joker {
    key = "4_scarlet_forest",
    attributes = { "modify_card", "enhancements", "suit" },
    rarity = 1, -- Common
    cost = 5,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    rental_compat = true,
    unlocked = true,
    discovered = true,
    config = { extra = { cards = 2, suits = 3 } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_mult
        return { vars = { card.ability.extra.cards, card.ability.extra.suits } }
    end,
    calculate = function(self, card, context)
        if context.before and not context.blueprint and context.scoring_hand then
            local seen, unique_suits, has_wild = {}, 0, false
            for _, c in ipairs(context.full_hand or {}) do
                if SMODS.has_any_suit(c) then
                    has_wild = true
                elseif c.base and c.base.suit and not SMODS.has_no_suit(c) and not seen[c.base.suit] then
                    seen[c.base.suit] = true
                    unique_suits = unique_suits + 1
                end
            end
            if has_wild then unique_suits = math.max(unique_suits, 4) end
            if unique_suits >= card.ability.extra.suits then
                local targets = {}
                for i = 1, math.min(card.ability.extra.cards, #context.scoring_hand) do
                    local target = context.scoring_hand[i]
                    if not target.debuff and target.config.center_key == 'c_base' then
                        targets[#targets + 1] = target
                    end
                end
                if #targets > 0 then
                    for _, target in ipairs(targets) do
                        target:set_ability(G.P_CENTERS.m_mult, nil, true)
                        target:juice_up()
                    end
                    return { message = localize("k_mshp_scarlet_forest_message") }
                end
            end
        end
    end,
}
