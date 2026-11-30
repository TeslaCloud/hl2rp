--- The overlay of the scanner view: while the local player controls a scanner, the stock scanner
-- overlay material lies over the picture of the world, modulating it, under the HUD as every pass
-- of Specter is. It is a draw pass at order 650, among Specter's orders for overlays, in front of
-- the lenses; the lenses, which follow the eyes of the player, are not drawn meanwhile, since the
-- view is the scanner's. The overlay has no config or player switch of its own; it is not drawn
-- while Specter is turned off (the 'specter_enabled' config) or a handler of
-- ShouldApplyScreenEffect vetoes it.
-- `Scanner:set_overlay` sets and removes the 'scanner_overlay' layer that drives it as the
-- server puts the local player in control of a scanner and takes them out of it (see
-- `lib/cl_overlay.lua`). Its parameter:
--
-- * 'scanner_overlay' ('max', 0, 0 to 1): 1 while the overlay is shown, 0 when it is not.

const set_material = render.SetMaterial
const draw_screen_quad = render.DrawScreenQuad
const overlay_material = Material('effects/combine_binocoverlay')

EFFECT.parameters = {
  scanner_overlay = { default = 0, min = 0, max = 1, combine = 'max' }
}
EFFECT.order = 650

--- Draws the overlay material over the whole screen.
-- @param _values [Map final values]
function EFFECT:draw(_values)
  set_material(overlay_material)
  draw_screen_quad()
end
