--- The bleak look of the city for overcast, dusk and night maps, the schema's default (the
-- 'specter_look' config in `hl2rp.yml`): gray, dark scenes stay readable while lamps and lit
-- windows glow against them, like the picture of a handheld camera without its lens. To the eye:
--
-- * Colors drain to a cold, low saturation; the tones stay as the map has them, so that the
--   darkest parts keep their separation and faces and signs at mid gray stay where they are.
-- * The shadows turn cool and a faint blue lies over the whole picture.
-- * Only the top fifth of the tones rolls off softly, so that the glow around a lamp compresses
--   instead of clipping flat while white stays close to white.
-- * Light above four fifths of white glows widely: lamps, lit windows and muzzle
--   flashes read as light, while a gray overcast sky below seven tenths of white does not glow.
-- * A quiet sensor grain, strongest in the shadows, slight sharpening of fine detail, color
--   fringes that grow toward the corners and none in the middle, and softly darker corners.
--
-- Parameters the look does not name stay neutral. On a bright daylight map the same values
-- leave the picture bright and make sunlit walls glow at their edges; `sh_hl2rp_sunny.lua` is
-- the look for those.

LOOK.saturation = 0.72
LOOK.shoulder = 0.5
LOOK.shoulder_start = 0.8
LOOK.shadow_tint = Color(230, 240, 255)
LOOK.add_color = Color(0, 1, 3)
LOOK.sharpen = 0.3
LOOK.grain = 0.25
LOOK.chromatic_aberration = 2
LOOK.bloom = 1.2
LOOK.bloom_threshold = 0.8
LOOK.bloom_knee = 0.1
LOOK.bloom_radius = 20
LOOK.vignette = 0.25
LOOK.vignette_radius = 0.55
