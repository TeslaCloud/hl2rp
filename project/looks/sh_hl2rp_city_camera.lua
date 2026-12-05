--- The picture of a camera of the city: the body camera look in the cold colors of the city, with a
-- lens that leaves more of the view straight. To the eye:
--
-- * A wide lens: lines that do not pass through the middle bow outward, the middle is magnified 1.21
--   times, and the corners darken; the rim of an image circle a little larger than the picture
--   rounds them off, on a 16:9 screen dimming their tips to a quarter of the light the lens leaves
--   them, not to black. The middle of the screen stays where it is; a label placed on the screen
--   from a position in the world misses its target by up to 79 pixels of a 1080p picture unless it
--   is placed with `Flux.to_screen` or goes through `Specter:distort_screen_position`.
-- * Colors almost gone, under a cold cyan cast; hard contrast with deep blacks.
-- * An exposure a little high with nothing to roll the highlights off, so bright parts clip to white,
--   and an automatic exposure that steers every view into a narrow band, up to two and a half stops
--   brighter and two darker, swinging a quarter of its step past the goal before it settles. On a
--   map with HDR lighting it moves the exposure of the engine.
-- * Heavy digital processing: strong bright and dark halos along edges, crisp fine detail, clear
--   blocks and banding of a low bit rate in dark flat areas, some color noise and grain in the
--   shadows, color fringes toward the corners, darker corners and a clear glow around lights.
-- * The camera moves with its wearer: every step sways the view twice as much as the headbob does,
--   the view wanders a little while standing still, and fast turns smear for a player who has the
--   motion blur on.
--
-- Parameters the look does not name stay neutral. `body_camera` of Specter is the same kind of
-- camera with a wider lens and pale, cool green color.

LOOK.lens_distortion = 0.5
LOOK.lens_falloff = 0.6
LOOK.lens_circle = 0.3
LOOK.exposure = 0.2
LOOK.contrast = 1.2
LOOK.black_point = 0.02
LOOK.saturation = 0.2
LOOK.shadow_tint = Color(190, 235, 230)
LOOK.highlight_tint = Color(220, 255, 245)
LOOK.add_color = Color(0, 6, 6)
LOOK.sharpen = 0.6
LOOK.sharpen_halo = 1
LOOK.compression = 0.5
LOOK.color_noise = 0.25
LOOK.grain = 0.4
LOOK.chromatic_aberration = 3
LOOK.bloom = 0.8
LOOK.bloom_threshold = 0.8
LOOK.bloom_radius = 24
LOOK.vignette = 0.35
LOOK.vignette_radius = 0.45
LOOK.adaptation = 1
LOOK.adaptation_dark = 0.35
LOOK.adaptation_bright = 0.45
LOOK.adaptation_brighten = 2.5
LOOK.adaptation_darken = 2
LOOK.adaptation_speed = 2
LOOK.adaptation_overshoot = 0.25
LOOK.adaptation_shoulder = 0
LOOK.headbob_steps = 2
LOOK.headbob_drift = 0.1
LOOK.motion_blur = 0.25
