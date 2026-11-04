extends SceneTree

func _init() -> void:
	call_deferred("_run")

func _run() -> void:
	await process_frame
	var save := root.get_node("SaveManager")
	var missions := root.get_node("Missions")
	save.force_reset_save_for_tests()
	missions.add(&"kills", 499)
	missions._process(10.0)
	save.load_save()
	assert(missions.get_stat(&"kills") == 499, "autosave retains incomplete mission progress")
	missions.add(&"kills", 1)
	var reward: int = save.get_sardines()
	save.load_save()
	assert(missions.is_done(&"kills_1"), "completed mission persisted immediately")
	assert(save.get_sardines() == reward and reward > 0, "reward persisted")
	missions.add(&"kills", 1)
	assert(save.get_sardines() == reward, "reward granted exactly once")
	save.set_value("recovery_marker", 123)
	save.save()
	var file := FileAccess.open(save.SAVE_PATH, FileAccess.WRITE)
	file.store_string("{interrupted")
	file.close()
	file = null
	save.load_save()
	assert(save.get_value("recovery_marker", 0) == 123, "restore last valid save")
	assert(FileAccess.file_exists(save.BACKUP_PATH), "preserve corrupt file for diagnosis")
	assert(typeof(JSON.parse_string(FileAccess.get_file_as_string(save.SAVE_PATH))) == TYPE_DICTIONARY)
	# A failed temporary write must not truncate the valid main file.
	var before := FileAccess.get_file_as_string(save.SAVE_PATH)
	assert(not save._atomic_write(save.SAVE_PATH, "user://missing/invalid.tmp", "{}"))
	assert(FileAccess.get_file_as_string(save.SAVE_PATH) == before)
	save.reset_progress()
	var reset_recovery: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(save.RECOVERY_PATH))
	assert(int(reset_recovery["total_sardines"]) == 0, "reset also replaces recovery progress")
	assert(not reset_recovery.has("recovery_marker"))
	# Let queued UI playback initialize before requesting audio shutdown.
	await create_timer(0.15, true, false, true).timeout
	root.get_node("AudioManager").shutdown()
	print("test_persistence: OK")
	await create_timer(0.15, true, false, true).timeout
	quit(0)
