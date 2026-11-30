--- Scanner lets players fly the city scanners of Half-Life 2 that they spawn, seeing through
-- them and steering them with the movement keys and the mouse; the attack key takes a photo, the
-- flashlight key toggles the spotlight and the use key leaves the scanner. The control panel
-- entity can be made static when the Static Entities plugin is loaded. While Specter is loaded
-- and turned on, the view of the scanner is seen under its overlay, an effect of Specter
-- (`effects/cl_scanner_overlay.lua`, shown by `Scanner:set_overlay`) with no config or player
-- switch of its own; without Specter, or while it is turned off, the scanner works the same and
-- shows no overlay.

PLUGIN:set_global('Scanner')

if SERVER and StaticEnts then
  StaticEnts:whitelist_ent 'fl_scanner_control_panel'
end

require_relative 'cl_hooks'
require_relative 'sv_hooks'
