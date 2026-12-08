--- Whiskey: an amber spirit of 43%, which a character of at least fair intelligence recognizes,
-- drunk by sips of 10 ml, each lowering the reflexes of the drinker for a while (see
-- `PROJECT:drink_alcohol`).

LIQUID.name = 'liquid.whiskey.name'
LIQUID.description = 'liquid.whiskey.description'
LIQUID.color = Color(190, 120, 40)
LIQUID.difficulty = 0
LIQUID.sip = 10

--- Lowers the reflexes of the drinker by the alcohol of the amount (see `PROJECT:drink_alcohol`).
-- @param drinker [Player]
-- @param ml [Number whole milliliters]
function LIQUID:on_drink(drinker, ml)
  PROJECT:drink_alcohol(drinker, ml, 0.43)
end
