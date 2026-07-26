extends CharacterBody2D
class_name PlayerController

const DEFAULT_INPUTS := {
	&"move_left": [KEY_A, KEY_LEFT],
	&"move_right": [KEY_D, KEY_RIGHT],
	&"move_down": [KEY_S, KEY_DOWN],
	&"jump": [KEY_SPACE, KEY_W, KEY_UP],
	&"dash": [KEY_SHIFT],
	&"shoot": [MOUSE_BUTTON_LEFT, KEY_J],
	&"execute": [KEY_E],
	&"melee_interrupt": [KEY_F],
	&"switch_weapon": [KEY_Q],
}

@export var movement_data: Resource = preload("res://data/player/movement.tres")
@export var one_way_collision_layer: int = 2
@export var drop_through_duration: float = 0.18

@onready var visual: Polygon2D = $Visual
@onready var health_component: HealthComponent = $HealthComponent

var facing_direction: float = 1.0
var _coyote_remaining: float = 0.0
var _jump_buffer_remaining: float = 0.0
var _dash_remaining: float = 0.0
var _dash_cooldown_remaining: float = 0.0
var _dash_iframe_remaining: float = 0.0
var _drop_through_remaining: float = 0.0
var _air_jumps_remaining: int = 0
var _health_invulnerability_state: bool = false

func _ready() -> void:
	_ensure_default_input_actions()
	_air_jumps_remaining = movement_data.air_jump_count
	set_collision_mask_value(one_way_collision_layer, true)

func _physics_process(delta: float) -> void:
	_update_timers(delta)
	_update_drop_through_collision()
	_refresh_ground_state()
	_capture_drop_through_input()
	_capture_jump_input()
	_capture_dash_input()
	_sync_health_invulnerability()
	if _dash_remaining > 0.0:
		_apply_dash(delta)
		move_and_slide()
		_update_debug_visual()
		return
	_apply_horizontal_movement(delta)
	_apply_gravity(delta)
	_consume_buffered_jump()
	move_and_slide()
	_update_debug_visual()

func _update_timers(delta: float) -> void:
	_coyote_remaining = maxf(_coyote_remaining - delta, 0.0)
	_jump_buffer_remaining = maxf(_jump_buffer_remaining - delta, 0.0)
	_dash_remaining = maxf(_dash_remaining - delta, 0.0)
	_dash_cooldown_remaining = maxf(_dash_cooldown_remaining - delta, 0.0)
	_dash_iframe_remaining = maxf(_dash_iframe_remaining - delta, 0.0)
	_drop_through_remaining = maxf(_drop_through_remaining - delta, 0.0)

func _update_drop_through_collision() -> void:
	set_collision_mask_value(one_way_collision_layer, _drop_through_remaining <= 0.0)

func _refresh_ground_state() -> void:
	if is_on_floor():
		_coyote_remaining = movement_data.coyote_time_seconds()
		_air_jumps_remaining = movement_data.air_jump_count

func _capture_drop_through_input() -> void:
	if is_on_floor() and Input.is_action_pressed(&"move_down") and Input.is_action_just_pressed(&"jump"):
		_drop_through_remaining = drop_through_duration
		global_position.y += 2.0
		_jump_buffer_remaining = 0.0

func _capture_jump_input() -> void:
	if _drop_through_remaining > 0.0:
		return
	if Input.is_action_just_pressed(&"jump"):
		_jump_buffer_remaining = movement_data.jump_buffer_seconds()

func _capture_dash_input() -> void:
	if _dash_cooldown_remaining > 0.0:
		return
	if Input.is_action_just_pressed(&"dash"):
		var input_direction := Input.get_axis(&"move_left", &"move_right")
		var dash_direction := facing_direction if is_zero_approx(input_direction) else signf(input_direction)
		facing_direction = dash_direction
		_dash_remaining = movement_data.dash_duration
		_dash_cooldown_remaining = movement_data.dash_cooldown
		_dash_iframe_remaining = movement_data.dash_iframe_duration
		_jump_buffer_remaining = 0.0
		velocity = Vector2(dash_direction * movement_data.dash_speed, 0.0)

func _apply_horizontal_movement(delta: float) -> void:
	var direction := Input.get_axis(&"move_left", &"move_right")
	if not is_zero_approx(direction):
		facing_direction = signf(direction)
		var acceleration: float = movement_data.run_acceleration if is_on_floor() else movement_data.air_acceleration
		velocity.x = move_toward(velocity.x, direction * movement_data.run_max_speed, acceleration * delta)
	else:
		var friction: float = movement_data.ground_friction if is_on_floor() else movement_data.air_friction
		velocity.x = move_toward(velocity.x, 0.0, friction * delta)

func _apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity.y = minf(velocity.y + movement_data.gravity * delta, movement_data.max_fall_speed)
	elif velocity.y > 0.0:
		velocity.y = 0.0

func _apply_dash(_delta: float) -> void:
	velocity.x = facing_direction * movement_data.dash_speed
	velocity.y = 0.0

func _consume_buffered_jump() -> void:
	if _jump_buffer_remaining <= 0.0:
		return

	if is_on_floor() or _coyote_remaining > 0.0:
		velocity.y = movement_data.jump_velocity
		_coyote_remaining = 0.0
		_jump_buffer_remaining = 0.0
		return

	if _air_jumps_remaining > 0:
		velocity.y = movement_data.double_jump_velocity
		_air_jumps_remaining -= 1
		_jump_buffer_remaining = 0.0

func is_dash_invulnerable() -> bool:
	return _dash_iframe_remaining > 0.0

func _sync_health_invulnerability() -> void:
	var dash_invulnerable := is_dash_invulnerable()
	if dash_invulnerable == _health_invulnerability_state:
		return
	_health_invulnerability_state = dash_invulnerable
	health_component.set_invulnerable(dash_invulnerable)

func _update_debug_visual() -> void:
	if visual == null:
		return
	visual.scale.x = facing_direction
	if _dash_remaining > 0.0:
		visual.color = Color(1.0, 1.0, 1.0, 1.0)
	elif is_on_floor():
		visual.color = Color(0.10, 0.86, 1.0, 1.0)
	else:
		visual.color = Color(1.0, 0.66, 0.16, 1.0)

func _ensure_default_input_actions() -> void:
	for action in DEFAULT_INPUTS:
		if not InputMap.has_action(action):
			InputMap.add_action(action)
		for input_code in DEFAULT_INPUTS[action]:
			if _action_has_code(action, input_code):
				continue
			if input_code == MOUSE_BUTTON_LEFT:
				var mouse_event := InputEventMouseButton.new()
				mouse_event.button_index = MOUSE_BUTTON_LEFT
				InputMap.action_add_event(action, mouse_event)
			else:
				var key_event := InputEventKey.new()
				key_event.physical_keycode = input_code
				InputMap.action_add_event(action, key_event)

func _action_has_code(action: StringName, input_code: int) -> bool:
	for event in InputMap.action_get_events(action):
		if event is InputEventKey and event.physical_keycode == input_code:
			return true
		if event is InputEventMouseButton and event.button_index == input_code:
			return true
	return false
