SMODS.Joker {
    key = "8_nice_cut",
    attributes = { "mult", "enhancements", "editions" },
    rarity = 1,
    cost = 4,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    rental_compat = true,
    unlocked = true,
    discovered = true,
    config = { extra = { mult = 2 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            local other_card = context.other_card
            if not next(SMODS.get_enhancements(other_card)) and not other_card.edition then
                return { mult = card.ability.extra.mult, card = card }
            end
        end
    end,
}
