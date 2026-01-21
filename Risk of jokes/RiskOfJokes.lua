	local G = _G.G or G

SMODS.Atlas {
    key = "RiskOfJokes_jokers",
    path = "jokers_roj.png",
    px = 71,
    py = 95
}

SMODS.Atlas {
    key = "RiskOfJokes_shrines",
    path = "Shrines_roj.png",
    px = 71,
    py = 95
}

SMODS.Atlas {
    key = "RiskOfJokes_drones",
    path = "Drones_roj.png",
    px = 71,
    py = 95
}

SMODS.Rarity{
	key = 'void',
	loc_txt = { name = 'Void' },
	pools = { ["Joker"] = true },
	badge_colour = G and G.C and (G.C.PURPLE) or nil,
	default_weight = 0,
}

SMODS.Rarity{
	key = 'lunar',
	loc_txt = { name = 'Lunar' },
	pools = { ["Joker"] = true },
	badge_colour = G and G.C and (G.C.BLUE) or nil,
	default_weight = 0,
}

-- Void lists
Voidable = {'j_roj_RBand',	'j_roj_KBand',}
Voided   = {'j_roj_SBand',	'j_roj_SBand',}


SMODS.ConsumableType{
    key = 'shrines',
    collection_rows = {4,5},
    primary_colour = G.C.PURPLE,
    secondary_colour = G.C.PURPLE,
    loc_txt = {
        collection = 'shrines',
        name = 'shrine',
        Undiscovered = {
            name = 'undiscovered shrine',
            text = {'Shrine','isnt here'}
        }
    },
    shop_rate = 1,
    usable = true,
}

SMODS.ConsumableType{
    key = 'Drones',
    collection_rows = {5,5},
    primary_colour = G.C.GREY,
    secondary_colour = G.C.GREY,
    loc_txt = {
        collection = 'drones',
        name = 'drone',
        Undiscovered = {
            name = 'undiscovered drone',
            text = {'Drone','isnt here'}
        }
    },
    shop_rate = 1,
    usable = true,
}
SMODS.ConsumableType{
    key = 'DronesA',
    collection_rows = {5,5},
    primary_colour = G.C.GREY,
    secondary_colour = G.C.GREY,
    loc_txt = {
        collection = 'drones',
        name = 'drone',
        Undiscovered = {
            name = 'undiscovered drone',
            text = {'Drone','isnt here'}
        }
    },
    shop_rate = 0,
    usable = false,
}
-- JOKERS ----------------------------------------------------------------------------

--common

SMODS.Joker {
	key = 'AProunds',		
	loc_txt = {
		name = 'Armor piercing rounds',
		text = {
			"{X:mult,C:white}X#1#{} Mult",	
			"Only works against {C:attention}Boss Blinds{}"
		}
	},
	config = { extra = { Xmult = 3 } },
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.Xmult } }
	end,
	rarity = 1,	
	atlas = 'RiskOfJokes_jokers',
	pos = { x = 0, y = 0 },
	soul_pos = { x = 0, y = 1 },
	cost = 2,
	calculate = function(self, card, context)
		if context.joker_main and G.GAME.blind and G.GAME.blind.boss then
			return {
				Xmult_mod = card.ability.extra.Xmult,
				message = localize { type = 'variable', key = 'a_xmult', vars = { card.ability.extra.Xmult } }
			}
		end
	end
}

SMODS.Joker {
	key = 'fRocket',
	loc_txt = {
		name = 'Fireworks Rocket',
		text = {
			"this joker gets {C:mult}+1{} Mult",
			"When an item is bought",
			"{C:inactive}(Currently {C:mult}+#1#{C:inactive} mult)",
		}
	},
	rarity = 1,
	atlas = 'RiskOfJokes_jokers',
	pos = { x = 0, y = 0 },
	soul_pos = { x = 0, y = 2 },
	cost = 5,
	eternal_compat = false,
    config = { extra = { mult = 0, mult_mod = 6 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult, card.ability.extra.mult_mod } }
    end,
	calculate = function(self, card, context)
		if context.end_of_round then
			card.ability.extra.mult = 0
		end
		if context.buying_card or context.open_booster then
            card.ability.extra.mult = card.ability.extra.mult + card.ability.extra.mult_mod
            return {
                message = localize('k_upgrade_ex'),
                colour = G.C.MULT
            }
        end
        if context.joker_main then
            return {
                mult = card.ability.extra.mult
            }
        end
    end,
}

SMODS.Joker{
  key = "Dwatch",
  loc_txt = {
	name = 'Delicate Watch',
	text = {
			"{C:mult}+#1#{} Mult",
					"Destroyed on {C:mult}last{} hand",
		}
	},
	rarity = 1,
	atlas = "RiskOfJokes_jokers",
	pos = {x = 0, y = 0},
	soul_pos = {x = 0, y = 3},
	cost = 5,
	unlocked = true,
	discovered = true,
	eternal_compat = false,
	blueprint_compat = true,
	perishable_compat = true,
	config = {extra = {mult = 20}},
	loc_vars = function(self, info_queue, card)
	  return {vars = {card.ability.extra.mult}}
	end,
	calculate = function(self, card, context)
	  if context.cardarea == G.jokers then
		if G.GAME.blind and G.GAME.current_round.hands_left == 0 then
		  G.jokers:remove_card(card)
		  card:remove()
		  return {
			play_sound('glass1'),
			play_sound('glass3'),
			message = 'broken',
			colour = G.C.white
		  }
		end
	  end
	  if context.joker_main then
		return {
		  mult_mod = card.ability.extra.mult,
		  message = localize{type = 'variable', key = 'a_mult', vars = {card.ability.extra.mult}},
		}
	  end
	end,
}

SMODS.Joker{
  key = "Pelixer",
  loc_txt = {
	name = 'Power elixer',
	text = {
			"{C:mult}+#1#{} Mult",
			"Destroyed on {C:mult}last{} hand",
		}
	},
	rarity = 1,
	atlas = "RiskOfJokes_jokers",
	pos = {x = 0, y = 0},
	soul_pos = {x = 0, y = 3},
	cost = 5,
	unlocked = true,
	discovered = true,
	eternal_compat = false,
	blueprint_compat = true,
	perishable_compat = true,
	config = {extra = {discards = 2}},
	loc_vars = function(self, info_queue, card)
	  return {vars = {card.ability.extra.discards}}
	end,
	calculate = function(self, card, context)
	  if context.cardarea == G.jokers then
		if G.GAME.blind and G.GAME.current_round.hands_left == 1 then
			ease_discard(card.ability.extra.discards)
		  G.jokers:remove_card(card)
		  card:remove()
		  return {
			play_sound('glass1'),
			play_sound('glass3'),
			message = 'broken',
			colour = G.C.white
		  }
		end
	  end
	end,
}

SMODS.Joker{
  key = "Crowbar",
  loc_txt = {
	name = 'Crowbar',
	text = {
			"on first hand of a round{C:mult}+#1#{} Mult",
			"Destroyed on {C:mult}last{} hand",
		}
	},
	rarity = 1,
	atlas = "RiskOfJokes_jokers",
	pos = {x = 0, y = 0},
	soul_pos = {x = 0, y = 3},
	cost = 5,
	unlocked = true,
	discovered = true,
	eternal_compat = false,
	blueprint_compat = true,
	perishable_compat = true,
	config = {extra = {mult = 20}},
	loc_vars = function(self, info_queue, card)
	  return {vars = {card.ability.extra.mult}}
	end,
    calculate = function(self, card, context)
        if context.first_hand_drawn and not context.blueprint then
            local eval = function() return G.GAME.current_round.hands_played == 0 and not G.RESET_JIGGLES end
            juice_card_until(card, eval, true)
        end
        if context.joker_main and G.GAME.current_round.hands_played == 0 and not context.blueprint then
			return {
				mult = card.ability.extra.mult
			}
		end
	end,
}

SMODS.Joker{
  key = "Rkey",
  loc_txt = {
	name = 'Rusted Key',
	"Rounds: {C:attention}#1#/{C:inactive}#2#",
	"Total Rounds: {C:attention}#2#",
	},
	rarity = 1,
	atlas = "RiskOfJokes_jokers",
	pos = {x = 0, y = 0},
	soul_pos = {x = 0, y = 3},
	cost = 5,
	unlocked = true,
	discovered = true,
	eternal_compat = false,
	blueprint_compat = true,
	perishable_compat = true,
	config = {extra = {rounds = 0, total_rounds = 3, odds = 1}},
	loc_vars = function(self, info_queue, card)
	  return {vars = {card.ability.extra.mult}}
	end,
    calculate = function(self, card, context)
		if context.selling_self and (card.ability.extra.rounds >= card.ability.extra.total_rounds) and not context.blueprint then
				if pseudorandom('') < (1 / 3) then
				local card = create_card('Joker', nil, nil, 0.99, nil, nil)
				card:add_to_deck()
				G.jokers:emplace(card)
			else
				local card = create_card('Joker', nil, nil, 0.9, nil, nil)
				card:add_to_deck()
				G.jokers:emplace(card)
			end
		end
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then
            card.ability.extra.rounds = card.ability.extra.rounds + 1
            if card.ability.extra.rounds == card.ability.extra.total_rounds then
                local eval = function(card) return not card.REMOVED end
                juice_card_until(card, eval, true)
            end
            return {
                message = (card.ability.extra.rounds < card.ability.extra.total_rounds) and
                    (card.ability.extra.rounds .. '/' .. card.ability.extra.total_rounds) or
                    localize('k_active_ex'),
                colour = G.C.FILTER
            }
        end
	end,
}

--uncommon

SMODS.Joker {
	key = "SStar",
	loc_txt = {
		name = 'Sale Star',
		text = {
			"the first booster pack in the shop has +1 choices",
			"recharges every shop",
			"current charges ",charges,
		}
	},
	rarity = 2,
	atlas = "RiskOfJokes_jokers",
	pos = {x = 1, y = 0},
	soul_pos = {x = 1, y = 1},
	cost = 4,
	config = { extra = { odds = 2 } },
	charges = 1,
	blueprint_compat = true,
	calculate = function(self, card, context)
		if context.ending_shop then
			charges = 1
		end
		if context.open_booster and context.card.ability.name and not G.GAME.rerolled_pack then
			if charges == 1 then
				G.E_MANAGER:add_event(Event({
					trigger = 'after',
					delay = 0,
					blockable = false,
					blocking = false,
					func = function()
						if G.pack_cards and G.pack_cards.cards and G.pack_cards.cards[1] and (G.pack_cards.VT.y < G.ROOM.T.h) then
							G.GAME.pack_choices = G.GAME.pack_choices + 1
							charges = -1
							print(charges)
							if G.GAME.pack_choices > #G.pack_cards.cards then
								G.GAME.pack_choices = #G.pack_cards.cards
							end
							return true
						end
					end
				}))
			end
		end
	end
}

SMODS.Joker {
	key = 'RBand',
	loc_txt = {
		name = 'Runald\'s Band',
		text = {
			"this joker gets {C:chips}+10{} chips",
			"if played hand exceeds the blind",
			"{C:inactive}(Currently {C:chips}+#1#{C:inactive} Chips)",
		}
	},
	rarity = 1,
	atlas = 'RiskOfJokes_jokers',
	pos = { x = 1, y = 0 },
	soul_pos = { x = 1, y = 2 },
	cost = 5,
	eternal_compat = false,
    config = { extra = { chips = 0, chip_mod = 10 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.chips, card.ability.extra.chip_mod } }
    end,
    calculate = function(self, card, context)
		if context.final_scoring_step and (hand_chips * mult > G.GAME.blind.chips) and not context.blueprint then
            card.ability.extra.chips = card.ability.extra.chips + card.ability.extra.chip_mod
            return {
                message = localize('k_upgrade_ex'),
                colour = G.C.CHIPS
            }
        end
        if context.joker_main then
            return {
                chips = card.ability.extra.chips
            }
        end
    end,
}


SMODS.Joker {
	key = 'KBand',
	loc_txt = {
		name = 'Kjaro\'s Band',
		text = {
			"this joker gets {C:mult}+5{} Mult",
			"if played hand exceeds the blind",
			"{C:inactive}(Currently {C:mult}+#1#{C:inactive} mult)",
		}
	},
	rarity = 1,
	atlas = 'RiskOfJokes_jokers',
	pos = { x = 1, y = 0 },
	soul_pos = { x = 1, y = 3 },
	cost = 5,
	eternal_compat = false,
    config = { extra = { mult = 0, mult_mod = 5 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult, card.ability.extra.mult_mod } }
    end,
    calculate = function(self, card, context)
		if context.final_scoring_step and (hand_chips * mult > G.GAME.blind.chips) and not context.blueprint then
            card.ability.extra.mult = card.ability.extra.mult + card.ability.extra.mult_mod
            return {
                message = localize('k_upgrade_ex'),
                colour = G.C.MULT
            }
        end
        if context.joker_main then
            return {
                mult = card.ability.extra.mult
            }
        end
    end,
}

--legendary

SMODS.Joker{
  key = 'Swhispers',
  loc_txt = {
	name = 'Sonorous Whispers',
	text = {
	  "when {C:attention}Boss Blind{} is defeated",
	  "has a {C:green}#1# in #3#{} to give a rare joker",
	  "else gives an uncommon joker",
	},
  },
  rarity = 3,
  atlas = "RiskOfJokes_jokers",
  pos = {x = 2, y = 0},
  soul_pos = {x = 2, y = 1},
  cost = 8,
  unlocked = true,
  discovered = true,
  eternal_compat = true,
  blueprint_compat = false,
  perishable_compat = true,
  config = {extra = 3},
  loc_vars = function(self, info_queue, card)
	return {vars = {G.GAME.probabilities.normal, card.ability.extra, G.GAME.probabilities.rare or 3}}
  end,
  calculate = function(self, card, context)
	if context.end_of_round and not context.individual and not context.repetition and not context.blueprint and G.GAME.blind.boss and not self.gone then
	  if pseudorandom('') < G.GAME.probabilities.normal / card.ability.extra then
		local card = create_card('Joker', nil, nil, 0.99, nil, nil)
		card:add_to_deck()
		G.jokers:emplace(card)
	  else
		local card = create_card('Joker', nil, nil, 0.9, nil, nil)
		card:add_to_deck()
		G.jokers:emplace(card)
	  end
	end
  end
}

--boss

SMODS.Joker{
	key = "Gloop",
	loc_txt = {
		name = 'Genesis Loop',
		text = {
			"{X:mult,C:white}X#1#{} Mult",
			"Only works if {C:attention}no discards{} left",
		}
	},
	rarity = 2,
    atlas = "RiskOfJokes_jokers",
	pos = {x = 3, y = 0},
	soul_pos = {x = 3, y = 1},
	cost = 5,
	unlocked = true,
	discovered = true,
	eternal_compat = false,
	blueprint_compat = true,
	perishable_compat = true,
	config = {extra = {Xmult = 1.5}},
	loc_vars = function(self, info_queue, card)
		return {vars = {card.ability.extra.Xmult}}
	end,
	calculate = function(self, card, context)
		if context.joker_main and G.GAME.blind and G.GAME.current_round.hands_left == 0 then
			return {
				Xmult_mod = card.ability.extra.Xmult,
				message = localize{type = 'variable', key = 'a_xmult', vars = {card.ability.extra.Xmult}}
			}
		end
	end,
}

--void
SMODS.Joker {
	key = 'SBand',
	loc_txt = {
		name = 'Singularity Band',
		text = {
			"this joker gets {X:mult,C:white}0.1{} XMult",
			"if played hand exceeds the blind",
			"{C:inactive}(Currently {X:mult,C:white}X#1#{} {C:inactive} mult)",
		}
	},
	rarity = "roj_void",
	atlas = 'RiskOfJokes_jokers',
	pos = { x = 4, y = 0 },
	soul_pos = { x = 4, y = 1 },
	cost = 5,
	eternal_compat = false,
    config = { extra = { xmult = 1, xmult_mod = 0.1 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult, card.ability.extra.xmult_mod } }
    end,
    calculate = function(self, card, context)
		if context.final_scoring_step and (hand_chips * mult > G.GAME.blind.chips) and not context.blueprint then
            card.ability.extra.xmult = card.ability.extra.xmult + card.ability.extra.xmult_mod
            return {
                message = localize('k_upgrade_ex'),
                colour = G.C.MULT
            }
        end
        if context.joker_main then
            return {
                xmult = card.ability.extra.xmult
            }
        end
	end,
}

--equipment

SMODS.Joker{
  key = 'cfunder',
  loc_txt = {
	name = 'The crowd funder',
	text = {
	  "{C:chips}+100{} chips,",
	  "but {C:mult}lose{} {C:money}$1{} each hand played"
	}
  },
  rarity = 2,
  atlas = "RiskOfJokes_jokers",
  pos = {x = 5, y = 0},
  soul_pos = {x = 5, y = 1},
  cost = 5,
  unlocked = true,
  discovered = true,
  eternal_compat = true,
  blueprint_compat = false,
  perishable_compat = true,
  config = {extra = {chips = 100, money_loss = 1}},
  loc_vars = function(self, info_queue, card)
	return {vars = {card.ability.extra.chips, card.ability.extra.money_loss}}
  end,
  calculate = function(self, card, context)
	if context.joker_main then
	  G.GAME.dollars = math.max(0, G.GAME.dollars - card.ability.extra.money_loss)
	  card_eval_status_text(card, 'dollars', -card.ability.extra.money_loss, nil, nil, {message = "-$"..card.ability.extra.money_loss, colour = G.C.MONEY})
	  return {
		chip_mod = card.ability.extra.chips,
		message = "+100 chips",
		colour = G.C.CHIPS,
		card = card
	  }
	end
  end,
}

--lunar	

SMODS.Joker {
	key = "SGlass",
	loc_txt = {
		name = 'Shaped Glass',
		text = {
			"Breaks 1 in 4 plays",
			"{X:mult,C:white}X#1#{} Mult",
			"",
		}
	},
	rarity = "roj_lunar",
	atlas = 'RiskOfJokes_jokers',
	cost = 20,
	pos = { x = 6, y = 0 },
	soul_pos = { x = 6, y = 1 },
	blueprint_compat = true,
	config = { extra = { xmult = 1.5 } },
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.xmult } }
	end,
	calculate = function(self, card, context)
		if context.individual and context.cardarea == G.play then
			return {
				xmult = card.ability.extra.xmult
			}
		end
		if context.destroying_card then
			if pseudorandom('shaped_glass_break') < 0.25 then
				return true
			end
		end
	end
}

SMODS.Joker {
	key = "Bcrown",
	loc_txt = {
		name = 'brittle crown',
		text = {
			"10 bucks",
			"1",
			"",
		}
	},
	rarity = "roj_lunar",
	atlas = 'RiskOfJokes_jokers',
	cost = 20,
	pos = { x = 6, y = 0 },
	soul_pos = { x = 6, y = 2 },
	blueprint_compat = true,
	config = { extra = { dollars = 10 } },
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.dollars } }
	end,
	calculate = function(self, card, context)
		if context.individual and context.cardarea == G.play then
			return {
				ease_dollars(-1)
			}
		end
	end,
	calc_dollar_bonus = function(self, card)
		return 10
	end
}





-- ==========================================================================================
-- ==========================================================================================




SMODS.UndiscoveredSprite{
    key = 'shrines',
    atlas = "RiskOfJokes_shrines",
    pos = {x = 0, y = 0}
}

SMODS.UndiscoveredSprite{
    key = 'drones',
    atlas = "RiskOfJokes_drones",
    pos = {x = 0, y = 0}
}

SMODS.Consumable{
    key = 'SChance',
    set = 'shrines',
    atlas = 'RiskOfJokes_shrines',
    pos = {x = 1, y = 0},
    loc_txt = {
        name = 'Shrine of Chance',
        text = {
            'A shrine that gives you a joker.',
        }
    },
    loc_vars = function(self, info_queue, center)
        local cost = 0
        return { vars = {cost} }
    end,
    can_use = function(self, card)
        return true
    end,
    use = function(self, center, user)
        rand = math.random(4, 4)
        if rand == 1 then
            SMODS.add_card({set = "Joker"})
            print("You got a Joker!")
        elseif rand == 2 then
            SMODS.add_card({set = "Tarot"})
            print("You got a Tarot card!")
        elseif rand == 3 then
            SMODS.add_card({set = "Planet"})
            print("You got a Planet card!")
        elseif rand == 4 then
			SMODS.add_card { set = "Base", stickers = { 'Perishable' } }
        else 
            print("You got nothing!")
        end
    end,
}

SMODS.Consumable{
    key = 'Lseer',
    set = 'shrines',
    atlas = 'RiskOfJokes_shrines',
    pos = {x = 2, y = 0},   
    loc_txt = {
        name = 'Lunar Seer',
        text = {
            'Rerolls the boss.',
        }
    },
    loc_vars = function(self, info_queue, center)
        return { vars = {0} }
    end,
    can_use = function(self, card)
        return true
    end,
    use = function(self, center, user)
        G.FUNCS.reroll_boss()
    end,
}

SMODS.Consumable{
    key = 'SShaping',
    set = 'shrines',
    atlas = 'RiskOfJokes_shrines',
    pos = {x = 3, y = 0},
    loc_txt = {
        name = 'Shrine of Shaping',
        text = {
            'negative imortal Mr. bones',
            'but -1 hand',
        }
    },
    loc_vars = function(self, info_queue, center)
        local cost = 0
        return { vars = {cost} }
    end,
    can_use = function(self, card)
        return true
    end,
    use = function(self, center, user)
        SMODS.add_card({key = 'j_mr_bones', edition = "e_negative", stickers = { 'eternal'}})
        G.GAME.round_resets.hands = G.GAME.round_resets.hands -1
        ease_hands_played(-1)
    end,
}

SMODS.Consumable{
    key = 'Sbattle',
    set = 'shrines',
    atlas = 'RiskOfJokes_shrines',
    pos = {x = 4, y = 0},
    loc_txt = {
        name = 'Shrine of battle',
        text = {
            ' +{C:money}$5{}',
            'make the blind {C:mult}harder{}',
        }
    },
    loc_vars = function(self, info_queue, center)
        local cost = 0
        return { vars = {cost} }
    end,
    can_use = function(self, card)
        if G.GAME.blind.name == "Small Blind" or G.GAME.blind.name == "Big Blind" then
            return true
        else
            return false
        end
    end,
    use = function(self, center, user)
        G.GAME.dollars = G.GAME.dollars + 5
        G.GAME.blind.chips = G.GAME.blind.chips*2
        G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
    end,
}

SMODS.Consumable{
    key = 'debug',
    set = 'shrines',
    atlas = 'RiskOfJokes_shrines',
    pos = {x = 5, y = 0},
    loc_txt = {
        name = 'Shrine of battle',
        text = {
            'Void ',
        }
    },
    loc_vars = function(self, info_queue, center)
        local cost = 0
        return { vars = {cost} }
    end,
    can_use = function(self, card)
        if G and G.jokers and G.jokers.cards then
            for i, card in ipairs(G.jokers.cards) do
                local key = tostring(card.key or (card.ability and card.ability.name) or 'unknown')
                for j, Vkey in pairs(Voidable) do
                    if Vkey == key then
                        return true
                    end
                end
            end
        end
        return false
    end,
    use = function(self, center, user)
        if G and G.jokers and G.jokers.cards then
            local candidates = {}
            for i, card in ipairs(G.jokers.cards) do
                local key = tostring(card.key or (card.ability and card.ability.name) or 'unknown')
                for j, Vkey in pairs(Voidable) do
                    if Vkey == key then
                        table.insert(candidates, {card_index = i, void_index = j})
                        break
                    end
                end
            end

            if #candidates > 0 then
                local pick = candidates[math.random(#candidates)]
                local i = pick.card_index
                local j = pick.void_index
                local card = G.jokers.cards[i]
                local voided_key = Voided[j]

                if card and voided_key then
                    SMODS.destroy_cards(card, nil, nil, true)
                    SMODS.add_card({key = voided_key, edition = "e_base", stickers = { 'eternal'}})
                end
            end
        end
    end,
}


SMODS.Consumable{
    key = 'Gdrone',
    set = 'Drones',
    atlas = 'RiskOfJokes_drones',
    pos = {x = 1, y = 0},
	soul_pos = {x = 1, y = 1},
    loc_txt = {
        name = 'gunner drone',
        text = {
            'gunner pew pew ',
        }
    },
    loc_vars = function(self, info_queue, center)
        local cost = 0
        return { vars = {cost} }
    end,
	can_use = function(self, card)
		return true
	end,
	calculate = function(self, card, context)
		if context.joker_main then
			return {
				chips = 50,
			}
		end
	end,
    use = function(self, center, user)
		SMODS.add_card({set = 'DronesA', key = 'c_roj_Gdrone_A'})
    end,
}


SMODS.Consumable{
    key = 'Gdrone_A',
    set = 'DronesA',
    atlas = 'RiskOfJokes_drones',
    pos = {x = 1, y = 2},
	soul_pos = {x = 1, y = 3},
    loc_txt = {
        name = 'gunner drone',
        text = {
            'gunner pew pew ',
        }
    },
    loc_vars = function(self, info_queue, center)
        local cost = 0
        return { vars = {cost} }
    end,
	calculate = function(self, card, context)
		if context.end_of_round and context.game_over == false and context.main_eval then
			card:start_dissolve({ HEX("57ecab") }, nil, 1.0)
		end
		if context.joker_main then
			return {
				chips = 200,
			}
		end
	end,

}

SMODS.Consumable{
    key = 'Hdrone',
    set = 'Drones',
    atlas = 'RiskOfJokes_drones',
    pos = {x = 1, y = 0},
	soul_pos = {x = 2, y = 1},
    loc_txt = {
        name = 'Healing drone',
        text = {
            'healing pew pew ',
        }
    },
    loc_vars = function(self, info_queue, center)
        local cost = 0
        return { vars = {cost} }
    end,
	can_use = function(self, card)
		return true
	end,
	calculate = function(self, card, context)
			if context.blind then
				ease_hands_played(1)
				return {
					message = "+1 hand",
					colour = G.C.FILTER
				}
			end
	end,
    use = function(self, center, user)
		ease_hands_played(2)
		SMODS.add_card({set = 'DronesA', key = 'c_roj_Hdrone_A'})
    end,
}


SMODS.Consumable{
    key = 'Hdrone_A',
    set = 'DronesA',
    atlas = 'RiskOfJokes_drones',
    pos = {x = 1, y = 2},
	soul_pos = {x = 2, y = 3},
    loc_txt = {
        name = 'Healing drone',
        text = {
            'healing pew pew ',
        }
    },
    loc_vars = function(self, info_queue, center)
        local cost = 0
        return { vars = {cost} }
    end,
	calculate = function(self, card, context)
		if context.end_of_round and context.game_over == false and context.main_eval then
			card:start_dissolve({ HEX("57ecab") }, nil, 1.0)
		end
		if context.blind then
			ease_hands_played(3)
			return {
				message = "+1 hand",
				colour = G.C.FILTER
			}
		end
	end,

}

SMODS.Consumable{
    key = 'Jdrone',
    set = 'Drones',
    atlas = 'RiskOfJokes_drones',
    pos = {x = 1, y = 0},
	soul_pos = {x = 1, y = 1},
    loc_txt = {
        name = 'Junk drone',
        text = {
            'junk pew pew ',
        }
    },
    loc_vars = function(self, info_queue, center)
        local cost = 0
        return { vars = {cost} }
    end,
	can_use = function(self, card)
		return true
	end,
    calculate = function(self, card, context)
        if context.setting_blind and #G.jokers.cards + G.GAME.joker_buffer < G.jokers.config.card_limit then
            local jokers_to_create = math.min(1,
                G.jokers.config.card_limit - (#G.jokers.cards + G.GAME.joker_buffer))
            G.GAME.joker_buffer = G.GAME.joker_buffer + jokers_to_create
            G.E_MANAGER:add_event(Event({
                func = function()
                    for _ = 1, jokers_to_create do
                        SMODS.add_card {
                            set = 'Joker',
                            rarity = 'Common',
							stickers = {
                                    "perishable"
                                },
                            force_stickers = true,
                            key_append = 'vremade_riff_raff' 
                        }
                        G.GAME.joker_buffer = 0
                    end
                    return true
                end
            }))
            return {
                message = localize('k_plus_joker'),
                colour = G.C.BLUE,
            }
        end
    end,
    use = function(self, center, user)
		SMODS.add_card({set = 'DronesA', key = 'c_roj_Jdrone_A'})
    end,
}


SMODS.Consumable{
    key = 'Jdrone_A',
    set = 'DronesA',
    atlas = 'RiskOfJokes_drones',
    pos = {x = 1, y = 2},
	soul_pos = {x = 1, y = 3},
    loc_txt = {
        name = 'junk drone',
        text = {
            'junk pew pew ',
        }
    },
    loc_vars = function(self, info_queue, center)
        local cost = 0
        return { vars = {cost} }
    end,
    calculate = function(self, card, context)
		if context.end_of_round and context.game_over == false and context.main_eval then
			card:start_dissolve({ HEX("57ecab") }, nil, 1.0)
		end
        if context.setting_blind and #G.jokers.cards + G.GAME.joker_buffer < G.jokers.config.card_limit then
            local jokers_to_create = math.min(G.jokers.config.card_limit - #G.jokers.cards,
                G.jokers.config.card_limit - (#G.jokers.cards + G.GAME.joker_buffer))
            G.GAME.joker_buffer = G.GAME.joker_buffer + jokers_to_create
            G.E_MANAGER:add_event(Event({
                func = function()
                    for _ = 1, jokers_to_create do
                        SMODS.add_card {
                            set = 'Joker',
							stickers = {
                                    "perishable"
                                },
                            force_stickers = true,
                            key_append = 'vremade_riff_raff' 
                        }
                        G.GAME.joker_buffer = 0
                    end
                    return true
                end
            }))
            return {
                message = localize('k_plus_joker'),
                colour = G.C.BLUE,
            }
        end
    end,

}

SMODS.Consumable{
    key = 'Idrone',
    set = 'Drones',
    atlas = 'RiskOfJokes_drones',
    pos = {x = 1, y = 0},
	soul_pos = {x = 1, y = 1},
    loc_txt = {
        name = 'Incinerator drone',
        text = {
            'incinerator pew pew ',
        }
    },
    loc_vars = function(self, info_queue, center)
        local cost = 0
        return { vars = {cost} }
    end,
	can_use = function(self, card)
		return true
	end,
	calculate = function(self, card, context)
		if context.joker_main then
			return {
				mult = 10,
			}
		end
	end,
    use = function(self, center, user)
		SMODS.add_card({set = 'DronesA', key = 'c_roj_Idrone_A'})
    end,
}


SMODS.Consumable{
    key = 'Idrone_A',
    set = 'DronesA',
    atlas = 'RiskOfJokes_drones',
    pos = {x = 1, y = 2},
	soul_pos = {x = 1, y = 3},
    loc_txt = {
        name = 'incinerator drone',
        text = {
            'incinerator pew pew ',
        }
    },
    loc_vars = function(self, info_queue, center)
        local cost = 0
        return { vars = {cost} }
    end,
	calculate = function(self, card, context)
		if context.end_of_round and context.game_over == false and context.main_eval then
			card:start_dissolve({ HEX("57ecab") }, nil, 1.0)
		end
		if context.joker_main then
			return {
				mult = 50,
			}
		end
	end,

}


SMODS.Consumable{
    key = 'Mdrone',
    set = 'Drones',
    atlas = 'RiskOfJokes_drones',
    pos = {x = 1, y = 0},
	soul_pos = {x = 2, y = 1},
    loc_txt = {
        name = 'missile drone',
        text = {
            'missile pew pew ',
        }
    },
    loc_vars = function(self, info_queue, center)
        local cost = 0
        return { vars = {cost} }
    end,
	can_use = function(self, card)
		return true
	end,
	calculate = function(self, card, context)
			if context.blind then
				ease_discard(1)
				return {
					message = "+1 discard",
					colour = G.C.FILTER
				}
			end
	end,
    use = function(self, center, user)
		ease_discard(2)
		SMODS.add_card({set = 'DronesA', key = 'c_roj_Mdrone_A'})
    end,
}


SMODS.Consumable{
    key = 'Mdrone_A',
    set = 'DronesA',
    atlas = 'RiskOfJokes_drones',
    pos = {x = 1, y = 2},
	soul_pos = {x = 2, y = 3},
    loc_txt = {
        name = 'Missile drone',
        text = {
            'missile pew pew ',
        }
    },
    loc_vars = function(self, info_queue, center)
        local cost = 0
        return { vars = {cost} }
    end,
	calculate = function(self, card, context)
		if context.end_of_round and context.game_over == false and context.main_eval then
			card:start_dissolve({ HEX("57ecab") }, nil, 1.0)
		end
		if context.blind then
			ease_discard(3)
			return {
				message = "+1 discard",
				colour = G.C.FILTER
			}
		end
	end,

}


SMODS.Consumable{
    key = 'Cdrone',
    set = 'Drones',
    atlas = 'RiskOfJokes_drones',
    pos = {x = 1, y = 0},
	soul_pos = {x = 2, y = 1},
    loc_txt = {
        name = 'cleanup drone',
        text = {
            'cleanup pew pew ',
        }
    },
    loc_vars = function(self, info_queue, center)
        local cost = 0
        return { vars = {cost} }
    end,
	can_use = function(self, card)
		return true
	end,
	calc_dollar_bonus = function(self, card)
        return 3
    end,
    use = function(self, center, user)
		SMODS.add_card({set = 'DronesA', key = 'c_roj_Cdrone_A'})
    end,
}


SMODS.Consumable{
    key = 'Cdrone_A',
    set = 'DronesA',
    atlas = 'RiskOfJokes_drones',
    pos = {x = 1, y = 2},
	soul_pos = {x = 2, y = 3},
    loc_txt = {
        name = 'Cleanup drone',
        text = {
            'cleanup pew pew ',
        }
    },
    loc_vars = function(self, info_queue, center)
        local cost = 0
        return { vars = {cost} }
    end,
	calculate = function(self, card, context)
		if context.starting_shop then
			card:start_dissolve({ HEX("57ecab") }, nil, 1.0)
		end
	end,
	calc_dollar_bonus = function(self, card)
        return 10
    end
}


SMODS.Consumable{
    key = 'Fdrone',
    set = 'Drones',
    atlas = 'RiskOfJokes_drones',
    pos = {x = 1, y = 0},
	soul_pos = {x = 2, y = 1},
    loc_txt = {
        name = 'Freeze drone',
        text = {
            'freeze pew pew ',
        }
    },
    config = { max_highlighted = 2, mod_conv = 'm_glass' },
	loc_vars = function(self, info_queue, center)
		local cost = 0
		return { vars = {cost} }
	end,
	can_use = function(self, card)
		return true
	end,
        calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and
            context.other_card:get_id() == 12 then
            return {
                chips = 25,
            }
        end
    end,

	use = function(self, center, user)
		SMODS.add_card({set = 'DronesA', key = 'c_roj_Fdrone_A'})
	end,

}


SMODS.Consumable{
    key = 'Fdrone_A',
    set = 'DronesA',
    atlas = 'RiskOfJokes_drones',
    pos = {x = 1, y = 2},
	soul_pos = {x = 2, y = 3},
    loc_txt = {
        name = 'Freeze drone',
        text = {
            'freeze pew pew ',
        }
    },
    loc_vars = function(self, info_queue, center)
        local cost = 0
        return { vars = {cost} }
    end,
    calculate = function(self, card, context)
        if context.before and not context.blueprint then
            local faces = 0
            for _, scored_card in ipairs(context.scoring_hand) do
                faces = faces + 1
                scored_card:set_ability('m_glass', nil, true)
                G.E_MANAGER:add_event(Event({
                    func = function()
                        scored_card:juice_up()
                        return true
                    end
                }))
            end
            if faces > 0 then
                return {
                    message = localize('k_gold'),
                    colour = G.C.MONEY,
                }
            end
        end
		if context.final_scoring_step then
			return {
				card:start_dissolve({ HEX("57ecab") }, nil, 1.0)
			}
		end
    end
}



--[[ This is called a hook. It's a less intrusive way of running your code when base game functions
	get called than lovely injections. It works by saving the base game function, local igo, then
	overwriting the current function with your own. You then run the saved function, igo, to make
	the function do everything it was previously already doing, and then you add your code in, so
	that it runs either before or after the rest of the function gets used.
							
	This function hooks into Game:init_game_object in order to create the custom
	G.GAME.current_round.castle2_card variable that the above joker uses whenever a run starts.]]
local igo = Game.init_game_object
function Game:init_game_object()
	local ret = igo(self)
	ret.current_round.castle2_card = { suit = 'Spades' }
	return ret
end

	-- Debug hotkey: open custom shop with F7 (debounced)
	-- Tries several common input APIs (love.keyboard, G.INPUT, G.KEYBOARD)
	do
		if G and G.E_MANAGER and Event then
			local prev = false
			G.E_MANAGER:add_event(Event({
				trigger = 'update',
				func = function()
					local down = false
					-- LÖVE
					if love and love.keyboard and love.keyboard.isDown then
						local ok, val = pcall(love.keyboard.isDown, 'f7')
						if ok and val then down = true end
					end
					-- Common engine input wrappers
					if not down and G.INPUT and G.INPUT.isDown then
						local ok, val = pcall(function() return G.INPUT:isDown('f7') end)
						if ok and val then down = true end
					end
					if not down and G.KEYBOARD and G.KEYBOARD.isDown then
						local ok, val = pcall(function() return G.KEYBOARD:isDown('f7') end)
						if ok and val then down = true end
					end

					if down and not prev then
						-- open the shop (calls our hooked enter_shop)
						if Game and Game.enter_shop then
							pcall(function() Game:enter_shop() end)
							print('Custom Shop: F7 pressed — opening shop')
						end
					end
					prev = down
					return false
				end,
			}))
		end
	end

-- This is a part 2 of the above thing, to make the custom G.GAME variable change every round.
function SMODS.current_mod.reset_game_globals(run_start)
	-- The suit changes every round, so we use reset_game_globals to choose a suit.
	G.GAME.current_round.castle2_card = { suit = 'Spades' }
	local valid_castle_cards = {}
	for _, v in ipairs(G.playing_cards) do
		if not SMODS.has_no_suit(v) then -- Abstracted enhancement check for jokers being able to give cards additional enhancements
			valid_castle_cards[#valid_castle_cards + 1] = v
		end
	end
	if valid_castle_cards[1] then
		local castle_card = pseudorandom_element(valid_castle_cards, pseudoseed('2cas' .. G.GAME.round_resets.ante))
		G.GAME.current_round.castle2_card.suit = castle_card.base.suit
	end
end
