extends SceneTree

func _init() -> void:
	call_deferred("_run")

func _run() -> void:
	await process_frame
	var settings := root.get_node("Settings")
	settings.set_value("key_bindings", {"move_up": KEY_I})
	var events := InputMap.action_get_events("move_up")
	assert(events[0] is InputEventKey and events[0].physical_keycode == KEY_I)
	assert(events[1].physical_keycode == KEY_UP, "arrows remain available")
	assert(events[2] is InputEventJoypadMotion and events[2].axis_value == -1.0)
	assert(events[3] is InputEventJoypadButton)
	settings._load()
	assert(settings.get_value("key_bindings")["move_up"] == KEY_I, "bindings persist")
	settings.set_value("key_bindings", {})
	assert(InputMap.action_get_events("move_up")[0].physical_keycode == KEY_W)
	settings.set_value("language", "en")
	assert(TranslationServer.translate("Como jugar") == "How to play")
	assert(TranslationServer.translate("QUICK_START").contains("Firing is automatic"))
	settings.set_value("language", "es")
	var menu: Control = load("res://scenes/menus/MainMenu.tscn").instantiate()
	root.add_child(menu)
	menu._show_help()
	var has_help := false
	for child in menu.get_children():
		if child is AcceptDialog:
			has_help = child.dialog_text.contains("disparo es automático")
	assert(has_help, "in-game beginner guide available")
	menu.queue_free()
	await process_frame
	root.get_node("AudioManager").shutdown()
	print("test_controls: OK")
	await create_timer(0.15, true, false, true).timeout
	quit(0)
