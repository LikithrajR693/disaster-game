extends Node

signal achievement_unlocked(id: String, title: String)
const SAVE_PATH := "user://achievements.cfg"
var unlocked: Dictionary = {}
const DEFINITIONS := {"first_response": "FIRST RESPONSE", "zero_protocol_violations": "CALM UNDER PRESSURE", "all_residents": "NO ONE LEFT BEHIND", "all_hazards": "HAZARD SPECIALIST", "perfect_mission": "DISTINGUISHED SERVICE", "campaign_complete": "DISTRICT COORDINATOR"}

func _ready() -> void:
	var save := ConfigFile.new()
	if save.load(SAVE_PATH) == OK:
		var value: Variant = save.get_value("achievements", "unlocked", {})
		if value is Dictionary:
			unlocked = value

func evaluate_report(report: Dictionary, mission_id: int) -> void:
	_unlock("first_response")
	if int(report.get("critical_decisions", 0)) == 0: _unlock("zero_protocol_violations")
	if int(report.get("residents", 0)) >= 2: _unlock("all_residents")
	if int(report.get("hazards", 0)) >= 3: _unlock("all_hazards")
	if report.get("outcome", "").begins_with("EXCEPTIONAL"): _unlock("perfect_mission")
	if mission_id == 2 and report.get("passed", false): _unlock("campaign_complete")

func _unlock(id: String) -> void:
	if unlocked.has(id): return
	unlocked[id] = Time.get_datetime_string_from_system()
	_save()
	achievement_unlocked.emit(id, DEFINITIONS.get(id, id.to_upper()))

func _save() -> void:
	var save := ConfigFile.new()
	save.set_value("achievements", "unlocked", unlocked)
	var temp_path := SAVE_PATH + ".tmp"
	if save.save(temp_path) == OK:
		if FileAccess.file_exists(SAVE_PATH): DirAccess.remove_absolute(SAVE_PATH)
		DirAccess.rename_absolute(temp_path, SAVE_PATH)
