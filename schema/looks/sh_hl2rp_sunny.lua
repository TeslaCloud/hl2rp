--- The look of the city for bright daylight maps, made to feel the way a picture with real
-- highlights does: black is black, most of the picture sits well below white, and only light
-- itself reaches it. To the eye:
--
-- * The picture follows the light, on a map with HDR lighting by the exposure of the engine. A
--   view full of sunlit ground, walls or sky is taken down until it sits in the middle of the
--   range, up to a stop and a half, so that the sky keeps its blue and its clouds and a wall in
--   the sun its surface, and the shade next to them is deep. A really dark place, a cave or a
--   sewer, brightens by up to two and a half stops over several seconds, enough to read it, and
--   the daylight that falls into it is blinding, far brighter than a fire or a lamp next to it.
--   Coming out of the sun, such a place is black at first. Under a roof with the sunny street
--   still in view nothing changes.
-- * Colors lose a third of their saturation, and the shadows turn slightly cool.
-- * The tones are spread a little from the middle and only the top fifth rolls off: white stays
--   white.
-- * Light close to white glows widely: the sky near the sun, a white wall in direct sun, the
--   cores of lamps and flames and, from a dark place, every doorway and patch of sun.
-- * A faint sensor grain, slight sharpening of fine detail, color fringes that grow toward the
--   corners and none in the middle, and slightly darker corners.
--
-- Parameters the look does not name stay neutral. On a dark overcast map the adaptation takes
-- the whole map for a dark place and brightens it; `sh_hl2rp_overcast.lua` is the look for
-- those, and follows the light far less.

LOOK.saturation = 0.68
LOOK.contrast = 1.1
LOOK.midtones = -0.03
LOOK.shoulder = 0.3
LOOK.shoulder_start = 0.8
LOOK.shadow_tint = Color(225, 238, 255)
LOOK.add_color = Color(0, 0, 1)
LOOK.sharpen = 0.35
LOOK.grain = 0.15
LOOK.chromatic_aberration = 1.5
LOOK.bloom = 0.6
LOOK.bloom_threshold = 0.85
LOOK.bloom_knee = 0.1
LOOK.bloom_radius = 24
LOOK.adaptation = 1
LOOK.adaptation_dark = 0.2
LOOK.adaptation_bright = 0.5
LOOK.adaptation_brighten = 2.5
LOOK.adaptation_darken = 1.5
LOOK.vignette = 0.15
LOOK.vignette_radius = 0.6
