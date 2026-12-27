extends Node

const SAVE_PATH := "user://daily_challenge.cfg"
var last_date := ""
var best_score := 0
var active := false

func _ready() -> void:
	var save := ConfigFile.new()
	if save.load(SAVE_PATH) == OK:
		last_date = str(save.get_value("daily", "date", ""))
		best_score = int(save.get_value("daily", "best_score", 0))
	if last_date != today_key():
		best_score = 0

func today_key() -> String:
	return Time.get_date_string_from_system()

func mission_for_today() -> int:
	var hash_value := today_key().hash()
	return absi(hash_value) % Campaign.MISSION_METADATA.size()

func record_score(score: int) -> void:
	if not active:
		return
	if score <= best_score and last_date == today_key():
		return
	last_date = today_key()
	best_score = maxi(best_score, score)
	var save := ConfigFile.new()
	save.set_value("daily", "date", last_date)
	save.set_value("daily", "best_score", best_score)
	var temp_path := SAVE_PATH + ".tmp"
	if save.save(temp_path) == OK:
		if FileAccess.file_exists(SAVE_PATH): DirAccess.remove_absolute(SAVE_PATH)
		DirAccess.rename_absolute(temp_path, SAVE_PATH)
