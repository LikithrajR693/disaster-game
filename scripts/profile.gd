extends CanvasLayer
class_name ResponderProfile

signal closed

func _ready() -> void:
	layer = 100
	Campaign.modal_active = true
	_build()

func _build() -> void:
	var root := Control.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(root)
	var bg := ColorRect.new()
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	bg.color = Color(0.02, 0.04, 0.07, 0.94)
	root.add_child(bg)
	var panel := Panel.new()
	panel.position = Vector2(150, 45)
	panel.size = Vector2(980, 630)
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#0C1B2A")
	style.border_color = Color("#F4B860")
	style.set_border_width_all(2)
	style.set_corner_radius_all(10)
	panel.add_theme_stylebox_override("panel", style)
	root.add_child(panel)
	var title := Label.new()
	title.text = "RESPONDER PROFILE // FIELD RECORD"
	title.position = Vector2(30, 24)
	title.size = Vector2(920, 34)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 23)
	title.add_theme_color_override("font_color", Color("#F4B860"))
	panel.add_child(title)
	var summary := Campaign.get_campaign_summary()
	var stats := Label.new()
	stats.text = "MISSIONS CLEARED: %d / 3\nTOTAL SAFETY SCORE: %d\nFIELD GRADE: %s\nRESIDENTS EVACUATED: %d\nHAZARDS NEUTRALIZED: %d" % [summary.missions_cleared, summary.total_score, summary.grade, summary.total_residents, summary.total_hazards]
	stats.position = Vector2(55, 90)
	stats.size = Vector2(420, 150)
	stats.add_theme_font_size_override("font_size", 17)
	stats.add_theme_color_override("font_color", Color("#D4DEE3"))
	panel.add_child(stats)
	var history := Label.new()
	history.text = "MISSION HISTORY"
	history.position = Vector2(55, 260)
	history.add_theme_font_size_override("font_size", 16)
	history.add_theme_color_override("font_color", Color("#4EA8DE"))
	panel.add_child(history)
	var history_body := Label.new()
	var lines := ""
	for i in range(Campaign.MISSION_METADATA.size()):
		var report: Dictionary = Campaign.reports.get(i, {})
		lines += "%s  —  %s\n" % [Campaign.MISSION_METADATA[i]["title"], report.get("grade", "LOCKED / NOT COMPLETED")]
	history_body.text = lines
	history_body.position = Vector2(55, 292)
	history_body.size = Vector2(450, 120)
	history_body.add_theme_font_size_override("font_size", 14)
	history_body.add_theme_color_override("font_color", Color("#CBD5E1"))
	panel.add_child(history_body)
	var achievements := Label.new()
	achievements.text = "ACHIEVEMENTS"
	achievements.position = Vector2(530, 90)
	achievements.add_theme_font_size_override("font_size", 16)
	achievements.add_theme_color_override("font_color", Color("#4EA8DE"))
	panel.add_child(achievements)
	var achievement_body := Label.new()
	var unlocked: Dictionary = Achievements.unlocked
	var achievement_lines := ""
	for id in Achievements.DEFINITIONS:
		var mark := "UNLOCKED" if unlocked.has(id) else "LOCKED"
		achievement_lines += ("✓ " if unlocked.has(id) else "○ ") + str(Achievements.DEFINITIONS[id]) + "  /  " + mark + "\n"
	achievement_body.text = achievement_lines
	achievement_body.position = Vector2(530, 125)
	achievement_body.size = Vector2(400, 230)
	achievement_body.add_theme_font_size_override("font_size", 14)
	achievement_body.add_theme_color_override("font_color", Color("#D4DEE3"))
	panel.add_child(achievement_body)
	var close := Button.new()
	close.text = "RETURN TO COMMAND  [ESC]"
	close.position = Vector2(330, 550)
	close.size = Vector2(320, 46)
	close.pressed.connect(_close)
	panel.add_child(close)
	close.grab_focus()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		_close()

func _close() -> void:
	Campaign.modal_active = false
	closed.emit()
	queue_free()
