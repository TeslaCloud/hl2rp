--- The lens of a mask, the project's shader 'hl2rp/mask_lens' (`shaders/mask_lens_ps20b.hlsl` next
-- to `project/`), which two effects of Specter draw with constants of their own: the Combine visor
-- (`effects/cl_combine_visor.lua`) and the gas mask (`effects/cl_gas_mask.lua`). It is the eyepiece
-- geometry and the rim of a mask, a slight cool tint, faint scanlines and the picture of the scanner
-- overlay, each scaled by a constant. Shadow makes one material per shader, so both effects share
-- it, and both declare the samplers and the material parameters below so that it reads the same
-- whichever of the two is drawn first.

const ScrW = ScrW
const ScrH = ScrH
const math_floor = math.floor
const math_max = math.max
const math_min = math.min
const set_constants = Shadow.set_constants

--- How many scanlines a lens draws over the height of the screen, each period rounded to a whole
-- number of pixels, 2 at least.
const scanline_count = 360

--- The id of the lens shader.
PROJECT.lens_shader = 'hl2rp/mask_lens'

--- What sampler 1 of the lens shader reads: the texture of the game's material that the scanner
-- overlay draws (`effects/combine_binocoverlay`).
PROJECT.lens_samplers = { (Material('effects/combine_binocoverlay')) }

--- The material parameters of the lens shader: sampler 1 is read as stored, in the levels by which
-- the scanner overlay of the game multiplies the picture.
PROJECT.lens_material_parameters = { ['$linearread_texture1'] = 1 }

--- Computes the constants of the lens shader from the strengths of its parts and the screen size,
-- for an effect to compute in its `prepare` and send with `PROJECT:send_lens_constants`.
-- @param constants [List the six numbers, filled in place]
-- @param amount [Number the strength of the lens: 0 leaves the picture as it is, 1 is the
--   default strength of the Combine visor, 2 the most, with black at the rim]
-- @param scanlines [Number how strong the scanlines are, in units of the amount: 1 for those of
--   the Combine visor, 0 for none]
-- @param overlay [Number the opacity of the picture of the scanner overlay at an amount of 1; the
--   amount scales it, up to 1]
function PROJECT:pack_lens_constants(constants, amount, scanlines, overlay)
  local h = ScrH()
  local period = math_max(2, math_floor(h / scanline_count + 0.5))

  constants[1] = amount
  constants[2] = ScrW() / h
  constants[3] = h / period
  constants[4] = 0.25 / period
  constants[5] = amount * scanlines
  constants[6] = math_min(amount * overlay, 1)
end

--- Sends the constants of the lens shader that `PROJECT:pack_lens_constants` computed.
-- @param material [IMaterial]
-- @param constants [List the six numbers]
function PROJECT:send_lens_constants(material, constants)
  set_constants(material, constants[1], constants[2], constants[3], constants[4], constants[5], constants[6])
end
