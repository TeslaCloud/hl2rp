--- Gin: a clear spirit of 40% flavored with juniper, which a character of good intelligence tells
-- from the other clear liquids, drunk by sips of 10 ml, each lowering the reflexes of the drinker
-- for a while (see `PROJECT:drink_alcohol`).

LIQUID.name = 'liquid.gin.name'
LIQUID.description = 'liquid.gin.description'
LIQUID.color = Color(220, 235, 228)
LIQUID.difficulty = 1
LIQUID.sip = 10

--- Lowers the reflexes of the drinker by the alcohol of the amount (see `PROJECT:drink_alcohol`).
-- @param drinker [Player]
-- @param ml [Number whole milliliters]
function LIQUID:on_drink(drinker, ml)
  PROJECT:drink_alcohol(drinker, ml, 0.4)
end
