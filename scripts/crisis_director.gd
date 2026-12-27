extends Node
class_name CrisisDirector

signal escalation_changed(value: float, label: String)
signal emergency_event(message: String, color: Color)

var mission_id := 0
var elapsed := 0.0
var escalation := 0.0
var active := false
var _next_event := 0
var _event_times := [90.0, 210.0, 360.0, 480.0]

func setup(id: int) -> void:
	mission_id = id

func activate() -> void:
	active = true

func _process(delta: float) -> void:
	if not active or get_tree().paused:
		return
	elapsed += delta
	var time_pressure := clampf(elapsed / 600.0, 0.0, 1.0)
	escalation = clampf(time_pressure * 72.0 + float(_next_event) * 6.0, 0.0, 100.0)
	escalation_changed.emit(escalation, _severity_label(escalation))
	if _next_event < _event_times.size() and elapsed >= _event_times[_next_event]:
		_emit_event(_next_event)
		_next_event += 1

func add_pressure(amount: float) -> void:
	escalation = clampf(escalation + amount, 0.0, 100.0)
	escalation_changed.emit(escalation, _severity_label(escalation))

func _severity_label(value: float) -> String:
	if value >= 82.0:
		return "CRITICAL"
	if value >= 55.0:
		return "SEVERE"
	if value >= 28.0:
		return "ELEVATED"
	return "CONTAINED"

func _emit_event(index: int) -> void:
	var message := "INCIDENT UPDATE"
	match mission_id:
		0:
			message = ["AFTERSHOCK DETECTED — RECHECK STRUCTURES", "POWER GRID FAILURE — AVOID DARK ROUTES", "SECONDARY COLLAPSE RISK — EVACUATION WINDOW SHRINKING", "FINAL RESPONSE WINDOW — MOVE TO OPEN GROUND"][index]
		1:
			message = ["WATER LEVEL RISING — LOW ROAD ACCESS LOST", "LIVE WIRE ZONE EXPANDING — KEEP CLEAR", "SHELTER CAPACITY ALERT — PRIORITIZE VULNERABLE RESIDENTS", "FLASH FLOOD PEAK — FINAL EVACUATION WINDOW"][index]
		2:
			message = ["SMOKE LAYER DESCENDING — STAY LOW", "FIRE DOOR FAILURE — STAIRWELL ROUTE AT RISK", "HEAT FRONT ADVANCING — DO NOT RE-ENTER", "FINAL EVACUATION WINDOW — CLEAR THE ASSEMBLY ZONE"][index]
	emergency_event.emit(message, Color("#FF5252") if index >= 2 else Color("#F4B860"))
