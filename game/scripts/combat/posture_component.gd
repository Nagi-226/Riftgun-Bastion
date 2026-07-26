extends Node
class_name PostureComponent

signal posture_changed(current: float, maximum: float)
signal broken
signal break_recovered

@export var posture_data: PostureData

var current_posture: float:
	get:
		return _current_posture

var max_posture: float:
	get:
		return _max_posture

var is_broken: bool:
	get:
		return _is_broken

var break_time_remaining: float:
	get:
		return _break_time_remaining

var _current_posture: float = 0.0
var _max_posture: float = 0.0
var _is_broken: bool = false
var _break_time_remaining: float = 0.0
var _break_duration_sec: float = 0.0
var _break_exit_refill_ratio: float = 0.0
var _regen_delay_sec: float = 0.0
var _regen_rate_per_sec: float = 0.0
var _regen_delay_remaining: float = 0.0

func _ready() -> void:
	if posture_data == null:
		push_error("PostureComponent requires posture_data")
		return
	_max_posture = maxf(posture_data.posture_max, 0.0)
	_current_posture = _max_posture
	_break_duration_sec = maxf(posture_data.break_duration_sec, 0.0)
	_break_exit_refill_ratio = clampf(posture_data.break_exit_refill_ratio, 0.0, 1.0)
	_regen_delay_sec = maxf(posture_data.regen_delay_sec, 0.0)
	_regen_rate_per_sec = maxf(posture_data.regen_rate_per_sec, 0.0)
	set_physics_process(false)
	posture_changed.emit(_current_posture, _max_posture)

func apply_posture_damage(amount: float) -> bool:
	if amount <= 0.0 or _is_broken:
		return false
	_current_posture = maxf(_current_posture - amount, 0.0)
	_regen_delay_remaining = _regen_delay_sec
	set_physics_process(true)
	posture_changed.emit(_current_posture, _max_posture)
	if _current_posture <= 0.0:
		_is_broken = true
		_break_time_remaining = _break_duration_sec
		broken.emit()
	return true

func _physics_process(delta: float) -> void:
	if _is_broken:
		_break_time_remaining = maxf(_break_time_remaining - delta, 0.0)
		if _break_time_remaining <= 0.0:
			_is_broken = false
			_current_posture = _break_exit_refill_ratio * _max_posture
			posture_changed.emit(_current_posture, _max_posture)
			break_recovered.emit()
		return

	if _current_posture >= _max_posture:
		set_physics_process(false)
		return
	if _regen_delay_remaining > 0.0:
		_regen_delay_remaining = maxf(_regen_delay_remaining - delta, 0.0)
		if _regen_delay_remaining > 0.0:
			return

	var previous_posture := _current_posture
	_current_posture = minf(_current_posture + _regen_rate_per_sec * delta, _max_posture)
	if not is_equal_approx(_current_posture, previous_posture):
		posture_changed.emit(_current_posture, _max_posture)
	if _current_posture >= _max_posture:
		set_physics_process(false)
