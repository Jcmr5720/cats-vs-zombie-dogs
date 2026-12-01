extends RefCounted
## Local JSON is untrusted data. Never deserialize objects or load resources from it.
const MAX_BYTES := 2 * 1024 * 1024

static func read_text(path: String) -> Variant:
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null or file.get_length() > MAX_BYTES:
		return null
	return file.get_as_text()

static func parse(text: Variant) -> Variant:
	if not text is String:
		return null
	var json := JSON.new()
	return json.data if json.parse(text) == OK and json.data is Dictionary else null

static func atomic_write(path: String, temporary: String, text: String) -> bool:
	if text.to_utf8_buffer().size() > MAX_BYTES:
		return false
	var file := FileAccess.open(temporary, FileAccess.WRITE)
	if file == null:
		return false
	file.store_string(text)
	file.flush()
	var error := file.get_error()
	file.close()
	if error != OK:
		return false
	return DirAccess.rename_absolute(ProjectSettings.globalize_path(temporary),
		ProjectSettings.globalize_path(path)) == OK
