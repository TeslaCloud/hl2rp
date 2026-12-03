--- The Combine visor: what a unit sees through the eyepieces of its mask. A slight cool tint, faint
-- scanlines a whole number of pixels apart and, faintly, the picture of the scanner overlay (its
-- lines, rings and color fringes) cover the whole view; toward the rim of the eyepieces the picture
-- is magnified a little and darkened, and a faint mirrored ghost of its bright parts shows on the
-- glass. At any aspect ratio of 1:1 or wider the rim does not reach within 0.6 of the half height
-- from the middle of the screen: in that disc the picture is the scene with the tint, the scanlines
-- and the overlay alone. It is a pass of the project's lens shader at order 600 (see
-- `lib/cl_lenses.lua`), the first of Specter's orders for lenses, in front of every pass of the
-- framework and of the passes on the recorded picture, and drawn only while the local player looks
-- through their own eyes; at 0 it is not drawn and costs nothing. While the local player controls a
-- scanner they look through the scanner, so the visor is not drawn and the scanner overlay of the
-- Scanner plugin shows alone, at its full strength.
--
-- The `update` of the effect gives the local player the 'combine_visor' layer on the lazy tick
-- while a Combine mask covers their face (`Player:wears_combine_mask`), fading it in and out over
-- `visor_fade` seconds as the mask goes on and comes off. The visor yields to the gas mask lens
-- (`effects/cl_gas_mask.lua`), so that the two lenses never draw together, whichever mask came
-- first: from the frame in which the 'gas_mask' value leaves 0 the visor has no shader and is not
-- drawn, its layer is removed at once on the next lazy tick, and it fades back in once the gas
-- mask lens is entirely off.
--
-- The effect is allowed by the 'hl2rp_combine_visor' config and turned off and scaled (up to 200
-- percent) by the 'combine_visor_effect' and 'combine_visor_effect_strength' settings, which sit
-- at 900 in the menu: after the settings of the framework's built-in effects and before those of
-- effects that keep the default place of 1000. Its parameters:
--
-- * 'combine_visor' ('max', 0, 0 to 2, scaled): how strong the visor is; 1 is the default, subtle
--   enough for hours of play.
-- * 'combine_visor_overlay' ('mix', 0.25, 0 to 1, passive): the opacity of the picture of the
--   scanner overlay at a 'combine_visor' of 1; the strength of the visor scales it, up to 1. At 1
--   the view looks as the scanner overlay makes it look; at 0 the overlay is not drawn.

const visor_shader = PROJECT.lens_shader

--- Seconds the visor takes to fade in or out when a Combine mask goes on or comes off.
const visor_fade = 0.75

const layer_values = { combine_visor = 1 }
const layer_options = { fade = visor_fade }

local packed = { 0, 0, 0, 0, 0, 0 }

EFFECT.config = 'hl2rp_combine_visor'
EFFECT.setting = 'combine_visor_effect'
EFFECT.strength = 'combine_visor_effect_strength'
EFFECT.max_strength = 200
EFFECT.settings_order = 900
EFFECT.parameters = {
  combine_visor = { default = 0, min = 0, max = 2, combine = 'max', scaled = true },
  combine_visor_overlay = { default = 0.25, min = 0, max = 1, combine = 'mix', passive = true }
}
EFFECT.order = 600
EFFECT.first_person = true
EFFECT.samplers = PROJECT.lens_samplers
EFFECT.material_parameters = PROJECT.lens_material_parameters

--- Checks whether the gas mask lens is on in a set of final values.
-- @param final_values [Map final values]
-- @return [Boolean]
local function is_gas_mask_on(final_values)
  return (final_values.gas_mask or 0) > 0
end

--- Returns the lens shader, or none while the gas mask lens is on, so that the visor is not drawn
-- in a frame in which the gas mask lens is. Called when the final values are computed.
-- @param final_values [Map final values]
-- @return [String/Nil the shader id, nil while the 'gas_mask' value is not 0]
function EFFECT:shader(final_values)
  if is_gas_mask_on(final_values) then return end

  return visor_shader
end

--- Sets the 'combine_visor' layer while a Combine mask covers the face of the local player and
-- the gas mask lens is off; removes it at once while the gas mask lens is on, and fades it out
-- when the mask comes off. Allocates nothing and changes nothing while the mask stays as it is.
function EFFECT:update()
  if is_gas_mask_on(Specter.values) then
    Specter:remove_layer('combine_visor')
  elseif PLAYER:wears_combine_mask() then
    Specter:set_layer('combine_visor', layer_values, layer_options)
  else
    Specter:remove_layer('combine_visor', visor_fade)
  end
end

--- Computes the constants of the lens from the final values and the screen size: the strength of
-- the visor, its scanlines and the overlay at the opacity of 'combine_visor_overlay'.
-- @param final_values [Map final values]
function EFFECT:prepare(final_values)
  PROJECT:pack_lens_constants(packed, final_values.combine_visor, 1, final_values.combine_visor_overlay)
end

--- Sends the constants.
-- @param material [IMaterial]
function EFFECT:constants(material)
  PROJECT:send_lens_constants(material, packed)
end
