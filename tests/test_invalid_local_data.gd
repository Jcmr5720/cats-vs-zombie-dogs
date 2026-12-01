extends SceneTree

const SaveData = preload("res://scripts/save/save_data.gd")
const JsonFile = preload("res://scripts/save/json_file.gd")

func _init() -> void:
	call_deferred("_run")

func _run() -> void:
	await process_frame
	var save := root.get_node("SaveManager")
	var settings := root.get_node("Settings")
	var malformed := {
		"best_time_by_map": {"neighborhood": {}, "park": -10, "industrial_alley": 12.5},
		"total_sardines": 1e100,
		"mission_stat_kills": "invalid",
		"plague_unlocked_neighborhood": 100,
		"story_clear_test": "true",
	}
	var clean := SaveData.sanitize(malformed)
	assert(not clean["best_time_by_map"].has("neighborhood"))
	assert(clean["best_time_by_map"]["park"] == 0.0)
	assert(clean["best_time_by_map"]["industrial_alley"] == 12.5)
	assert(clean["total_sardines"] == SaveData.MAX_SAFE_INT)
	assert(clean["mission_stat_kills"] == 0)
	assert(clean["plague_unlocked_neighborhood"] == 5)
	assert(not clean["story_clear_test"])

	# A real damaged settings file must not make autoload or menu construction fail.
	var file := FileAccess.open(settings.SETTINGS_PATH, FileAccess.WRITE)
	file.store_string(JSON.stringify({
		"audio_master": {}, "audio_music": 9, "audio_sfx": -2,
		"fullscreen": "false", "language": "invalid",
		"key_bindings": {"move_up": {}, "move_down": KEY_W},
		"visual_quality": 12,
	}))
	file.close()
	settings._load()
	settings.apply_all()
	assert(settings.get_value("audio_master") == 0.8)
	assert(settings.get_value("audio_music") == 1.0)
	assert(settings.get_value("audio_sfx") == 0.0)
	assert(not settings.get_value("fullscreen"))
	assert(settings.get_value("language") == "es")
	assert(settings.get_value("key_bindings").is_empty())
	assert(InputMap.action_get_events("move_up")[0].physical_keycode == KEY_W)
	assert(settings.get_value("visual_quality") == "media")
	settings.set_value("key_bindings", {"move_up": KEY_I})
	assert(settings.get_value("key_bindings")["move_up"] == KEY_I)
	settings.set_value("key_bindings", {"move_up": KEY_S})
	assert(settings.get_value("key_bindings").is_empty())

	# Oversized save: restore last valid progress, keep original on disk.
	save.set_value("recovery_marker", 456)
	assert(save.save())
	file = FileAccess.open(save.SAVE_PATH, FileAccess.WRITE)
	file.store_buffer(PackedByteArray([65]))
	file.seek(JsonFile.MAX_BYTES)
	file.store_8(65)
	file.close()
	assert(JsonFile.read_text(save.SAVE_PATH) == null)
	save.load_save()
	assert(save.get_value("recovery_marker", 0) == 456)
	file = FileAccess.open(save.BACKUP_PATH, FileAccess.READ)
	assert(file.get_length() == JsonFile.MAX_BYTES + 1)
	file.close()
	assert(JsonFile.parse(JsonFile.read_text(save.SAVE_PATH)) is Dictionary)
	await create_timer(0.15, true, false, true).timeout
	root.get_node("AudioManager").shutdown()
	print("test_invalid_local_data: OK")
	await create_timer(0.15, true, false, true).timeout
	quit(0)
