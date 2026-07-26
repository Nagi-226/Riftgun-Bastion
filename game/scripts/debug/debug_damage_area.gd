extends Area2D
class_name DebugDamageArea

@export var damage: float = 10.0

func _ready() -> void:
	body_entered.connect(try_damage_body)

func try_damage_body(body: Node) -> bool:
	var health_component := CombatComponentFinder.find_health_component(body)
	if health_component == null:
		return false
	return health_component.apply_damage(damage)
