extends CanvasLayer
class_name DebugHUD

@onready var ammo_label: Label = $AmmoLabel

var _weapon_controller: Node

func _ready() -> void:
	_try_bind_weapon_controller()

func _process(_delta: float) -> void:
	if _weapon_controller == null:
		_try_bind_weapon_controller()

func _try_bind_weapon_controller() -> void:
	var candidate := get_tree().get_first_node_in_group(&"weapon_controller")
	if candidate == null:
		return
	_weapon_controller = candidate
	if _weapon_controller == null:
		return
	if not _weapon_controller.is_connected(&"ammo_changed", _on_ammo_changed):
		_weapon_controller.connect(&"ammo_changed", _on_ammo_changed)
	var weapon_data: Resource = _weapon_controller.get("weapon_data")
	_on_ammo_changed(int(_weapon_controller.get("current_ammo")), int(weapon_data.max_ammo))

func _on_ammo_changed(current: int, maximum: int) -> void:
	ammo_label.text = "TEMP HUD | Pulse Pistol Ammo: %d / %d" % [current, maximum]
