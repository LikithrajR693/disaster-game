extends Node

const SAVE_PATH := "user://performance.cfg"
var mode := "BALANCED"

func _ready() -> void:
	var save := ConfigFile.new()
	if save.load(SAVE_PATH) == OK:
		mode = str(save.get_value("performance", "mode", mode))
	apply_mode(mode)

func apply_mode(value: String) -> void:
	mode = value.to_upper()
	match mode:
		"LOW":
			Engine.max_fps = 30
		"HIGH":
			Engine.max_fps = 60
		_:
			mode = "BALANCED"
			Engine.max_fps = 60
	var save := ConfigFile.new()
	save.set_value("performance", "mode", mode)
	var temp_path := SAVE_PATH + ".tmp"
	if save.save(temp_path) == OK:
		if FileAccess.file_exists(SAVE_PATH): DirAccess.remove_absolute(SAVE_PATH)
		DirAccess.rename_absolute(temp_path, SAVE_PATH)

func cycle_mode() -> String:
	var modes := ["LOW", "BALANCED", "HIGH"]
	var index := modes.find(mode)
	apply_mode(modes[(index + 1) % modes.size()])
	return mode
