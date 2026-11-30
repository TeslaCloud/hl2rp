// The eyepieces of a mask as seen from inside: two round eyepieces side by side, merged into one
// opening by a smooth minimum so that no seam runs between them.
// p: the position on the screen, with 0 at the middle, the y axis from -1 at the top to 1 at the
//    bottom and the x axis in the same units (from minus to plus the aspect ratio), so that
//    circles stay round at any aspect ratio
// spread: how far the center of each eyepiece is from the middle, along x
// radius: the radius of each eyepiece
// blend: how wide the merge is; the opening grows by up to a quarter of it where the eyepieces
//        meet
// Returns the signed distance to the rim of the opening: negative inside, 0 on the rim and
// positive on the frame of the mask.

float eyepieces(float2 p, float spread, float radius, float blend) {
  float2 q = float2(abs(p.x), p.y);
  float near = length(q - float2(spread, 0)) - radius;
  float far = length(q + float2(spread, 0)) - radius;
  float h = saturate(0.5 + 0.5 * (far - near) / blend);

  return lerp(far, near, h) - blend * h * (1 - h);
}
