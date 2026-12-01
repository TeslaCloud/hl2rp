// The lens of a mask: what its wearer sees through its eyepieces, drawn for the Combine visor and
// for the gas mask with constants of their own. The whole view gets a slight cool tint. Toward the
// rim of the two eyepieces, which merge into one wide opening, the picture is magnified a little
// and darkened, black at the rim from an amount of 2 up, and a faint bluish ghost of its bright
// parts, mirrored through the middle of the screen, shows on the glass. Over that come, each at a
// strength of its own, faint scanlines that stay fixed to the screen and the picture of the scanner
// overlay: lines, rings and color fringes that brighten and darken the picture. The eyepieces move
// apart as the screen gets wider, up to an aspect ratio of 2.4, and no further, so at any aspect
// ratio of 1:1 or wider the rim does not reach within 0.6 of the half height from the middle of
// the screen: the picture there is the scene with the tint, the scanlines and the overlay alone.
// The alpha of the output is that of the screen copy, at least 1/255, so that no pixel of the screen
// is dropped: a pass is written nowhere its output alpha is 0. The material does not write alpha.
// s0: the screen copy ($basetexture), read through the sRGB conversion and written back through
//     it, so the shader works on linear values
// s1: the texture of the scanner overlay ($texture1), read as it is stored
//     ($linearread_texture1); a level of 0.5 leaves the picture as it is
// c11: x = amount (0 leaves the picture as it is, 1 is the default strength of the visor, 2 the
//      most), y = aspect ratio (width / height), z = scanline periods over the screen height
//      (height / period), w = 0.25 / period
// c12: x = the strength of the scanlines, on the scale of the amount (the amount for the visor, 0
//      for none), y = the opacity of the overlay, 0 to 1
// The period of the scanlines is a whole number of pixels that Lua chooses from the height, and
// every period darkens one row of pixels. The phase is moved by a quarter of a row and the dark
// part of a period is one row long, so every pixel center lies a quarter of a row away from both
// ends of it: one row per period stays dark if the texture coordinates sit up to half a pixel off
// the centers of the pixels.
// The overlay is laid over the picture as the game lays the scanner overlay, on the encoded levels
// of the picture: each level times twice the level of the overlay. At an opacity a the encoded
// level is multiplied by 1 + a * (2 * overlay - 1), which turns linear with the power of 2.2; at an
// opacity of 0 the picture is left exactly as it is.

#include "eyepieces.h"

sampler frame : register(s0);
sampler overlay : register(s1);
float4 lens : register(c11);
float4 layers : register(c12);

static const float spread = 0.33;
static const float widest = 2.4;
static const float radius = 1.15;
static const float blend = 0.9;
static const float rim_in = -0.36;
static const float rim_out = 0.22;
static const float bend = 0.012;
static const float darkening = 0.55;
static const float3 ghost_gain = float3(0.10, 0.115, 0.13);
static const float ghost_floor = 0.65;
static const float line_darkening = 0.05;
static const float3 tint = float3(-0.045, -0.008, 0.03);

struct PS_INPUT {
  float2 uv : TEXCOORD0;
};

float4 main(PS_INPUT i) : COLOR {
  float amount = lens.x;
  float aspect = lens.y;
  float opacity = layers.y;
  float2 p = (i.uv - 0.5) * float2(2 * aspect, 2);
  float rim = smoothstep(rim_in, rim_out, eyepieces(p, spread * min(aspect, widest), radius, blend));
  float2 uv = i.uv - (i.uv - 0.5) * (rim * rim * bend * amount);
  float4 center = tex2D(frame, uv);
  float3 rgb = center.rgb;
  float3 ghost = tex2D(frame, 1 - i.uv).rgb;
  float3 levels = 1 + opacity * (2 * tex2D(overlay, i.uv).rgb - 1);

  rgb += max(ghost - ghost_floor, 0) * ghost_gain * (rim * amount);
  rgb *= saturate(1 - darkening * amount * rim);
  rgb *= 1 + tint * amount;
  rgb *= 1 - line_darkening * layers.x * step(frac(i.uv.y * lens.z + lens.w), 4 * lens.w);
  rgb = opacity > 0 ? rgb * pow(max(levels, 0.0001), 2.2) : rgb;

  return float4(rgb, max(center.a, 1.0 / 255));
}
