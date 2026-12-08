--- Rum: a dark spirit of 37.5%, which a character of good intelligence tells from the other
-- brown spirits, drunk by sips of 10 ml, each lowering the reflexes of the drinker for a while
-- (see `PROJECT:drink_alcohol`).

LIQUID.name = 'liquid.rum.name'
LIQUID.description = 'liquid.rum.description'
LIQUID.color = Color(140, 70, 25)
LIQUID.difficulty = 1
LIQUID.sip = 10

--- Lowers the reflexes of the drinker by the alcohol of the amount (see `PROJECT:drink_alcohol`).
-- @param drinker [Player]
-- @param ml [Number whole milliliters]
function LIQUID:on_drink(drinker, ml)
  PROJECT:drink_alcohol(drinker, ml, 0.375)
end
