--- ItemGasMask is the base class of the gas mask, the `gas_mask` base: a wearable item of the
-- mask slot whose wearer sees through its eyepieces. The item gives them the 'gas_mask' lens of
-- the project (`effects/cl_gas_mask.lua`) for as long as it is equipped, through the
-- `specter_layer` that Specter applies to equipped items, and holds no screen code of its own.
-- The model of the wearer stays as it is; on a model that has a gas mask among the choices of a
-- bodygroup, as the male citizen models do, that bodygroup shows it (`equip_submodel`). It
-- cannot be put on over a Combine mask (`Player:wears_combine_mask`). The Combine visor
-- (`effects/cl_combine_visor.lua`) yields to its lens, so that the two lenses never draw
-- together.
-- @module [ItemGasMask]

class 'ItemGasMask' extends 'ItemWearable'

--- Keeps the gas mask off a face that a Combine mask covers, and checks the model as every
-- wearable does.
-- @param owner [Player the player who is about to wear it]
-- @return [Boolean]
function ItemGasMask:can_equip(owner)
  if owner:wears_combine_mask() then
    return false
  end

  return ItemWearable.can_equip(self, owner)
end
