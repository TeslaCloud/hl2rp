--- Main file of the Half-Life 2 roleplay project, run on both realms. Makes the project the
-- global `HL2RP`, includes the root files of the project, sets the default theme, the combine
-- faction group and the models that show a Combine mask, registers the tokens currency, which
-- hl2rp.yml makes the default one, and adds the combine, Combine mask and human checks to
-- `HL2RP`; the checks of `Player` and `Entity` are in `lib/meta`.

PROJECT:set_global('HL2RP')

require_relative 'cl_hooks'
require_relative 'sh_hooks'
require_relative 'sv_hooks'

local IsValid = IsValid
local mask_by_model = {}

HL2RP.default_theme = 'hl2rp'
HL2RP.combine_factions = {
  ['admin']     = true,
  ['cca']       = true,
  ['overwatch'] = true
}

--- The model folders whose models show a Combine mask on the face, each with true when every
-- model of the folder shows one, or with the name of the bodygroup that shows it at any value
-- but 0. Both variants of the Overwatch model wear a helmet that covers the face; the Civil
-- Protection models show a bare face at 0 of their 'mask' bodygroup and the mask at 1.
HL2RP.combine_mask_models = {
  ['models/teslacloud/overwatch/'] = true,
  ['models/teslacloud/cca/'] = 'mask'
}

Currencies:register_currency('tokens', {
  name        = 'currency.tokens',
  symbol      = '₮',
  hidden      = false,
  model_table = {
    [0]         = 'models/props_lab/box01a.mdl',
    [50]        = 'models/props_junk/cardboard_box004a.mdl',
    [200]       = 'models/props_junk/cardboard_box003a.mdl',
    [1000]      = 'models/props_junk/cardboard_box002a.mdl',
    [10_000]    = 'models/props_junk/wood_crate001a.mdl'
  }
})

--- Checks whether a faction belongs to the combine.
-- @param faction [String faction ID]
-- @return [Boolean whether the faction is a combine faction]
function HL2RP:combine_faction(faction)
  return self.combine_factions[faction] or false
end

--- Checks whether a player is in a combine faction.
-- @param target [Player player to check]
-- @return [Boolean whether the player is combine]
function HL2RP:is_combine(target)
  if IsValid(target) and target:IsPlayer() then
    return self:combine_faction(target:get_faction_id())
  end

  return false
end

--- Returns how a model shows a Combine mask, by the folder of the model in
-- `HL2RP.combine_mask_models`; a path written with backslashes or capitals finds the same folder.
-- The answer for a model is looked up once and remembered.
-- @param model [String path to the model]
-- @return [Boolean/String true if the model always shows a mask, the name of the bodygroup that
--   shows it at any value but 0, false if the model never shows one]
function HL2RP:get_combine_mask(model)
  local mask = mask_by_model[model]

  if mask == nil then
    local path = model:lower():gsub('\\', '/')

    mask = self.combine_mask_models[path:GetPathFromFilename()] or false
    mask_by_model[model] = mask
  end

  return mask
end

--- Checks whether the face of a player is behind a Combine mask: their model always shows one,
-- or shows it through its bodygroup (see `HL2RP.combine_mask_models`). Allocates nothing once
-- the model has been looked up.
-- @param target [Player player to check]
-- @return [Boolean whether a Combine mask covers their face]
function HL2RP:wears_combine_mask(target)
  if !IsValid(target) or !target:IsPlayer() then
    return false
  end

  local mask = self:get_combine_mask(target:GetModel())

  if !isstring(mask) then
    return mask
  end

  local bodygroup = target:FindBodygroupByName(mask)

  return bodygroup >= 0 and target:GetBodygroup(bodygroup) != 0
end

--- Checks whether a player is a human, of the human species, whatever faction they are in.
-- @param target [Player player to check]
-- @return [Boolean whether the player is human]
function HL2RP:is_human(target)
  if IsValid(target) and target:IsPlayer() then
    return target:get_species_id() == 'human'
  end

  return false
end
