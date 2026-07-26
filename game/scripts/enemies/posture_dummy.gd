extends StaticBody2D

const NORMAL_COLOR := Color(0.38, 0.28, 0.78, 1.0)
const BROKEN_COLOR := Color(0.95, 0.72, 0.2, 1.0)

@onready var health_component: HealthComponent = $HealthComponent
@onready var posture_component: PostureComponent = $PostureComponent
@onready var visual: Polygon2D = $Visual
@onready var debug_status: Label = $DebugStatus

func _ready() -> void:
	health_component.health_changed.connect(_on_health_changed)
	health_component.died.connect(_on_died)
	posture_component.posture_changed.connect(_on_posture_changed)
	posture_component.broken.connect(_on_broken)
	posture_component.break_recovered.connect(_on_break_recovered)
	_refresh_debug_status()

func _process(_delta: float) -> void:
	if posture_component.is_broken:
		_refresh_debug_status()

func _on_health_changed(_current: float, _maximum: float) -> void:
	_refresh_debug_status()

func _on_posture_changed(_current: float, _maximum: float) -> void:
	_refresh_debug_status()

func _on_broken() -> void:
	visual.color = BROKEN_COLOR
	_refresh_debug_status()

func _on_break_recovered() -> void:
	visual.color = NORMAL_COLOR
	_refresh_debug_status()

func _on_died() -> void:
	queue_free()

func _refresh_debug_status() -> void:
	var posture_text := "DEBUG POSTURE: %.1f / %.1f" % [posture_component.current_posture, posture_component.max_posture]
	if posture_component.is_broken:
		posture_text = "DEBUG POSTURE: BROKEN %.1fs" % posture_component.break_time_remaining
	debug_status.text = "DEBUG HP: %d / %d\n%s" % [
		int(health_component.current_hp),
		int(health_component.max_hp),
		posture_text,
	]
