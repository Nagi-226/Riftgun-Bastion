extends SceneTree

const PROJECTILE_SCENE: PackedScene = preload("res://scenes/weapons/PulseProjectile.tscn")
const TEST_DUMMY_SCENE: PackedScene = preload("res://scenes/enemies/TestDummy.tscn")
const POSTURE_DUMMY_SCENE: PackedScene = preload("res://scenes/enemies/PostureDummy.tscn")
const TEST_DUMMY_POSTURE: PostureData = preload("res://data/enemies/test_dummy_posture.tres")
const POSTURE_DUMMY_POSTURE: PostureData = preload("res://data/enemies/posture_dummy_posture.tres")
const PULSE_PISTOL: WeaponData = preload("res://data/weapons/pulse_pistol.tres")

var _failures: Array[String] = []

func _initialize() -> void:
	_run.call_deferred()

func _run() -> void:
	await process_frame
	await _test_posture_component_contract()
	await _test_projectile_breaks_posture_dummy_with_snowball_refill()
	await _test_test_dummy_breaks_before_death()

	if _failures.is_empty():
		print("v0.0.06 posture break test: PASS")
		quit(0)
		return

	for failure in _failures:
		push_error(failure)
	quit(1)

func _test_posture_component_contract() -> void:
	_expect(is_equal_approx(POSTURE_DUMMY_POSTURE.posture_max, 24.0), "Posture max must come from posture_dummy_posture.tres")
	_expect(is_equal_approx(POSTURE_DUMMY_POSTURE.break_duration_sec, 2.0), "Break duration must come from PostureData")
	_expect(is_equal_approx(POSTURE_DUMMY_POSTURE.break_exit_refill_ratio, 0.6), "Break refill ratio must come from PostureData")
	_expect(is_equal_approx(POSTURE_DUMMY_POSTURE.regen_delay_sec, 1.5), "Regen delay must come from PostureData")
	_expect(is_equal_approx(POSTURE_DUMMY_POSTURE.regen_rate_per_sec, 6.0), "Regen rate must come from PostureData")

	var posture := PostureComponent.new()
	posture.posture_data = POSTURE_DUMMY_POSTURE
	var posture_changes: Array[Vector2] = []
	var broken_events: Array[bool] = []
	var recovered_events: Array[bool] = []
	posture.posture_changed.connect(func(current: float, maximum: float) -> void:
		posture_changes.append(Vector2(current, maximum))
	)
	posture.broken.connect(func() -> void:
		broken_events.append(true)
	)
	posture.break_recovered.connect(func() -> void:
		recovered_events.append(true)
	)
	root.add_child(posture)
	await process_frame

	_expect(is_equal_approx(posture.max_posture, 24.0), "PostureComponent must copy posture_max from its resource")
	_expect(is_equal_approx(posture.current_posture, 24.0), "PostureComponent must start full")
	_expect(posture_changes == [Vector2(24.0, 24.0)], "PostureComponent must emit its initial state once")
	_expect(not posture.is_physics_processing(), "Full posture must disable idle physics processing")
	_expect(not posture.apply_posture_damage(0.0), "Zero posture damage must be rejected")
	_expect(posture.apply_posture_damage(PULSE_PISTOL.posture_damage), "Positive posture damage must be accepted")
	_expect(is_equal_approx(posture.current_posture, 16.0), "Posture damage must come from pulse_pistol.tres")
	_expect(posture.is_physics_processing(), "Posture damage must resume physics processing")

	await _wait_physics_frames(100)
	_expect(posture.current_posture > 16.0 and posture.current_posture < 24.0, "Posture must regenerate after its data-driven delay")
	await _wait_until_posture_full(posture, 120)
	_expect(is_equal_approx(posture.current_posture, 24.0), "Posture regen must clamp at maximum")
	_expect(not posture.is_physics_processing(), "Full posture must stop physics processing")
	var full_change_count := posture_changes.size()
	await _wait_physics_frames(10)
	_expect(posture_changes.size() == full_change_count, "Full posture must not emit repeated posture_changed signals")

	for _shot in 3:
		_expect(posture.apply_posture_damage(PULSE_PISTOL.posture_damage), "Three pulse hits must be accepted before the first break")
	_expect(posture.is_broken, "Posture reaching zero must enter break state")
	_expect(is_equal_approx(posture.current_posture, 0.0), "Broken posture must remain at zero")
	_expect(broken_events.size() == 1, "PostureComponent must emit broken exactly once per break")
	_expect(not posture.apply_posture_damage(PULSE_PISTOL.posture_damage), "Broken posture must reject additional posture damage")
	_expect(broken_events.size() == 1, "Rejected damage must not emit broken again")
	var initial_break_time := posture.break_time_remaining
	await _wait_physics_frames(10)
	_expect(posture.break_time_remaining < initial_break_time and posture.break_time_remaining > 0.0, "Break time must decrease while externally readable")
	await _wait_until_recovered(posture, 150)
	_expect(not posture.is_broken, "Break state must end after break_duration_sec")
	_expect(recovered_events.size() == 1, "PostureComponent must emit break_recovered once")
	_expect(is_equal_approx(posture.current_posture, 14.4), "Break recovery must partially refill posture from its data ratio")

	posture.queue_free()
	await process_frame

func _test_projectile_breaks_posture_dummy_with_snowball_refill() -> void:
	var dummy := POSTURE_DUMMY_SCENE.instantiate() as StaticBody2D
	dummy.position = Vector2.ZERO
	root.add_child(dummy)
	var posture: PostureComponent = dummy.get_node(^"PostureComponent") as PostureComponent
	await process_frame

	for _shot in 3:
		_spawn_projectile(Vector2(-100.0, -32.0))
		await _wait_physics_frames(12)
	_expect(posture.is_broken, "PostureDummy must break after three pulse projectiles")
	await _wait_until_recovered(posture, 150)
	_expect(is_equal_approx(posture.current_posture, 14.4), "PostureDummy must recover to its partial-refill value")

	for _shot in 2:
		_spawn_projectile(Vector2(-100.0, -32.0))
		await _wait_physics_frames(12)
	_expect(posture.is_broken, "Partial refill must make the second break require only two projectiles")

	dummy.queue_free()
	await process_frame

func _test_test_dummy_breaks_before_death() -> void:
	var dummy := TEST_DUMMY_SCENE.instantiate() as StaticBody2D
	dummy.position = Vector2.ZERO
	root.add_child(dummy)
	var posture: PostureComponent = dummy.get_node(^"PostureComponent") as PostureComponent
	await process_frame
	_expect(is_equal_approx(posture.max_posture, TEST_DUMMY_POSTURE.posture_max), "TestDummy posture must come from test_dummy_posture.tres")

	for _shot in 2:
		_spawn_projectile(Vector2(-100.0, -32.0))
		await _wait_physics_frames(12)
	_expect(posture.is_broken, "TestDummy must break on the second projectile")
	_expect(is_instance_valid(dummy), "TestDummy must remain alive when it first breaks")

	_spawn_projectile(Vector2(-100.0, -32.0))
	await _wait_physics_frames(12)
	_expect(not is_instance_valid(dummy), "TestDummy must die on the third projectile")

func _spawn_projectile(spawn_position: Vector2) -> Projectile:
	var projectile := PROJECTILE_SCENE.instantiate() as Projectile
	projectile.position = spawn_position
	projectile.configure(PULSE_PISTOL, Vector2.RIGHT)
	root.add_child(projectile)
	return projectile

func _wait_until_recovered(posture: PostureComponent, max_frames: int) -> void:
	for _frame in max_frames:
		if not posture.is_broken:
			return
		await physics_frame
	_expect(false, "PostureComponent did not recover within the expected physics-frame budget")

func _wait_until_posture_full(posture: PostureComponent, max_frames: int) -> void:
	for _frame in max_frames:
		if is_equal_approx(posture.current_posture, posture.max_posture):
			return
		await physics_frame
	_expect(false, "PostureComponent did not regenerate to full within the expected physics-frame budget")

func _wait_physics_frames(frame_count: int) -> void:
	for _frame in frame_count:
		await physics_frame

func _expect(condition: bool, message: String) -> void:
	if not condition:
		_failures.append(message)
