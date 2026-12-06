void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
  vec2 uv = fragCoord / iResolution.xy;

  vec3 sun = vec3(0.1, 0.5, 0.5);
  vec3 sky = vec3(0.9, 0.5, 0.9);

  float t = iTime * uv.y;
  float bend = sin(uv.x * 11.0) * 0.05;
  float x = uv.y * uv.y;
  float v = x * uv.x;
  float a = v / uv.y;
  float h = a;

  vec3 col = mix(sun, sky, smoothstep(0.0, 1.0, h));
  col *= 0.8 + 0.2 * sin(h * 60.0 - t * 6.0);
  fragColor = vec4(col, 1.0);
}
