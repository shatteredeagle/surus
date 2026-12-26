// The browser's Compatibility renderer draws these unshaded colours straight to the screen,
// without the last step that brightens dark tones. Doing that step on the light alone keeps
// the hue the same as in the desktop renderer.
float screen_light(float light) {
#if CURRENT_RENDERER == RENDERER_COMPATIBILITY
	return pow(max(light, 0.0), 1.0 / 2.2);
#else
	return light;
#endif
}
