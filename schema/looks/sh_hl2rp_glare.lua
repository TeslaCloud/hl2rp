--- The harsh look of the city under a hard sun, for bright daylight maps: deep shadows, burning
-- highlights and light that blooms wide. To the eye:
--
-- * Hard contrast: the tones are spread far from the middle and the darkest ones are crushed to
--   black, so shade is deep and sunlit surfaces are bright.
-- * The picture is exposed a little high and only the top seventh of the tones rolls off, and only
--   a little: sunlit walls, pavement and the sky near the sun burn out to white.
-- * Warm highlights and cool shadows; colors keep most of their saturation.
-- * Light close to white glows far around it.
-- * A faint grain, sharpening of fine detail, color fringes that grow toward the corners, and
--   slightly darker corners.
-- * A view brighter than half of white on average is taken down, up to a stop, so that the glare
--   does not swallow the whole picture; a really dark place, a cave or a sewer, brightens by up to
--   two and a half stops, and the daylight that falls into it is blinding.
--
-- Parameters the look does not name stay neutral. `sh_hl2rp_sunny.lua` is the restrained look of the
-- same maps.

LOOK.exposure = 0.3
LOOK.contrast = 1.4
LOOK.black_point = 0.04
LOOK.saturation = 0.8
LOOK.shoulder = 0.25
LOOK.shoulder_start = 0.85
LOOK.shadow_tint = Color(205, 225, 255)
LOOK.highlight_tint = Color(255, 238, 205)
LOOK.sharpen = 0.4
LOOK.grain = 0.15
LOOK.chromatic_aberration = 2
LOOK.bloom = 1.3
LOOK.bloom_threshold = 0.8
LOOK.bloom_knee = 0.12
LOOK.bloom_radius = 44
LOOK.vignette = 0.2
LOOK.vignette_radius = 0.55
LOOK.adaptation = 1
LOOK.adaptation_dark = 0.2
LOOK.adaptation_bright = 0.5
LOOK.adaptation_brighten = 2.5
LOOK.adaptation_darken = 1
