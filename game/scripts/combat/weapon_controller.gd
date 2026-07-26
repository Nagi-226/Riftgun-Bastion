extends Node2D
class_name WeaponController

signal ammo_changed(current: int, maximum: int)
signal weapon_fired(weapon_id: StringName)
signal weapon_changed(data: WeaponData)

@export var weapon_data: WeaponData = preload("res://data/weapons/pulse_pistol.tres")
@export var secondary_weapon_data: WeaponData = preload("res://data/weapons/scatter_breach.tres")
@export var projectile_scene: PackedScene = preload("res://scenes/weapons/PulseProjectile.tscn")
@export var projectile_container: Node

var current_ammo: int = 0

var is_reloading: bool:
	get:
		return _reload_remaining > 0.0

var _fire_cooldown: float = 0.0
var _reload_remaining: float = 0.0
var _player: PlayerController
var _weapon_index: int = 0
var _weapon_loadout: Array[WeaponData] = []
var _ammo_by_weapon: Dictionary[StringName, int] = {}

func _ready() -> void:
	_player = get_parent() as PlayerController
	_weapon_loadout.append(weapon_data)
	if secondary_weapon_data != null:
		_weapon_loadout.append(secondary_weapon_data)
	for data in _weapon_loadout:
		_ammo_by_weapon[data.weapon_id] = data.max_ammo
	current_ammo = weapon_data.max_ammo
	ammo_changed.emit(current_ammo, weapon_data.max_ammo)

func _physics_process(delta: float) -> void:
	_fire_cooldown = maxf(_fire_cooldown - delta, 0.0)
	if _reload_remaining > 0.0:
		_reload_remaining = maxf(_reload_remaining - delta, 0.0)
		if _reload_remaining <= 0.0:
			reload_to_full()
	if Input.is_action_just_pressed(&"switch_weapon"):
		switch_weapon()
	if Input.is_action_pressed(&"shoot"):
		try_fire()

func try_fire() -> bool:
	if _fire_cooldown > 0.0 or is_reloading:
		return false
	if current_ammo < weapon_data.ammo_per_shot:
		_start_reload_if_available()
		return false
	if projectile_scene == null or _player == null:
		return false

	current_ammo -= weapon_data.ammo_per_shot
	_ammo_by_weapon[weapon_data.weapon_id] = current_ammo
	_fire_cooldown = weapon_data.fire_interval
	_spawn_projectiles()
	ammo_changed.emit(current_ammo, weapon_data.max_ammo)
	weapon_fired.emit(weapon_data.weapon_id)
	if current_ammo < weapon_data.ammo_per_shot:
		_start_reload_if_available()
	return true

func switch_weapon() -> bool:
	if _weapon_loadout.size() < 2 or is_reloading:
		return false
	_ammo_by_weapon[weapon_data.weapon_id] = current_ammo
	_weapon_index = (_weapon_index + 1) % _weapon_loadout.size()
	weapon_data = _weapon_loadout[_weapon_index]
	current_ammo = _ammo_by_weapon[weapon_data.weapon_id]
	weapon_changed.emit(weapon_data)
	ammo_changed.emit(current_ammo, weapon_data.max_ammo)
	return true

func reload_to_full() -> void:
	current_ammo = weapon_data.max_ammo
	_ammo_by_weapon[weapon_data.weapon_id] = current_ammo
	ammo_changed.emit(current_ammo, weapon_data.max_ammo)

func add_ammo(amount: int) -> int:
	if amount <= 0:
		return 0
	var previous_ammo := current_ammo
	current_ammo = mini(current_ammo + amount, weapon_data.max_ammo)
	_ammo_by_weapon[weapon_data.weapon_id] = current_ammo
	var added := current_ammo - previous_ammo
	if added > 0:
		ammo_changed.emit(current_ammo, weapon_data.max_ammo)
	return added

func _start_reload_if_available() -> void:
	if weapon_data.reload_duration > 0.0:
		_reload_remaining = weapon_data.reload_duration

func _spawn_projectiles() -> void:
	var facing := _player.facing_direction
	var base_direction := Vector2(facing, 0.0)
	var muzzle_offset := weapon_data.muzzle_offset
	muzzle_offset.x *= facing
	var count := maxi(weapon_data.pellet_count, 1)
	for pellet_index in count:
		var angle := 0.0
		if count > 1:
			var ratio := float(pellet_index) / float(count - 1)
			angle = deg_to_rad(lerpf(-weapon_data.spread_cone_deg * 0.5, weapon_data.spread_cone_deg * 0.5, ratio))
		var projectile := projectile_scene.instantiate() as Projectile
		projectile.global_position = _player.global_position + muzzle_offset
		projectile.configure(weapon_data, base_direction.rotated(angle * facing))
		_projectile_container().add_child(projectile)

func _projectile_container() -> Node:
	if projectile_container != null:
		return projectile_container
	var scene := get_tree().current_scene
	return scene if scene != null else get_parent()
