extends CanvasLayer
class_name MobileControls

signal move_changed(direction: Vector2)
signal interact_pressed

var _joystick_origin := Vector2(92, 610)
var _joystick_radius := 58.0
var _stick := Vector2.ZERO
var _base: Control
var _thumb: Control

func _ready() -> void:
	layer = 90
	process_mode = Node.PROCESS_MODE_ALWAYS
	_build_controls()
	get_viewport().size_changed.connect(_layout_controls)
	_layout_controls()
	visible = OS.has_feature("mobile") or DisplayServer.is_touchscreen_available()

func _build_controls() -> void:
	_base = Control.new()
	_base.position = _joystick_origin - Vector2(_joystick_radius, _joystick_radius)
	_base.size = Vector2(_joystick_radius * 2.0, _joystick_radius * 2.0)
	_base.mouse_filter = Control.MOUSE_FILTER_STOP
	_base.gui_input.connect(_on_joystick_input)
	add_child(_base)
	_base.draw.connect(_draw_joystick.bind(_base))

	_thumb = Control.new()
	_thumb.position = Vector2.ZERO
	_thumb.size = Vector2(30, 30)
	_thumb.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_base.add_child(_thumb)
	_thumb.draw.connect(_draw_thumb.bind(_thumb))
	_update_thumb()

	var interact := Button.new()
	interact.text = "INTERACT"
	interact.position = Vector2(1080, 590)
	interact.size = Vector2(160, 60)
	interact.add_theme_font_size_override("font_size", 15)
	interact.pressed.connect(func(): interact_pressed.emit())
	interact.name = "MobileInteractButton"
	add_child(interact)
	_layout_controls()

func _layout_controls() -> void:
	if not is_instance_valid(_base):
		return
	var viewport_size := get_viewport().get_visible_rect().size
	var safe_margin := 28.0
	_base.position = Vector2(safe_margin, viewport_size.y - safe_margin - _joystick_radius * 2.0)
	var interact := get_node_or_null("MobileInteractButton") as Button
	if is_instance_valid(interact):
		interact.position = Vector2(viewport_size.x - safe_margin - interact.size.x, viewport_size.y - safe_margin - interact.size.y)

func _on_joystick_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if not event.pressed:
			_stick = Vector2.ZERO
			_update_thumb()
			move_changed.emit(_stick)
		return
	if event is InputEventScreenDrag or event is InputEventScreenTouch:
		var local_position: Vector2 = Vector2(event.position) - _base.global_position - _base.size * 0.5
		_stick = local_position.limit_length(_joystick_radius) / _joystick_radius
		_update_thumb()
		move_changed.emit(_stick)

func _update_thumb() -> void:
	if is_instance_valid(_thumb):
		_thumb.position = _base.size * 0.5 + _stick * _joystick_radius - _thumb.size * 0.5
		_thumb.queue_redraw()
	if is_instance_valid(_base):
		_base.queue_redraw()

func _draw_joystick(node: Control) -> void:
	node.draw_circle(node.size * 0.5, _joystick_radius, Color(0.04, 0.10, 0.14, 0.68))
	node.draw_arc(node.size * 0.5, _joystick_radius, 0.0, TAU, 48, Color("#D7AA57"), 2.0)

func _draw_thumb(node: Control) -> void:
	node.draw_circle(node.size * 0.5, node.size.x * 0.5, Color(0.84, 0.67, 0.34, 0.9))
