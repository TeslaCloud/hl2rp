--- The bleak look of the city for bright, saturated daylight maps: the sun-drenched picture comes
-- out pale and cold, like the picture of a handheld camera without its lens, without turning to
-- mud and without a blown-out sky. To the eye:
--
-- * Colors lose more than a third of their saturation.
-- * The picture is a little darker, and everything above six tenths of white rolls off toward a
--   white that stays below the top, so that the sky and sunlit walls keep their gradation; the
--   shadows, hard already on such maps, are not darkened further.
-- * The shadows turn cool, the warmth leaves the sunlight and a faint blue lies over the whole
--   picture.
-- * Only light at white itself glows, and faintly: the sun, a muzzle flash, the brightest core of
--   a lamp; a sunlit wall never does.
-- * A light sensor grain, strongest in the shadows, slight sharpening of fine detail, color
--   fringes that grow toward the corners and none in the middle, and softly darker corners.
--
-- Parameters the look does not name stay neutral. On a dark overcast map the same values make
-- the picture a little darker, and its lamps glow no more than here, at their brightest cores
-- alone and too faintly to read as light; `sh_hl2rp_overcast.lua` is the look for those.

LOOK.saturation = 0.62
LOOK.exposure = -0.15
LOOK.shoulder = 1
LOOK.shoulder_start = 0.6
LOOK.shadow_tint = Color(220, 235, 255)
LOOK.highlight_tint = Color(245, 250, 255)
LOOK.add_color = Color(0, 1, 3)
LOOK.sharpen = 0.3
LOOK.grain = 0.2
LOOK.chromatic_aberration = 2
LOOK.bloom = 0.35
LOOK.bloom_threshold = 0.92
LOOK.bloom_knee = 0.05
LOOK.bloom_radius = 16
LOOK.vignette = 0.2
LOOK.vignette_radius = 0.6
