class_name OptionsActions
extends RefCounted
## The Options sheet's actions, for main.gd's menu actions: opening it, its
## switches ("<name> on" or "<name> off" sets the matching setting) and the
## language sheet (the CONTROLS sheet's are ControlsSheet's). Loads only with
## the game scene, so it may name Save.


## Handles `act` if it is one of the Options sheet's; false if it isn't.
static func handle(act: String, menus: Menus) -> bool:
	if act == "options":
		menus.show_options()
	elif act == "language":
		menus.show_language()
	elif act.begins_with("language "):
		# "language system" follows the phone; otherwise a locale code.
		var code := act.get_slice(" ", 1)
		Save.set_locale("" if code == "system" else code)
		menus.show_language()
	elif _switch(act):
		menus.show_options()
	else:
		return false
	return true


## Sets the switch `act` names; false if `act` isn't one.
static func _switch(act: String) -> bool:
	var on := act.ends_with(" on")
	match act.trim_suffix(" on").trim_suffix(" off"):
		"music":
			Audio.set_music_enabled(on)
		"fx":
			Audio.set_fx_enabled(on)
		"vibration":
			Save.vibration_on = on
			Save.save_all()
			Haptics.feel("toggle")
		"ghost":
			Save.ghost_on = on
			Save.save_all()
		"full screen":
			set_full_screen(on)
		"reduce motion":
			Save.reduce_motion = on
			Save.save_all()
		_:
			return false
	return true


## The web version on a computer or console, not in a phone's browser.
static func on_computer() -> bool:
	return OS.has_feature("web") and not Motion.on_phone()


## A computer or console's browser (not a phone's, which keeps VIBRATION)
## offers FULL SCREEN in Options, and F switches it.
static func offers_full_screen() -> bool:
	return on_computer()


## The browser shows the game full screen.
static func full_screen() -> bool:
	return DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN


## Asks the browser to show the game full screen, or not. Browsers only allow
## it straight after a click or key press, which an Options row or F always is.
static func set_full_screen(on: bool) -> void:
	var mode := DisplayServer.WINDOW_MODE_FULLSCREEN if on else DisplayServer.WINDOW_MODE_WINDOWED
	DisplayServer.window_set_mode(mode)
