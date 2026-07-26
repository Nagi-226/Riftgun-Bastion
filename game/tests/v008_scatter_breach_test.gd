extends SceneTree

const PLAYER_SCENE: PackedScene = preload("res://scenes/player/Player.tscn")
const MAIN_SCENE: PackedScene = preload("res://scenes/rooms/Main.tscn")
const PULSE_PISTOL: WeaponData = preload("res://data/weapons/pulse_pistol.tres")
const SCATTER_BREACH: WeaponData = preload("res://data/weapons/scatter_breach.tres")

var _failures: Array[String] = []

func _initialize() -> void:
	_run.call_deferred()

func _run() -> void:
	await process_frame
	await _test_scatter_breach_and_weapon_switching()
	await _test_debug_hud_follows_active_weapon()
	await _test_lowest_platform_is_reachable_from_floor()

	if _failures.is_empty():
		print("v0.0.08 scatter breach test: PASS")
		quit(0)
		return

	for failure in _failures:
		push_error(failure)
	quit(1)

func _test_scatter_breach_and_weapon_switching() -> void:
	_expect(SCATTER_BREACH.pellet_count > 1, "Scatter Breach pellet count must come from its .tres")
	_expect(SCATTER_BREACH.spread_cone_deg > 0.0, "Scatter Breach spread cone must come from its .tres")
	_expect(SCATTER_BREACH.posture_damage * SCATTER_BREACH.pellet_count > PULSE_PISTOL.posture_damage, "Scatter Breach volley must exceed Pulse Pistol posture damage")
	_expect(SCATTER_BREACH.reload_duration > 0.0, "Scatter Breach reload window must come from its .tres")

	var player := PLAYER_SCENE.instantiate() as PlayerController
	player.position = Vector2.ZERO
	root.add_child(player)
	var weapon: WeaponController = player.get_node(^"WeaponController") as WeaponController
	await process_frame
	_expect(weapon.weapon_data == PULSE_PISTOL, "Pulse Pistol must remain the starting weapon")
	_expect(weapon.current_ammo == PULSE_PISTOL.max_ammo, "Pulse Pistol must start with its own full magazine")

	_expect(weapon.try_fire(), "Pulse Pistol must fire")
	_expect(weapon.current_ammo == PULSE_PISTOL.max_ammo - PULSE_PISTOL.ammo_per_shot, "Pulse Pistol ammo must decrement independently")
	_expect(weapon.switch_weapon(), "Weapon switch must select Scatter Breach")
	_expect(weapon.weapon_data == SCATTER_BREACH, "Scatter Breach must become the active weapon")
	_expect(weapon.current_ammo == SCATTER_BREACH.max_ammo, "Scatter Breach must keep an independent magazine")
	_expect(not weapon.try_fire(), "Switching weapons must not bypass the previous weapon fire cooldown")

	await _wait_physics_frames(16)
	_free_projectiles(player)
	await process_frame
	_expect(weapon.try_fire(), "Scatter Breach must fire after the shared cooldown")
	var volley := _projectile_children(player)
	_expect(volley.size() == SCATTER_BREACH.pellet_count, "Scatter Breach must spawn its data-driven pellet count")
	var first_directions := _directions(volley)
	_expect(first_directions == _expected_scatter_directions(SCATTER_BREACH), "Scatter spread must be deterministic and evenly distributed")
	_expect(weapon.current_ammo == SCATTER_BREACH.max_ammo - SCATTER_BREACH.ammo_per_shot, "Scatter ammo must decrement from its own magazine")

	_expect(weapon.switch_weapon(), "Switching back to Pulse Pistol must succeed outside reload")
	_expect(weapon.current_ammo == PULSE_PISTOL.max_ammo - PULSE_PISTOL.ammo_per_shot, "Pulse Pistol ammo must be preserved across switches")
	_expect(weapon.switch_weapon(), "Switching to Scatter Breach again must succeed")
	_expect(weapon.current_ammo == SCATTER_BREACH.max_ammo - SCATTER_BREACH.ammo_per_shot, "Scatter ammo must be preserved across switches")

	await _wait_physics_frames(50)
	_expect(weapon.try_fire(), "Scatter Breach must fire its final shell")
	_expect(weapon.current_ammo == 0, "Scatter Breach magazine must become empty")
	_expect(weapon.is_reloading, "Empty Scatter Breach must enter its data-driven reload window")
	_expect(not weapon.switch_weapon(), "Weapon switching must not skip an active Scatter reload window")
	await _wait_physics_frames(75)
	_expect(not weapon.is_reloading, "Scatter reload window must finish")
	_expect(weapon.current_ammo == SCATTER_BREACH.max_ammo, "Scatter reload must use reload_to_full and restore its own magazine")

	_free_projectiles(player)
	player.queue_free()
	await process_frame

func _test_debug_hud_follows_active_weapon() -> void:
	var main := MAIN_SCENE.instantiate() as Node2D
	root.add_child(main)
	await process_frame
	var weapon: WeaponController = main.get_node(^"Player/WeaponController") as WeaponController
	var ammo_label: Label = main.get_node(^"DebugHUD/AmmoLabel") as Label
	_expect(ammo_label.text.contains(PULSE_PISTOL.display_name), "DEBUG HUD must identify the active Pulse Pistol")
	_expect(weapon.switch_weapon(), "HUD test must switch to Scatter Breach")
	_expect(ammo_label.text.contains(SCATTER_BREACH.display_name), "DEBUG HUD must identify Scatter Breach after switching")

	main.queue_free()
	await process_frame

func _test_lowest_platform_is_reachable_from_floor() -> void:
	var main := MAIN_SCENE.instantiate() as Node2D
	root.add_child(main)
	var player := main.get_node(^"Player") as PlayerController
	await _wait_physics_frames(45)
	player.position.x = 300.0
	await _wait_physics_frames(2)
	_expect(player.is_on_floor(), "Player must begin the platform reachability test on the room floor")

	Input.action_press(&"jump")
	await _wait_physics_frames(2)
	Input.action_release(&"jump")
	var landed_on_platform := false
	for frame_index in 90:
		await physics_frame
		if frame_index > 5 and player.is_on_floor() and player.position.y < 750.0:
			landed_on_platform = true
			break
	_expect(landed_on_platform, "A normal jump from the floor must reach the room's lowest platform")

	main.queue_free()
	await process_frame

func _projectile_children(player: Node) -> Array[Projectile]:
	var projectiles: Array[Projectile] = []
	for child in player.get_children():
		if child is Projectile:
			projectiles.append(child as Projectile)
	return projectiles

func _directions(projectiles: Array[Projectile]) -> Array[Vector2]:
	var directions: Array[Vector2] = []
	for projectile in projectiles:
		directions.append(projectile.direction)
	return directions

func _expected_scatter_directions(data: WeaponData) -> Array[Vector2]:
	var directions: Array[Vector2] = []
	for pellet_index in data.pellet_count:
		var ratio := float(pellet_index) / float(data.pellet_count - 1)
		var angle := deg_to_rad(lerpf(-data.spread_cone_deg * 0.5, data.spread_cone_deg * 0.5, ratio))
		directions.append(Vector2.RIGHT.rotated(angle))
	return directions

func _free_projectiles(player: Node) -> void:
	for projectile in _projectile_children(player):
		projectile.queue_free()

func _wait_physics_frames(frame_count: int) -> void:
	for _frame in frame_count:
		await physics_frame

func _expect(condition: bool, message: String) -> void:
	if not condition:
		_failures.append(message)
