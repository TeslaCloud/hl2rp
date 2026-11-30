--- Shows and hides the overlay of the scanner view, the 'scanner_overlay' effect of Specter (see
-- `effects/cl_scanner_overlay.lua`), through its layer, as the server puts the local player in
-- control of a scanner and takes them out of it (see `nethooks/cl_scanner.lua`). Without Specter
-- the scanner works the same and shows no overlay.

if !Scanner then
  PLUGIN:set_global('Scanner')
end

const overlay_values = { scanner_overlay = 1 }

--- Shows or hides the scanner overlay of the local player. Does nothing while Specter is not
-- loaded.
-- @param active [Boolean true while the local player controls a scanner]
function Scanner:set_overlay(active)
  if !Specter then return end

  if active then
    Specter:set_layer('scanner_overlay', overlay_values)
  else
    Specter:remove_layer('scanner_overlay')
  end
end
