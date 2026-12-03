--- The gas mask lens: what the wearer of a gas mask sees. It is the Combine visor
-- (`effects/cl_combine_visor.lua`) at twice its default strength, without the electronic display:
-- the rim of the eyepieces turns black and hides the edges of the view, the picture is magnified a
-- little and darkened toward it, a faint mirrored ghost of the bright parts shows on the glass and
-- the view gets a slight cool tint; there are no scanlines (see `scanlines`) and none of the
-- picture of the scanner overlay. It is a pass of the project's lens shader at order 610 (see
-- `lib/cl_lenses.lua`), among Specter's orders for lenses, in front of every pass of the framework
-- and of the passes on the recorded picture, and drawn only while the local player looks through
-- their own eyes; at 0 it is not drawn and costs nothing.
--
-- An equipped item whose definition has `specter_layer = { gas_mask = 1 }` gives its wearer the
-- lens, as the gas mask item does. The Combine visor yields to it: from the frame in which the
-- 'gas_mask' value leaves 0 until it is back at 0 the visor is not drawn and its layer is taken
-- away, so that the two lenses never draw together, whichever mask came first.
--
-- The effect is allowed by the 'hl2rp_gas_mask' config; the player has no switch for it, since
-- what a mask hides is part of wearing it. Its parameter:
--
-- * 'gas_mask' ('max', 0, 0 to 1): how much of the mask shows; 1 is the whole mask.

--- The strength of the lens at a 'gas_mask' of 1, in the units of the 'combine_visor' value.
const strength = 2

--- How strong the scanlines of the lens are, in units of those of the Combine visor: 0 draws
-- none, 1 draws them as the visor does at the same strength.
const scanlines = 0

local packed = { 0, 0, 0, 0, 0, 0 }

EFFECT.config = 'hl2rp_gas_mask'
EFFECT.parameters = {
  gas_mask = { default = 0, min = 0, max = 1, combine = 'max' }
}
EFFECT.order = 610
EFFECT.first_person = true
EFFECT.shader = PROJECT.lens_shader
EFFECT.samplers = PROJECT.lens_samplers
EFFECT.material_parameters = PROJECT.lens_material_parameters

--- Computes the constants of the lens from the final values and the screen size.
-- @param final_values [Map final values]
function EFFECT:prepare(final_values)
  PROJECT:pack_lens_constants(packed, final_values.gas_mask * strength, scanlines, 0)
end

--- Sends the constants.
-- @param material [IMaterial]
function EFFECT:constants(material)
  PROJECT:send_lens_constants(material, packed)
end
