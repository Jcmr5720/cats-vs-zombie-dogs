extends VBoxContainer
## Keyboard remapping preserves arrow keys and controller bindings.
const ACTIONS := ["move_up", "move_down", "move_left", "move_right"]
const LABELS := ["Mover arriba", "Mover abajo", "Mover izquierda", "Mover derecha"]
var _waiting := ""
var _button: Button
var _buttons: Dictionary = {}
var _settings: Node

func _ready() -> void:
	_settings = get_node("/root/Settings")
	for i in ACTIONS.size():
		var row := HBoxContainer.new()
		var label := Label.new()
		label.text = LABELS[i]
		label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(label)
		var action: String = ACTIONS[i]
		var button := Button.new()
		button.custom_minimum_size = Vector2(180, 38)
		button.pressed.connect(func() -> void:
			_refresh()
			_waiting = action
			_button = button
			button.text = tr("Pulsa una tecla (Esc cancela)"))
		_buttons[action] = button
		row.add_child(button)
		add_child(row)
	var reset := Button.new()
	reset.text = "Restaurar controles"
	reset.pressed.connect(func() -> void:
		_settings.set_value("key_bindings", {})
		_waiting = ""
		_refresh())
	add_child(reset)
	_refresh()

func _refresh() -> void:
	var bindings: Dictionary = _settings.get_value("key_bindings", {})
	for i in ACTIONS.size():
		_buttons[ACTIONS[i]].text = OS.get_keycode_string(int(bindings.get(ACTIONS[i], [KEY_W, KEY_S, KEY_A, KEY_D][i])))

func _input(event: InputEvent) -> void:
	if _waiting.is_empty() or not event is InputEventKey or not event.pressed or event.echo:
		return
	get_viewport().set_input_as_handled()
	if event.keycode == KEY_ESCAPE:
		_waiting = ""
		_refresh()
		return
	# Menu, debug and arrow keys keep their existing roles.
	if event.keycode in [KEY_ENTER, KEY_SPACE, KEY_TAB, KEY_UP, KEY_DOWN, KEY_LEFT, KEY_RIGHT] or event.keycode >= KEY_F1 and event.keycode <= KEY_F12:
		return
	var bindings: Dictionary = _settings.get_value("key_bindings", {}).duplicate()
	var code: int = event.physical_keycode if event.physical_keycode != 0 else event.keycode
	for i in ACTIONS.size():
		if ACTIONS[i] != _waiting and int(bindings.get(ACTIONS[i], [KEY_W, KEY_S, KEY_A, KEY_D][i])) == code:
			return
	bindings[_waiting] = code
	_settings.set_value("key_bindings", bindings)
	_waiting = ""
	_refresh()
