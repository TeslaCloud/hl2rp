--- The look of the city at night under curfew: a dark, cold picture in which every light stands out
-- far. To the eye:
--
-- * The picture is a stop darker, with a cold blue cast over the shadows and the highlights and most
--   of the color gone; the middle tones are lifted a little, so that what a lamp lights stays
--   readable.
-- * Light glows far and wide around it: lamps, lit windows and muzzle flashes read as the brightest
--   things in the night, each in a broad halo.
-- * Heavy grain, slight sharpening of fine detail, color fringes that grow toward the corners, and
--   corners that darken from less than a third of the way out.
-- * A really dark place, one that reads below about a seventh of white on average, brightens by up
--   to a stop, which gives back the stop the look takes, so that an unlit street can still be read;
--   a view full of bright light darkens by up to a stop.
--
-- Parameters the look does not name stay neutral. On a daylight map the look makes the day dim and
-- blue, not night: it is meant for night maps.

LOOK.exposure = -1
LOOK.contrast = 1.05
LOOK.midtones = 0.08
LOOK.saturation = 0.3
LOOK.shadow_tint = Color(160, 190, 255)
LOOK.highlight_tint = Color(215, 230, 255)
LOOK.add_color = Color(0, 2, 9)
LOOK.sharpen = 0.2
LOOK.grain = 0.55
LOOK.chromatic_aberration = 2.5
LOOK.bloom = 1.8
LOOK.bloom_threshold = 0.6
LOOK.bloom_knee = 0.2
LOOK.bloom_radius = 56
LOOK.vignette = 0.6
LOOK.vignette_radius = 0.3
LOOK.adaptation = 1
LOOK.adaptation_dark = 0.14
LOOK.adaptation_brighten = 1
LOOK.adaptation_darken = 1
