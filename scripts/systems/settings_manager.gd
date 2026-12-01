extends Node
## Opciones del juego (Fase 08). Autoload "Settings": carga/guarda en un archivo
## propio (user://cats_vs_zombie_dogs_settings.json) y aplica los ajustes globales:
## pantalla completa, screen shake (on/off + intensidad), numeros de dano, FPS
## y volumen de audio.
##
## Mantiene su propio overlay de FPS (CanvasLayer) para que funcione en cualquier
## escena sin tocar cada HUD.

const SETTINGS_PATH: String = "user://cats_vs_zombie_dogs_settings.json"
const TEMP_PATH := "user://cats_vs_zombie_dogs_settings.tmp"
const JsonFile = preload("res://scripts/save/json_file.gd")
const MOVEMENT_ACTIONS := ["move_up", "move_down", "move_left", "move_right"]
const MOVEMENT_KEYS := [KEY_W, KEY_S, KEY_A, KEY_D]

## Niveles de intensidad de shake (texto -> multiplicador).
const SHAKE_LEVELS: Dictionary = {
	"bajo": 0.6,
	"medio": 1.0,
	"alto": 1.5,
}

signal settings_changed()

var _data: Dictionary = {}
var _fps_layer: CanvasLayer
var _fps_label: Label


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_load()
	_build_fps_overlay()
	apply_all()


func defaults() -> Dictionary:
	return {
		"fullscreen": false,
		"key_bindings": {},
		"language": "es",
		"shake_enabled": true,
		"shake_level": "medio",
		"damage_numbers": true,
		"visual_quality": "media",
		"visual_effects": true,
		"shadows": true,
		"show_fps": false,
		"skip_cinematics": false,
		"audio_master": 0.80,
		"audio_music": 0.60,
		"audio_sfx": 0.75,
		"audio_ui": 0.70,
		"audio_mute": false,
	}


# --- Carga / guardado --------------------------------------------------------

func _load() -> void:
	_data = defaults()
	if not FileAccess.file_exists(SETTINGS_PATH):
		_save()
		return
	var parsed: Variant = JsonFile.parse(JsonFile.read_text(SETTINGS_PATH))
	if parsed is Dictionary:
		_data = _sanitize(parsed)

func _sanitize(raw: Dictionary) -> Dictionary:
	var clean := defaults()
	for key in clean:
		var value: Variant = raw.get(key)
		match typeof(clean[key]):
			TYPE_BOOL:
				if value is bool:
					clean[key] = value
			TYPE_FLOAT:
				if typeof(value) in [TYPE_INT, TYPE_FLOAT] and is_finite(float(value)):
					clean[key] = clampf(float(value), 0.0, 1.0)
			TYPE_STRING:
				if value is String:
					var allowed: Array = {
						"language": ["es", "en"],
						"shake_level": ["bajo", "medio", "alto"],
						"visual_quality": ["baja", "media", "alta"],
					}.get(key, [])
					if value in allowed:
						clean[key] = value
	var bindings: Variant = raw.get("key_bindings")
	if bindings is Dictionary:
		var validated := {}
		var used := []
		for i in MOVEMENT_ACTIONS.size():
			var action: String = MOVEMENT_ACTIONS[i]
			var code: Variant = bindings.get(action, MOVEMENT_KEYS[i])
			if typeof(code) not in [TYPE_INT, TYPE_FLOAT] or not is_finite(float(code)):
				break
			if float(code) <= 0.0 or float(code) >= float(KEY_UNKNOWN):
				break
			var keycode := int(code)
			if float(code) != float(keycode) or keycode in used:
				break
			if keycode in [KEY_ESCAPE, KEY_ENTER, KEY_SPACE, KEY_TAB, KEY_UP, KEY_DOWN, KEY_LEFT, KEY_RIGHT] or (keycode >= KEY_F1 and keycode <= KEY_F12):
				break
			used.append(keycode)
			if bindings.has(action):
				validated[action] = keycode
		# If remapping is malformed, retain all default controls, not a partial conflict.
		if used.size() == MOVEMENT_ACTIONS.size():
			clean["key_bindings"] = validated
	return clean

func _save() -> void:
	if not JsonFile.atomic_write(SETTINGS_PATH, TEMP_PATH, JSON.stringify(_data, "\t")):
		push_warning("Settings: could not save; previous settings preserved.")


# --- Acceso ------------------------------------------------------------------

func get_value(key: String, default_value: Variant = null) -> Variant:
	return _data.get(key, default_value)


func set_value(key: String, value: Variant) -> void:
	if not _data.has(key):
		return
	var candidate := _data.duplicate(true)
	candidate[key] = value
	_data = _sanitize(candidate)
	_save()
	apply_all()
	settings_changed.emit()


# --- Aplicacion --------------------------------------------------------------

func apply_all() -> void:
	_apply_controls()
	TranslationServer.set_locale(str(_data.get("language", "es")))
	_apply_fullscreen()
	_apply_feedback()
	_apply_audio()
	_apply_fps()


func _apply_fullscreen() -> void:
	var mode := DisplayServer.WINDOW_MODE_FULLSCREEN if bool(_data.get("fullscreen", false)) else DisplayServer.WINDOW_MODE_WINDOWED
	if DisplayServer.window_get_mode() != mode:
		DisplayServer.window_set_mode(mode)


func _apply_feedback() -> void:
	var fb: Node = get_node_or_null("/root/Feedback")
	if fb == null:
		return
	var scale: float = 0.0
	if bool(_data.get("shake_enabled", true)):
		scale = float(SHAKE_LEVELS.get(str(_data.get("shake_level", "medio")), 1.0))
	fb.set("shake_scale", scale)
	fb.set("damage_numbers_enabled", bool(_data.get("damage_numbers", true)))
	if fb.has_method("apply_visual_quality"):
		fb.apply_visual_quality(
			StringName(str(_data.get("visual_quality", "media"))),
			bool(_data.get("visual_effects", true)),
			bool(_data.get("shadows", true))
		)


func _apply_audio() -> void:
	var audio: Node = get_node_or_null("/root/AudioManager")
	if audio == null:
		return
	if audio.has_method("set_master_volume"):
		audio.set_master_volume(float(_data.get("audio_master", 0.80)))
	if audio.has_method("set_music_volume"):
		audio.set_music_volume(float(_data.get("audio_music", 0.60)))
	if audio.has_method("set_sfx_volume"):
		audio.set_sfx_volume(float(_data.get("audio_sfx", 0.75)))
	if audio.has_method("set_ui_volume"):
		audio.set_ui_volume(float(_data.get("audio_ui", 0.70)))
	if audio.has_method("mute_all"):
		audio.mute_all(bool(_data.get("audio_mute", false)))


func _apply_fps() -> void:
	if is_instance_valid(_fps_layer):
		_fps_layer.visible = bool(_data.get("show_fps", false))


func _build_fps_overlay() -> void:
	_fps_layer = CanvasLayer.new()
	_fps_layer.layer = 100
	add_child(_fps_layer)
	_fps_label = Label.new()
	_fps_label.position = Vector2(8, 8)
	_fps_label.add_theme_font_size_override("font_size", 14)
	_fps_label.add_theme_color_override("font_color", Color(0.7, 1.0, 0.7))
	_fps_layer.add_child(_fps_label)
	_fps_layer.visible = false


func _process(_delta: float) -> void:
	if is_instance_valid(_fps_label) and _fps_layer.visible:
		_fps_label.text = "FPS: %d" % Engine.get_frames_per_second()


func _apply_controls() -> void:
	var start := InputEventJoypadButton.new()
	start.button_index = JOY_BUTTON_START
	if not InputMap.action_has_event("ui_cancel", start):
		InputMap.action_add_event("ui_cancel", start)
	var actions := MOVEMENT_ACTIONS
	var codes := MOVEMENT_KEYS
	var arrows := [KEY_UP, KEY_DOWN, KEY_LEFT, KEY_RIGHT]
	var bindings: Dictionary = _data.get("key_bindings", {}) if _data.get("key_bindings", {}) is Dictionary else {}
	for i in actions.size():
		InputMap.action_erase_events(actions[i])
		var key := InputEventKey.new()
		key.physical_keycode = int(bindings.get(actions[i], codes[i]))
		InputMap.action_add_event(actions[i], key)
		var arrow := InputEventKey.new()
		arrow.physical_keycode = arrows[i]
		InputMap.action_add_event(actions[i], arrow)
		var stick := InputEventJoypadMotion.new()
		stick.axis = JOY_AXIS_LEFT_Y if i < 2 else JOY_AXIS_LEFT_X
		stick.axis_value = -1.0 if i in [0, 2] else 1.0
		InputMap.action_add_event(actions[i], stick)
		var pad := InputEventJoypadButton.new()
		pad.button_index = [JOY_BUTTON_DPAD_UP, JOY_BUTTON_DPAD_DOWN, JOY_BUTTON_DPAD_LEFT, JOY_BUTTON_DPAD_RIGHT][i]
		InputMap.action_add_event(actions[i], pad)
		InputMap.action_set_deadzone(actions[i], 0.2)
