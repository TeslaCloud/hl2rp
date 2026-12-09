--- Player extensions of the project: whether a player is in a combine faction or of the human
-- species, whether a Combine mask covers their face, whether they carry a CP card, and the type
-- of the weapon they hold.

local IsValid = IsValid
local player_meta = FindMetaTable('Player')

--- Checks whether the player is in a combine faction.
-- @return [Boolean whether the player is combine]
function player_meta:is_combine()
  return PROJECT:is_combine(self)
end

--- Checks whether the player is of the human species.
-- @return [Boolean whether the player is human]
function player_meta:is_human()
  return PROJECT:is_human(self)
end

--- Checks whether the face of the player is behind a Combine mask (see
-- `PROJECT:wears_combine_mask`).
-- @return [Boolean]
function player_meta:wears_combine_mask()
  return PROJECT:wears_combine_mask(self)
end

--- Checks whether the player carries a CP card or a CP officer card. Needs the Items plugin.
-- @return [Boolean]
function player_meta:has_cp_card()
  return self:has_item('generic.card_cp') or self:has_item('generic.card_cp_officer')
end

--- Returns the type of the weapon the player is holding.
-- @return [Number WEAPON_ enum, WEAPON_DEFAULT if no weapon is held]
function player_meta:get_active_weapon_type()
  local weapon = self:GetActiveWeapon()

  if IsValid(weapon) then
    local weapon_class = weapon:GetClass()

    if weapon_class then
      return PROJECT:get_weapon_type(weapon_class)
    end
  end

  return WEAPON_DEFAULT
end
