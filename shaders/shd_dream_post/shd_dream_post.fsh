// soft blur + soft glow for the whole screen, done in cheap passes:
//   mode 0: 7-tap blur along u_dir
//   mode 1: same, but only the bright parts (the glow's first pass)
//   mode 2: final mix: sharp screen + blurred copy + glow
varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform float u_mode;
uniform vec2  u_dir;        // distance between blur taps, in texture coords
uniform float u_thresh;     // how bright (overall) something has to be before it glows (0-1)
uniform float u_soft;       // how much of the blurred image is mixed in (0 = sharp, 1 = fully blurred)
uniform float u_glow;       // how strongly bright areas bloom
uniform sampler2D u_blur_tex;
uniform sampler2D u_glow_tex;

void main()
{
    if (u_mode < 1.5)
    {
        vec3  sum   = vec3(0.0);
        float total = 0.0;
        for (int i = -3; i <= 3; i++)
        {
            float k = exp(-float(i * i) / 8.0);   // same soft falloff as before, one axis at a time
            vec3  c = texture2D(gm_BaseTexture, v_vTexcoord + u_dir * float(i)).rgb;
            if (u_mode > 0.5)
            {
                float lum = dot(c, vec3(0.299, 0.587, 0.114));
                c *= max(lum - u_thresh, 0.0) / max(1.0 - u_thresh, 0.001);
            }
            sum   += c * k;
            total += k;
        }
        gl_FragColor = vec4(sum / total, 1.0);
    }
    else
    {
        vec3 sharp = texture2D(gm_BaseTexture, v_vTexcoord).rgb;
        vec3 blur  = texture2D(u_blur_tex, v_vTexcoord).rgb;
        vec3 glow  = texture2D(u_glow_tex, v_vTexcoord).rgb;
        gl_FragColor = vec4(mix(sharp, blur, u_soft) + glow * u_glow, 1.0);
    }
}