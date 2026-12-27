extends CanvasLayer
class_name RadioComms

var _panel: Panel
var _label: Label
var _timer: Timer
var _queue: Array[String] = []
var _typing := false

func _ready() -> void:
	layer = 80
	process_mode = Node.PROCESS_MODE_ALWAYS
	_panel = Panel.new()
	_panel.position = Vector2(28, 620)
	_panel.size = Vector2(700, 68)
	_panel.visible = false
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.02, 0.08, 0.12, 0.94)
	style.border_color = Color("#4EA8DE")
	style.set_border_width_all(1)
	style.border_width_left = 4
	style.set_corner_radius_all(5)
	_panel.add_theme_stylebox_override("panel", style)
	add_child(_panel)
	_label = Label.new()
	_label.position = Vector2(16, 10)
	_label.size = Vector2(660, 48)
	_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_label.add_theme_font_size_override("font_size", 13)
	_label.add_theme_color_override("font_color", Color("#D9F0FF"))
	_panel.add_child(_label)
	_timer = Timer.new()
	_timer.one_shot = true
	_timer.timeout.connect(_hide_current)
	add_child(_timer)

func transmit(message: String) -> void:
	_queue.append(message)
	if not _typing:
		_show_next()

func _show_next() -> void:
	if _queue.is_empty():
		_typing = false
		return
	_typing = true
	_panel.visible = true
	_label.text = "◉ DISPATCH / LIVE CHANNEL\n" + _queue.pop_front()
	_timer.start(5.0)

func _hide_current() -> void:
	_panel.visible = false
	_typing = false
	_show_next()
