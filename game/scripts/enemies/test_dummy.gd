extends StaticBody2D

@onready var health_component: HealthComponent = $HealthComponent
@onready var debug_hp: Label = $DebugHP

func _ready() -> void:
	health_component.health_changed.connect(_on_health_changed)
	health_component.died.connect(_on_died)
	_on_health_changed(health_component.current_hp, health_component.max_hp)

func _on_health_changed(current: float, maximum: float) -> void:
	debug_hp.text = "DEBUG HP: %d / %d" % [int(current), int(maximum)]

func _on_died() -> void:
	queue_free()
