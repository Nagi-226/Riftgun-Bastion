extends SceneTree

const PLAYER_SCENE: PackedScene = preload("res://scenes/player/Player.tscn")
const MAIN_SCENE: PackedScene = preload("res://scenes/rooms/Main.tscn")
const PROJECTILE_SCENE: PackedScene = preload("res://scenes/weapons/PulseProjectile.tscn")
const TEST_DUMMY_SCENE: PackedScene = preload("res://scenes/enemies/TestDummy.tscn")
const TEST_DUMMY_HEALTH: HealthData = preload("res://data/enemies/test_dummy_health.tres")
const PULSE_PISTOL: WeaponData = preload("res://data/weapons/pulse_pistol.tres")

var _failures: Array[String] = []

func _initialize() -> void:
	_run.call_deferred()

func _run() -> void:
	await process_frame
	await _test_health_component_contract()
	await _test_player_projectile_ignores_player()
	await _test_projectile_damages_and_kills_dummy()
	await _test_movement_regressions()

	if _failures.is_empty():
		print("v0.0.05 health damage test: PASS")
		quit(0)
		return

	for failure in _failures:
		push_error(failure)
	quit(1)

func _test_health_component_contract() -> void:
	var health := HealthComponent.new()
	health.health_data = TEST_DUMMY_HEALTH
	var health_changes: Array[Vector2] = []
	var death_events: Array[bool] = []
	health.health_changed.connect(func(current: float, maximum: float) -> void:
		health_changes.append(Vector2(current, maximum))
	)
	health.died.connect(func() -> void:
		death_events.append(true)
	)
	root.add_child(health)
	await process_frame

	_expect(is_equal_approx(health.max_hp, 36.0), "Health max_hp must come from test_dummy_health.tres")
	_expect(is_equal_approx(health.current_hp, 36.0), "Health starting HP must come from test_dummy_health.tres")
	_expect(health_changes == [Vector2(36.0, 36.0)], "HealthComponent must emit its initial HP state")
	health.set_invulnerable(true)
	_expect(health.is_invulnerable, "HealthComponent must expose its invulnerability state")
	_expect(not health.apply_damage(12.0), "Invulnerable health must reject damage")
	_expect(is_equal_approx(health.current_hp, 36.0), "Invulnerable health must preserve current HP")
	health.set_invulnerable(false)
	_expect(health.apply_damage(36.0), "Vulnerable health must accept damage")
	await process_frame
	_expect(health_changes == [Vector2(36.0, 36.0), Vector2(0.0, 36.0)], "HealthComponent must emit HP changes")
	_expect(death_events.size() == 1, "HealthComponent must emit died exactly once")
	_expect(is_instance_valid(health), "HealthComponent must not free itself on death")
	health.queue_free()
	await process_frame

func _test_player_projectile_ignores_player() -> void:
	var player := PLAYER_SCENE.instantiate() as CharacterBody2D
	player.position = Vector2.ZERO
	player.set_physics_process(false)
	root.add_child(player)
	var floor_sensor := player.get_node(^"FloorSensor") as Area2D
	_expect(player.collision_layer == 4, "Player body must use the named Player layer")
	_expect(player.get_collision_mask_value(2), "Player must preserve the OneWayPlatform collision mask")
	_expect(floor_sensor.collision_layer == 4, "Player FloorSensor must not remain on the World layer")

	var projectile := _spawn_projectile(Vector2(-100.0, -32.0))
	await _wait_physics_frames(12)
	_expect(is_instance_valid(projectile), "Player projectile must pass through the player body and sensors")

	if is_instance_valid(projectile):
		projectile.queue_free()
	player.queue_free()
	await process_frame

func _test_projectile_damages_and_kills_dummy() -> void:
	var dummy := TEST_DUMMY_SCENE.instantiate() as StaticBody2D
	dummy.position = Vector2.ZERO
	root.add_child(dummy)
	var health: HealthComponent = dummy.get_node(^"HealthComponent") as HealthComponent
	await process_frame

	for expected_hp in [24.0, 12.0]:
		_spawn_projectile(Vector2(-100.0, -32.0))
		await _wait_physics_frames(12)
		_expect(is_equal_approx(health.current_hp, expected_hp), "Projectile damage must come from pulse_pistol.tres")

	_spawn_projectile(Vector2(-100.0, -32.0))
	await _wait_physics_frames(12)
	_expect(not is_instance_valid(dummy), "Dummy owner must free itself after HealthComponent emits died")

func _test_movement_regressions() -> void:
	var main := MAIN_SCENE.instantiate() as Node2D
	root.add_child(main)
	var player := main.get_node(^"Player") as PlayerController
	await _wait_physics_frames(45)
	_expect(player.is_on_floor(), "Player must still land on solid world geometry")

	var start_x := player.position.x
	Input.action_press(&"move_right")
	await _wait_physics_frames(6)
	Input.action_release(&"move_right")
	_expect(player.position.x > start_x, "Player horizontal movement must remain functional")

	Input.action_press(&"jump")
	await _wait_physics_frames(2)
	Input.action_release(&"jump")
	_expect(player.velocity.y < 0.0, "Player jump must remain functional")
	await _wait_physics_frames(3)
	var velocity_before_double_jump := player.velocity.y
	Input.action_press(&"jump")
	await _wait_physics_frames(2)
	Input.action_release(&"jump")
	_expect(player.velocity.y < velocity_before_double_jump, "Player double jump must remain functional")

	Input.action_press(&"move_right")
	Input.action_press(&"dash")
	await _wait_physics_frames(2)
	Input.action_release(&"dash")
	Input.action_release(&"move_right")
	_expect(player.is_dash_invulnerable(), "Player dash and its existing iframe state must remain functional")

	await _wait_physics_frames(12)
	player.position = Vector2(260.0, 450.0)
	player.velocity = Vector2.ZERO
	await _wait_physics_frames(60)
	_expect(player.is_on_floor(), "Player must still land on the one-way platform")
	var position_before_drop := player.position.y
	Input.action_press(&"move_down")
	Input.action_press(&"jump")
	await _wait_physics_frames(3)
	Input.action_release(&"jump")
	Input.action_release(&"move_down")
	_expect(not player.get_collision_mask_value(2), "Drop-through must still disable the OneWayPlatform mask")
	_expect(player.position.y > position_before_drop, "Drop-through must still nudge the player below the platform")
	await _wait_physics_frames(15)
	_expect(player.get_collision_mask_value(2), "Drop-through must restore the OneWayPlatform mask")

	main.queue_free()
	await process_frame

func _spawn_projectile(spawn_position: Vector2) -> Projectile:
	var projectile := PROJECTILE_SCENE.instantiate() as Projectile
	projectile.position = spawn_position
	projectile.configure(PULSE_PISTOL, Vector2.RIGHT)
	root.add_child(projectile)
	return projectile

func _wait_physics_frames(frame_count: int) -> void:
	for _frame in frame_count:
		await physics_frame

func _expect(condition: bool, message: String) -> void:
	if not condition:
		_failures.append(message)
