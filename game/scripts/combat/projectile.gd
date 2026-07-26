extends Area2D
class_name Projectile

var damage: float = 0.0
var posture_damage: float = 0.0
var speed: float = 0.0
var direction: Vector2 = Vector2.RIGHT
var lifetime: float = 1.0

func configure(weapon_data: WeaponData, travel_direction: Vector2) -> void:
	damage = weapon_data.damage
	posture_damage = weapon_data.posture_damage
	speed = weapon_data.projectile_speed
	lifetime = weapon_data.projectile_lifetime
	direction = travel_direction.normalized()
	rotation = direction.angle()

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	area_entered.connect(_on_area_entered)

func _physics_process(delta: float) -> void:
	global_position += direction * speed * delta
	lifetime -= delta
	if lifetime <= 0.0:
		queue_free()

func _on_body_entered(body: Node) -> void:
	var health_component := CombatComponentFinder.find_health_component(body)
	if health_component != null:
		health_component.apply_damage(damage)
	var posture_component := CombatComponentFinder.find_posture_component(body)
	if posture_component != null:
		posture_component.apply_posture_damage(posture_damage)
	queue_free()

func _on_area_entered(area: Area2D) -> void:
	if area == self:
		return
	queue_free()
