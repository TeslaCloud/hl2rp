--- The gas mask: a wearable item of the mask slot. Its wearer sees through its eyepieces: the
-- item gives them the 'gas_mask' lens of the project (`effects/cl_gas_mask.lua`) for as long as it
-- is equipped, through the `specter_layer` that Specter applies to equipped items, and holds no
-- screen code of its own. The model of the wearer stays as it is; on a model that has a gas mask
-- among the choices of a bodygroup, as the male citizen models do, that bodygroup shows it. It
-- cannot be put on over a Combine mask (`Player:wears_combine_mask`). The Combine visor
-- (`effects/cl_combine_visor.lua`) yields to its lens, so that the two lenses never draw
-- together.

ITEM:base_off 'wearable'
ITEM.name = 'item.gas_mask.print_name'
ITEM.description = 'item.gas_mask.description'
ITEM.model = 'models/barneyhelmet_faceplate.mdl'
ITEM.equip_model = false
ITEM.equip_inv = 'equipment_mask'
ITEM.equip_slot = 'item.slot.mask'
ITEM.width = 2
ITEM.height = 2
ITEM.weight = 1
ITEM.specter_layer = { gas_mask = 1 }
ITEM.icon_data = {
  origin = Vector(199.63, 11.79, 8.55),
  angles = Angle(2.61, 183.49, 0),
  fov    = 4.35
}

--- Finds the bodygroup of the wearer's model that has a gas mask among its choices.
-- @param owner [Player the wearer]
-- @return [Map the id of that bodygroup to the value that shows the gas mask, or nil if the
--   model has none]
function ITEM:get_bodygroups(owner)
  for _, bodygroup in ipairs(owner:GetBodyGroups()) do
    for value, submodel in pairs(bodygroup.submodels) do
      if submodel:find('gasmask', 1, true) then
        return { [bodygroup.id] = value }
      end
    end
  end
end

--- Keeps the gas mask off a face that a Combine mask covers, and checks the model as every
-- wearable does.
-- @param owner [Player the player who is about to wear it]
-- @return [Boolean]
function ITEM:can_equip(owner)
  if owner:wears_combine_mask() then
    return false
  end

  return ItemWearable.can_equip(self, owner)
end
