--- The bleakest look of the city, for overcast, dusk and night maps: a gray, grainy picture with dark
-- corners, in which every light glows widely against it. To the eye:
--
-- * Colors drain almost to gray, with a cold cast that is strongest in the shadows.
-- * The darkest tones are crushed to black and the tones are spread from the middle, while the
--   middle tones are lifted a little, so that faces and signs in a dim place stay readable.
-- * Light above about two thirds of white glows far around it: lamps, lit windows, muzzle flashes
--   and a bright sky. Only the top quarter of the tones rolls off, softly, so that the glow
--   compresses instead of clipping flat.
-- * Heavy grain, strongest in the shadows, slight sharpening of fine detail, color fringes that grow
--   toward the corners, and corners that darken from a third of the way out.
-- * The picture follows the light a little more than under the overcast look: up to a stop and a
--   half brighter in a place that reads below about a seventh of white on average, and three
--   quarters of a stop darker in a view full of bright light.
--
-- Parameters the look does not name stay neutral. `sh_hl2rp_overcast.lua` is the restrained look of
-- the same maps.

LOOK.saturation = 0.22
LOOK.contrast = 1.12
LOOK.black_point = 0.025
LOOK.midtones = 0.06
LOOK.shoulder = 0.6
LOOK.shoulder_start = 0.75
LOOK.shadow_tint = Color(210, 225, 250)
LOOK.add_color = Color(0, 1, 3)
LOOK.sharpen = 0.25
LOOK.grain = 0.7
LOOK.chromatic_aberration = 3
LOOK.bloom = 2
LOOK.bloom_threshold = 0.65
LOOK.bloom_knee = 0.15
LOOK.bloom_radius = 40
LOOK.vignette = 0.55
LOOK.vignette_radius = 0.35
LOOK.adaptation = 1
LOOK.adaptation_dark = 0.15
LOOK.adaptation_brighten = 1.5
LOOK.adaptation_darken = 0.75
