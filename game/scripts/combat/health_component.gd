extends Node
class_name HealthComponent

signal health_changed(current: float, maximum: float)
signal died

@export var health_data: HealthData

var current_hp: float:
	get:
		return _current_hp

var max_hp: float:
	get:
		return _max_hp

var is_invulnerable: bool:
	get:
		return _is_invulnerable

var _current_hp: float = 0.0
var _max_hp: float = 0.0
var _is_invulnerable: bool = false
var _is_dead: bool = false

func _ready() -> void:
	if health_data == null:
		push_error("HealthComponent requires health_data")
		return
	_max_hp = maxf(health_data.max_hp, 0.0)
	_current_hp = clampf(health_data.starting_hp, 0.0, _max_hp)
	_is_dead = _current_hp <= 0.0
	health_changed.emit(_current_hp, _max_hp)

func apply_damage(amount: float) -> bool:
	if amount <= 0.0 or _is_dead or _is_invulnerable:
		return false
	_current_hp = maxf(_current_hp - amount, 0.0)
	health_changed.emit(_current_hp, _max_hp)
	if _current_hp <= 0.0:
		_is_dead = true
		died.emit()
	return true

func set_invulnerable(value: bool) -> void:
	_is_invulnerable = value
