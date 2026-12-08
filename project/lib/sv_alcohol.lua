--- What alcohol does to a character: the spirits of `project/liquids` call `PROJECT:drink_alcohol`
-- from their `on_drink`. It lowers the reflexes of the drinker through one boost of the Stats
-- plugin under the 'alcohol' identifier, which every drink replaces with one that lasts what the
-- boost had left plus what that drink adds, and which wears off when it expires. Without the Stats
-- plugin alcohol does nothing.

--- The attribute that alcohol lowers.
const attribute_id = 'reflexes'

--- The identifier of the boost of the attribute.
const boost_id = 'alcohol'

--- Seconds that a milliliter of pure alcohol keeps the boost.
const seconds_per_ml = 6

--- Seconds that the boost lasts at most.
const max_duration = 1800

--- Seconds of the boost from which it takes two levels instead of one.
const heavy_duration = 900

--- Has a player feel the alcohol of an amount of a drink: lowers their reflexes by one level, by
-- two once the boost lasts 15 minutes or more, for 6 seconds per milliliter of pure alcohol added
-- to what the boost had left, 30 minutes at most. A boost of two levels keeps them until it
-- expires, however much is drunk on top of it. A sip of 10 ml of vodka takes one level for 24
-- seconds, and a liter of it two levels for 30 minutes. Server-side only.
-- @param drinker [Player]
-- @param ml [Number whole milliliters of the drink]
-- @param strength [Number share of the drink that is alcohol, 0.4 for a spirit of 40%]
function PROJECT:drink_alcohol(drinker, ml, strength)
  if !Attributes then return end

  local duration = ml * strength * seconds_per_ml
  local cur_time = CurTime()
  local heavy = false

  for _, boost in ipairs(drinker:get_attribute_boosts(attribute_id)) do
    if boost.id == boost_id and boost.end_time then
      duration += boost.end_time - cur_time
      heavy = boost.value <= -2
    end
  end

  duration = math.min(duration, max_duration)

  drinker:boost_attribute(attribute_id, (heavy or duration >= heavy_duration) ? -2 : -1, duration, boost_id)
end
