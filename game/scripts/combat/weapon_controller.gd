extends Node2D
class_name WeaponController

signal ammo_changed(current: int, maximum: int)
signal weapon_fired(weapon_id: StringName)

@export var weapon_data: Resource = preload("res://data/weapons/pulse_pistol.tres")
@export var projectile_scene: PackedScene = preload("res://scenes/weapons/PulseProjectile.tscn")
@export var projectile_container_path: NodePath

var current_ammo: int = 0
var _fire_cooldown: float = 0.0
var _player: CharacterBody2D

func _ready() -> void:
	_player = get_parent() as CharacterBody2D
	current_ammo = weapon_data.max_ammo
	ammo_changed.emit(current_ammo, weapon_data.max_ammo)

func _physics_process(delta: float) -> void:
	_fire_cooldown = maxf(_fire_cooldown - delta, 0.0)
	if Input.is_action_pressed(&"shoot"):
		try_fire()

func try_fire() -> bool:
	if _fire_cooldown > 0.0:
		return false
	if current_ammo < weapon_data.ammo_per_shot:
		return false
	if projectile_scene == null or _player == null:
		return false

	current_ammo -= weapon_data.ammo_per_shot
	_fire_cooldown = weapon_data.fire_interval
	_spawn_projectile()
	ammo_changed.emit(current_ammo, weapon_data.max_ammo)
	weapon_fired.emit(weapon_data.weapon_id)
	return true

func reload_to_full() -> void:
	current_ammo = weapon_data.max_ammo
	ammo_changed.emit(current_ammo, weapon_data.max_ammo)

func _spawn_projectile() -> void:
	var projectile: Node2D = projectile_scene.instantiate() as Node2D
	var facing := float(_player.get("facing_direction"))
	var direction := Vector2(facing, 0.0)
	var muzzle_offset: Vector2 = weapon_data.muzzle_offset
	muzzle_offset.x *= facing
	projectile.global_position = _player.global_position + muzzle_offset
	if projectile.has_method("configure"):
		projectile.call("configure", weapon_data, direction)
	_projectile_container().add_child(projectile)

func _projectile_container() -> Node:
	if not projectile_container_path.is_empty():
		var configured := get_node_or_null(projectile_container_path)
		if configured != null:
			return configured
	var scene := get_tree().current_scene
	return scene if scene != null else get_parent()
