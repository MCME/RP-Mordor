// 26.3's copy of assets/minecraft/shaders/include/mcme_hook_vertex_end.glsl, translated by ResourcePackScripts' shader_base.py: don't edit it.
#ifndef MCME_MCME_HOOK_VERTEX_END_GLSL
#define MCME_MCME_HOOK_VERTEX_END_GLSL
// the fire eye is fogged as one thing, at its centre's distance - not by its
// quad's far-flung corners, smeared across it
if (fireLayer >= 0) {
    MCME_FOG_DISTANCE(fireCentre);
}
#if defined(MCME_MC_26_4) && !defined(OIT)
// a glow layer at the far plane (fire_eye_main.glsl): just short of it, at a
// depth of 1e-7. 26.4's depth is reversed, so the far plane is at 0 - or at
// -1 under OpenGL's -1 to 1, told apart by the projection, which then keeps
// about 1 in [2][2] (0 to 1 keeps near / (far - near) there)
if (fireFar) {
    float farNdc = MCME_PROJECTION[2][2] > 0.5 ? -1.0 : 0.0;
    gl_Position.z = gl_Position.w * (farNdc + 1.0e-7 * (1.0 - farNdc));
}
#endif
#endif
