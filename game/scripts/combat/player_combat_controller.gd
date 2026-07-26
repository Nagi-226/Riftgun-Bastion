extends Node
class_name PlayerCombatController

@export var combat_data: PlayerCombatData

@onready var _player: PlayerController = get_parent() as PlayerController
@onready var _weapon_controller: WeaponController = _find_weapon_controller()

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed(&"execute"):
		var execution_target := _nearest_enemy(combat_data.execution_range)
		if execution_target != null:
			try_execute(execution_target)
	if Input.is_action_just_pressed(&"melee_interrupt"):
		var melee_target := _nearest_enemy(combat_data.melee_range)
		if melee_target != null:
			try_melee_interrupt(melee_target)

func try_execute(target: Node2D) -> bool:
	if target == null or not _is_in_range(target, combat_data.execution_range):
		return false
	var posture_component := CombatComponentFinder.find_posture_component(target)
	var health_component := CombatComponentFinder.find_health_component(target)
	if posture_component == null or health_component == null or not posture_component.is_broken:
		return false
	if not health_component.apply_damage(health_component.current_hp):
		return false
	_weapon_controller.add_ammo(combat_data.execution_ammo_reward)
	return true

func try_melee_interrupt(target: Node2D) -> bool:
	if target == null or not _is_in_range(target, combat_data.melee_range):
		return false
	var posture_component := CombatComponentFinder.find_posture_component(target)
	if posture_component == null or not posture_component.apply_posture_damage(combat_data.melee_posture_damage):
		return false
	if combat_data.melee_health_damage > 0.0:
		var health_component := CombatComponentFinder.find_health_component(target)
		if health_component != null:
			health_component.apply_damage(combat_data.melee_health_damage)
	return true

func _nearest_enemy(maximum_range: float) -> Node2D:
	var nearest: Node2D
	var nearest_distance := maximum_range
	for node in get_tree().get_nodes_in_group(&"enemy"):
		var target := node as Node2D
		if target == null:
			continue
		var distance := _player.global_position.distance_to(target.global_position)
		if distance <= nearest_distance:
			nearest = target
			nearest_distance = distance
	return nearest

func _is_in_range(target: Node2D, maximum_range: float) -> bool:
	return _player.global_position.distance_to(target.global_position) <= maximum_range

func _find_weapon_controller() -> WeaponController:
	for child in get_parent().get_children():
		if child is WeaponController:
			return child as WeaponController
	return null
