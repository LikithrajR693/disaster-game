extends Node

# Campaign Manager for READY OR NOT: THE LAST 10 MINUTES
# Tracks campaign state, mission scoring, NDMA knowledge evaluations, settings, and reports.

signal mission_completed_signal(mission_id: int, report: Dictionary)
signal settings_changed

var mission_id: int = 0
var completed: Array[bool] = [false, false, false]
var unlocked: Array[bool] = [true, false, false] # Unlocks sequentially
var reports: Dictionary = {}
var onboarding_complete: bool = false
const SAVE_PATH := "user://campaign.cfg"
const SAVE_VERSION := 1

# Settings State
var sound_enabled: bool = true:
	set(val):
		if sound_enabled == val:
			return
		sound_enabled = val
		SoundManager.sound_enabled = val
		settings_changed.emit()
		_save_settings()
var sfx_volume: float = 0.8: # 0.0 to 1.0
	set(val):
		var clamped_volume := clampf(val, 0.0, 1.0)
		if is_equal_approx(sfx_volume, clamped_volume):
			return
		sfx_volume = clamped_volume
		SoundManager.set_master_volume(sfx_volume)
		settings_changed.emit()
		_save_settings()
var screen_shake_enabled: bool = true: # Full or Reduced
	set(val):
		if screen_shake_enabled == val:
			return
		screen_shake_enabled = val
		settings_changed.emit()
		_save_settings()
var haptics_enabled: bool = true:
	set(val):
		haptics_enabled = val
		_save_settings()
var high_contrast_enabled: bool = false:
	set(val):
		high_contrast_enabled = val
		settings_changed.emit()
		_save_settings()

var tactical_scan_active: bool = false
var modal_active: bool = false

const MISSION_METADATA: Array[Dictionary] = [
	{
		"id": 0,
		"act": "ACT 1",
		"title": "THE GROUND REMEMBERS",
		"disaster": "RICHTER 6.8 EARTHQUAKE",
		"location": "Aaranya Vidyalaya & Main Avenue",
		"subtitle": "Sudden ground rupture in Aaranya Town. Protect immediately with Drop-Cover-Hold, then assess structural hazards.",
		"target_safe_zone": "Town Ground (Open Sky Assembly Area)",
		"time_limit": 600,
		"required_residents": 2,
		"required_hazards": 3,
		"color": Color("#E8C66A")
	},
	{
		"id": 1,
		"act": "ACT 2",
		"title": "THE RISING LINE",
		"disaster": "FLASH FLOOD & LIVE WIRES",
		"location": "Health Clinic & Low-Lying Roads",
		"subtitle": "Canal breach and flash flood warning. Avoid submerged roads and guide vulnerable residents to high ground.",
		"target_safe_zone": "Elevated Community Hall Shelter (Plinth Level +2.5m)",
		"time_limit": 600,
		"required_residents": 2,
		"required_hazards": 3,
		"color": Color("#4BA3E3")
	},
	{
		"id": 2,
		"act": "ACT 3",
		"title": "THE LAST EXIT",
		"disaster": "RESIDENTIAL TOWER INFERNO",
		"location": "Ward 4 Residential Complex",
		"subtitle": "Fire outbreak in Aaranya Residential Tower. Sound the alarm, avoid elevators & smoke, evacuate via stairs.",
		"target_safe_zone": "External Fire Assembly Perimeter (50m clear zone)",
		"time_limit": 600,
		"required_residents": 2,
		"required_hazards": 3,
		"color": Color("#E0533C")
	}
]

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_load_campaign()
	var settings := ConfigFile.new()
	var load_result := settings.load("user://settings.cfg")
	if load_result == ERR_FILE_NOT_FOUND:
		return
	if load_result != OK:
		push_error("Unable to load saved settings: %s" % error_string(load_result))
		return
	var saved_sound: Variant = settings.get_value("audio", "enabled", sound_enabled)
	if typeof(saved_sound) == TYPE_BOOL:
		sound_enabled = saved_sound
	var saved_volume: Variant = settings.get_value("audio", "volume", sfx_volume)
	if typeof(saved_volume) == TYPE_FLOAT or typeof(saved_volume) == TYPE_INT:
		sfx_volume = float(saved_volume)
	var saved_shake: Variant = settings.get_value("accessibility", "screen_shake", screen_shake_enabled)
	if typeof(saved_shake) == TYPE_BOOL:
		screen_shake_enabled = saved_shake
	var saved_haptics: Variant = settings.get_value("accessibility", "haptics", haptics_enabled)
	if typeof(saved_haptics) == TYPE_BOOL:
		haptics_enabled = saved_haptics
	var saved_contrast: Variant = settings.get_value("accessibility", "high_contrast", high_contrast_enabled)
	if typeof(saved_contrast) == TYPE_BOOL:
		high_contrast_enabled = saved_contrast
	onboarding_complete = bool(settings.get_value("campaign", "onboarding_complete", false))

func _save_settings() -> void:
	var settings := ConfigFile.new()
	settings.set_value("audio", "enabled", sound_enabled)
	settings.set_value("audio", "volume", sfx_volume)
	settings.set_value("accessibility", "screen_shake", screen_shake_enabled)
	settings.set_value("accessibility", "haptics", haptics_enabled)
	settings.set_value("accessibility", "high_contrast", high_contrast_enabled)
	settings.set_value("campaign", "onboarding_complete", onboarding_complete)
	var settings_path := "user://settings.cfg"
	var temp_path := settings_path + ".tmp"
	var save_result := settings.save(temp_path)
	if save_result == OK:
		if FileAccess.file_exists(settings_path):
			DirAccess.remove_absolute(settings_path)
		save_result = DirAccess.rename_absolute(temp_path, settings_path)
	if save_result != OK:
		push_error("Unable to save settings: %s" % error_string(save_result))

func reset_campaign() -> void:
	mission_id = 0
	completed = [false, false, false]
	unlocked = [true, false, false]
	reports.clear()
	_save_campaign()

func unlock_next_mission(current_id: int) -> void:
	if current_id + 1 < unlocked.size():
		unlocked[current_id + 1] = true
	_save_campaign()

func record_report(id: int, report: Dictionary) -> void:
	reports[id] = report
	if report.get("passed", false):
		completed[id] = true
		unlock_next_mission(id)
	_save_campaign()
	mission_completed_signal.emit(id, report)

func _load_campaign() -> void:
	var save := ConfigFile.new()
	if save.load(SAVE_PATH) != OK:
		return
	if int(save.get_value("campaign", "version", 0)) != SAVE_VERSION:
		return
	mission_id = clampi(int(save.get_value("campaign", "mission_id", 0)), 0, MISSION_METADATA.size() - 1)
	completed = _bool_array(save.get_value("campaign", "completed", completed), completed)
	unlocked = _bool_array(save.get_value("campaign", "unlocked", unlocked), unlocked)
	var saved_reports: Variant = save.get_value("campaign", "reports", {})
	if saved_reports is Dictionary:
		reports.clear()
		for key in saved_reports:
			var report_id := int(key)
			var report_value: Variant = saved_reports[key]
			if report_id >= 0 and report_id < MISSION_METADATA.size() and report_value is Dictionary:
				reports[report_id] = report_value
	for i in range(unlocked.size()):
		if completed[i]:
			unlocked[i] = true
	if unlocked.size() > 0:
		unlocked[0] = true

func _save_campaign() -> void:
	var save := ConfigFile.new()
	save.set_value("campaign", "version", SAVE_VERSION)
	save.set_value("campaign", "mission_id", mission_id)
	save.set_value("campaign", "completed", completed)
	save.set_value("campaign", "unlocked", unlocked)
	save.set_value("campaign", "reports", reports)
	var temp_path := SAVE_PATH + ".tmp"
	var result := save.save(temp_path)
	if result == OK:
		if FileAccess.file_exists(SAVE_PATH):
			DirAccess.remove_absolute(SAVE_PATH)
		result = DirAccess.rename_absolute(temp_path, SAVE_PATH)
	if result != OK:
		push_error("Unable to save campaign: %s" % error_string(result))

func _bool_array(value: Variant, fallback: Array[bool]) -> Array[bool]:
	if not value is Array or value.size() != fallback.size():
		return fallback.duplicate()
	var result: Array[bool] = []
	for item in value:
		result.append(bool(item))
	return result

func get_campaign_summary() -> Dictionary:
	var total_hazards := 0
	var total_residents := 0
	var total_score := 0
	var missions_cleared := 0
	
	for i in range(3):
		if reports.has(i):
			var rep: Dictionary = reports[i]
			if rep.get("passed", false):
				missions_cleared += 1
			total_hazards += rep.get("hazards", 0)
			total_residents += rep.get("residents", 0)
			total_score += rep.get("score", 0)
			
	var grade := "INCOMPLETE"
	if missions_cleared == 3:
		if total_score >= 2700:
			grade = "S — MASTER EMERGENCY COORDINATOR (NDMA COMMENDED)"
		elif total_score >= 2100:
			grade = "A — CERTIFIED DISASTER RESPONDER"
		elif total_score >= 1500:
			grade = "B — QUALIFIED COMMUNITY VOLUNTEER"
		else:
			grade = "C — BASIC AWARENESS CERTIFIED"
			
	return {
		"missions_cleared": missions_cleared,
		"total_hazards": total_hazards,
		"total_residents": total_residents,
		"total_score": total_score,
		"grade": grade,
		"all_cleared": (missions_cleared == 3)
	}
