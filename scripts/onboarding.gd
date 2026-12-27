extends CanvasLayer
class_name OnboardingOverlay

signal completed

func _ready() -> void:
	layer = 120
	process_mode = Node.PROCESS_MODE_ALWAYS
	_build()

func _build() -> void:
	var root := Control.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(root)
	var shade := ColorRect.new()
	shade.color = Color(0.01, 0.03, 0.06, 0.94)
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	root.add_child(shade)
	var card := Panel.new()
	card.position = Vector2(180, 72)
	card.size = Vector2(920, 575)
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#0C1B2A")
	style.border_color = Color("#F4B860")
	style.set_border_width_all(2)
	style.set_corner_radius_all(10)
	card.add_theme_stylebox_override("panel", style)
	root.add_child(card)
	var title := Label.new()
	title.text = "FIELD ORIENTATION // FIRST RESPONSE PROTOCOL"
	title.position = Vector2(36, 28)
	title.size = Vector2(850, 36)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 23)
	title.add_theme_color_override("font_color", Color("#F4B860"))
	card.add_child(title)
	var intro := Label.new()
	intro.text = "You are the first coordinator on scene. The district is unstable.\nEvery second matters, but correct procedure matters more."
	intro.position = Vector2(70, 85)
	intro.size = Vector2(780, 55)
	intro.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	intro.add_theme_font_size_override("font_size", 17)
	intro.add_theme_color_override("font_color", Color("#D4DEE3"))
	card.add_child(intro)
	var guide := Label.new()
	guide.text = "FIELD CONTROLS\n\n[WASD / ARROWS]   Move the responder\n[E] or INTERACT   Inspect hazards, collect supplies, assist civilians\n[TAB]              Tactical scan: reveal important field information\n[M]                Mute or restore emergency audio\n[ESC]              Pause, handbook, and accessibility settings\n\nMISSION RHYTHM\n1. Read the emergency directive.\n2. Choose the safest immediate action.\n3. Inspect hazards and stabilize civilians.\n4. Escort residents to the green safe-zone beacon.\n5. Review your after-action report and improve your next run."
	guide.position = Vector2(90, 165)
	guide.size = Vector2(740, 285)
	guide.add_theme_font_size_override("font_size", 15)
	guide.add_theme_color_override("font_color", Color("#CBD5E1"))
	card.add_child(guide)
	var button := Button.new()
	button.text = "ACKNOWLEDGE BRIEFING  [ENTER]"
	button.position = Vector2(280, 495)
	button.size = Vector2(360, 48)
	button.add_theme_font_size_override("font_size", 15)
	button.pressed.connect(_complete)
	card.add_child(button)
	button.grab_focus()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		_complete()
		get_viewport().set_input_as_handled()

func _complete() -> void:
	Campaign.onboarding_complete = true
	Campaign._save_settings()
	completed.emit()
	queue_free()
