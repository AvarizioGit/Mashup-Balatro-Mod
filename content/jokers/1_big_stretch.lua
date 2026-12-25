SMODS.Joker {
    key = "1_big_stretch",
    attributes = { "generation", "playing_card" },
    rarity = 1, -- Common
    cost = 4,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    rental_compat = true,
    unlocked = true,
    discovered = true,
    calculate = function(self, card, context)
        if not context.first_hand_drawn or not G.hand or #G.hand.cards == 0 then return end
        local target = pseudorandom_element(G.hand.cards, pseudoseed("mshp_big_stretch"))
        if not target then return end
        local copied = SMODS.copy_card(target, { area = G.hand })
        local copier = context.blueprint_card or card
        G.E_MANAGER:add_event(Event({
            func = function()
                copied:start_materialize()
                G.hand:sort()
                card_eval_status_text(copier, 'extra', nil, nil, nil, { message = localize("k_mshp_big_stretch_message"), colour = G.C.GOLD, instant = true, })
                SMODS.calculate_context({ playing_card_added = true, cards = { copied } })
                return true
            end
        }))
    end,
}