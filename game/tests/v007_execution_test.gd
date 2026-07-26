extends SceneTree

const PLAYER_SCENE: PackedScene = preload("res://scenes/player/Player.tscn")
const POSTURE_DUMMY_SCENE: PackedScene = preload("res://scenes/enemies/PostureDummy.tscn")
const DEBUG_DAMAGE_AREA_SCENE: PackedScene = preload("res://scenes/debug/DebugDamageArea.tscn")
const PLAYER_COMBAT_DATA: PlayerCombatData = preload("res://data/player/combat_actions.tres")

var _failures: Array[String] = []

func _initialize() -> void:
	_run.call_deferred()

func _run() -> void:
	await process_frame
	await _test_execution_contract()
	await _test_execution_window_closes_on_recovery()
	await _test_melee_interrupt_advances_posture()
	await _test_dash_invulnerability_rejects_debug_damage()

	if _failures.is_empty():
		print("v0.0.07 execution test: PASS")
		quit(0)
		return

	for failure in _failures:
		push_error(failure)
	quit(1)

func _test_execution_contract() -> void:
	var player := PLAYER_SCENE.instantiate() as PlayerController
	player.position = Vector2.ZERO
	root.add_child(player)
	var combat: PlayerCombatController = player.get_node(^"PlayerCombatController") as PlayerCombatController
	var weapon: WeaponController = player.get_node(^"WeaponController") as WeaponController
	var dummy := _spawn_posture_dummy(Vector2(48.0, 0.0))
	var posture: PostureComponent = dummy.get_node(^"PostureComponent") as PostureComponent
	var health: HealthComponent = dummy.get_node(^"HealthComponent") as HealthComponent
	await process_frame

	weapon.current_ammo = 10
	_expect(not combat.try_execute(dummy), "Execution must reject an unbroken target")
	_expect(is_equal_approx(health.current_hp, 240.0), "Rejected execution must not damage the target")
	_expect(weapon.current_ammo == 10, "Rejected execution must not grant ammo")
	posture.apply_posture_damage(posture.max_posture)
	dummy.position = Vector2(PLAYER_COMBAT_DATA.execution_range + 1.0, 0.0)
	_expect(not combat.try_execute(dummy), "Execution must reject a broken target outside execution range")
	_expect(is_instance_valid(dummy), "Out-of-range execution must preserve the target")

	dummy.position = Vector2(48.0, 0.0)
	_expect(combat.try_execute(dummy), "Execution must accept a broken target in range")
	await process_frame
	_expect(not is_instance_valid(dummy), "Execution must kill through HealthComponent.died and the host path")
	_expect(weapon.current_ammo == 10 + PLAYER_COMBAT_DATA.execution_ammo_reward, "Execution ammo reward must come from combat_actions.tres")
	weapon.current_ammo = weapon.weapon_data.max_ammo - 1
	var cap_dummy := _spawn_posture_dummy(Vector2(48.0, 0.0))
	var cap_posture: PostureComponent = cap_dummy.get_node(^"PostureComponent") as PostureComponent
	await process_frame
	cap_posture.apply_posture_damage(cap_posture.max_posture)
	_expect(combat.try_execute(cap_dummy), "A second valid target must be executable")
	await process_frame
	_expect(weapon.current_ammo == weapon.weapon_data.max_ammo, "Execution ammo reward must clamp to max_ammo")

	player.queue_free()
	await process_frame

func _test_execution_window_closes_on_recovery() -> void:
	var player := PLAYER_SCENE.instantiate() as PlayerController
	player.position = Vector2.ZERO
	root.add_child(player)
	var combat: PlayerCombatController = player.get_node(^"PlayerCombatController") as PlayerCombatController
	var dummy := _spawn_posture_dummy(Vector2(48.0, 0.0))
	var posture: PostureComponent = dummy.get_node(^"PostureComponent") as PostureComponent
	await process_frame
	posture.apply_posture_damage(posture.max_posture)
	await _wait_until_recovered(posture, 150)
	_expect(not combat.try_execute(dummy), "Execution must close when break_recovered ends the broken state")
	_expect(is_instance_valid(dummy), "Recovered targets must survive rejected execution")

	dummy.queue_free()
	player.queue_free()
	await process_frame

func _test_melee_interrupt_advances_posture() -> void:
	var player := PLAYER_SCENE.instantiate() as PlayerController
	player.position = Vector2.ZERO
	root.add_child(player)
	var combat: PlayerCombatController = player.get_node(^"PlayerCombatController") as PlayerCombatController
	var dummy := _spawn_posture_dummy(Vector2(48.0, 0.0))
	var posture: PostureComponent = dummy.get_node(^"PostureComponent") as PostureComponent
	var health: HealthComponent = dummy.get_node(^"HealthComponent") as HealthComponent
	await process_frame

	_expect(PLAYER_COMBAT_DATA.melee_posture_damage > 8.0, "Melee posture damage must exceed one Pulse Pistol hit")
	_expect(combat.try_melee_interrupt(dummy), "Melee interrupt must accept an unbroken target in range")
	_expect(posture.is_broken, "Melee interrupt must directly advance an unbroken target into break state")
	_expect(is_equal_approx(health.current_hp, 240.0), "Greybox melee interrupt must not deal health damage")

	dummy.queue_free()
	player.queue_free()
	await process_frame

func _test_dash_invulnerability_rejects_debug_damage() -> void:
	var player := PLAYER_SCENE.instantiate() as PlayerController
	player.position = Vector2.ZERO
	root.add_child(player)
	var health: HealthComponent = player.get_node(^"HealthComponent") as HealthComponent
	var damage_area := DEBUG_DAMAGE_AREA_SCENE.instantiate() as DebugDamageArea
	damage_area.monitoring = false
	root.add_child(damage_area)
	await process_frame
	var starting_hp := health.current_hp

	Input.action_press(&"move_right")
	Input.action_press(&"dash")
	await _wait_physics_frames(2)
	Input.action_release(&"dash")
	Input.action_release(&"move_right")
	_expect(player.is_dash_invulnerable(), "Dash iframe state must activate")
	_expect(health.is_invulnerable, "Dash iframe state must propagate to HealthComponent")
	_expect(not damage_area.try_damage_body(player), "DEBUG damage area must be rejected during dash iframes")
	_expect(is_equal_approx(health.current_hp, starting_hp), "Dash iframe must preserve player HP")

	await _wait_physics_frames(10)
	_expect(not player.is_dash_invulnerable(), "Dash iframe state must end")
	_expect(not health.is_invulnerable, "HealthComponent must become vulnerable when dash iframe ends")
	_expect(damage_area.try_damage_body(player), "DEBUG damage area must damage the player after dash iframes")
	_expect(health.current_hp < starting_hp, "Player HP must decrease outside dash iframes")

	damage_area.queue_free()
	player.queue_free()
	await process_frame

func _spawn_posture_dummy(spawn_position: Vector2) -> StaticBody2D:
	var dummy := POSTURE_DUMMY_SCENE.instantiate() as StaticBody2D
	dummy.position = spawn_position
	root.add_child(dummy)
	return dummy

func _wait_until_recovered(posture: PostureComponent, max_frames: int) -> void:
	for _frame in max_frames:
		if not posture.is_broken:
			return
		await physics_frame
	_expect(false, "PostureComponent did not recover within the expected physics-frame budget")

func _wait_physics_frames(frame_count: int) -> void:
	for _frame in frame_count:
		await physics_frame

func _expect(condition: bool, message: String) -> void:
	if not condition:
		_failures.append(message)
