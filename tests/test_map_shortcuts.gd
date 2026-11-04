extends SceneTree

func _init() -> void:
	call_deferred("_run")

func _run() -> void:
	await process_frame
	var flow := root.get_node("GameFlow")
	var save := root.get_node("SaveManager")
	save.unlock_map(&"park")
	flow.start_run(load("res://data/maps/neighborhood_map.tres"))
	await process_frame
	await process_frame
	var manager := get_first_node_in_group("map_manager")
	var key := InputEventKey.new()
	key.keycode = KEY_F2
	key.pressed = true
	manager._unhandled_input(key)
	await process_frame
	await process_frame
	manager = get_first_node_in_group("map_manager")
	assert(flow.selected_map.id == &"park", "F2 replaces the menu map selection")
	assert(manager._resolve_active_map().id == &"park", "new scene uses requested map")
	flow.story_chapter = load("res://data/story/chapter_01.tres") if ResourceLoader.exists("res://data/story/chapter_01.tres") else Resource.new()
	key.keycode = KEY_F1
	manager._unhandled_input(key)
	assert(flow.selected_map.id == &"park", "debug shortcut cannot change story map")
	flow.story_chapter = null
	root.get_node("AudioManager").shutdown()
	current_scene.queue_free()
	await process_frame
	print("test_map_shortcuts: OK")
	await create_timer(0.15, true, false, true).timeout
	quit(0)
