if (!surface_exists(application_surface)) exit;

var _pos = application_get_position();
var _vw  = camera_get_view_width(view_camera[0]);
var _vh  = camera_get_view_height(view_camera[0]);
var _hw  = ceil(_vw / 2), _hh = ceil(_vh / 2);   // half the game's resolution

// (re)make the half-size surfaces if they're missing
var _mk = function(_s, _w, _h) {
    if (surface_exists(_s) && surface_get_width(_s) == _w && surface_get_height(_s) == _h) return _s;
    if (surface_exists(_s)) surface_free(_s);
    return surface_create(_w, _h);
};
half_src = _mk(half_src, _hw, _hh);
blur_a   = _mk(blur_a, _hw, _hh);
blur_b   = _mk(blur_b, _hw, _hh);
glow_a   = _mk(glow_a, _hw, _hh);
glow_b   = _mk(glow_b, _hw, _hh);

var _filter = gpu_get_texfilter();
gpu_set_blendenable(false);
draw_clear(c_black);

if (!post_on)
{
    // effect off: just the plain screen
    gpu_set_texfilter(false);
    draw_surface_stretched(application_surface, _pos[0], _pos[1], _pos[2] - _pos[0], _pos[3] - _pos[1]);
}
else
{
    gpu_set_texfilter(true);

    // 1. a half-size copy of the screen
    surface_set_target(half_src);
    draw_surface_stretched(application_surface, 0, 0, _hw, _hh);
    surface_reset_target();

    // tap spacing: the same distances as before, in half-size pixels
    var _bs = post_spread / 3 / 2;
    var _gs = post_glow_spread / 3 / 2;

    shader_set(shd_dream_post);
    shader_set_uniform_f(u_post_thresh, post_thresh);

    // 2. blur: across, then down
    shader_set_uniform_f(u_post_mode, 0);
    shader_set_uniform_f(u_post_dir, _bs / _hw, 0);
    surface_set_target(blur_a); draw_surface(half_src, 0, 0); surface_reset_target();
    shader_set_uniform_f(u_post_dir, 0, _bs / _hh);
    surface_set_target(blur_b); draw_surface(blur_a, 0, 0);   surface_reset_target();

    // 3. glow: bright parts across, then down
    shader_set_uniform_f(u_post_mode, 1);
    shader_set_uniform_f(u_post_dir, _gs / _hw, 0);
    surface_set_target(glow_a); draw_surface(half_src, 0, 0); surface_reset_target();
    shader_set_uniform_f(u_post_mode, 0);
    shader_set_uniform_f(u_post_dir, 0, _gs / _hh);
    surface_set_target(glow_b); draw_surface(glow_a, 0, 0);   surface_reset_target();

    // 4. the sharp screen with the blur and glow mixed in, straight to the window
    shader_set_uniform_f(u_post_mode, 2);
    shader_set_uniform_f(u_post_soft, post_soft);
    shader_set_uniform_f(u_post_glow, post_glow);
    texture_set_stage(s_post_blur, surface_get_texture(blur_b));
    texture_set_stage(s_post_glow, surface_get_texture(glow_b));
    gpu_set_tex_filter_ext(s_post_blur, true);
    gpu_set_tex_filter_ext(s_post_glow, true);
    gpu_set_texfilter(false);   // the sharp part stays crisp
    draw_surface_stretched(application_surface, _pos[0], _pos[1], _pos[2] - _pos[0], _pos[3] - _pos[1]);
    shader_reset();
}

gpu_set_texfilter(_filter);
gpu_set_blendenable(true);

if (show_fps)
{
    draw_set_colour(c_yellow);
    draw_text(_pos[0] + 8, _pos[1] + 8, "fps " + string(fps) + "  (could do " + string(floor(fps_real)) + ")");
    draw_set_colour(c_white);
}