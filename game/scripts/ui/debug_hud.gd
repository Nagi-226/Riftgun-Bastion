extends CanvasLayer
class_name DebugHUD

@onready var ammo_label: Label = $AmmoLabel

var _weapon_controller: WeaponController
var _weapon_display_name: String = "--"

func _ready() -> void:
	_try_bind_weapon_controller()

func _process(_delta: float) -> void:
	if _weapon_controller == null:
		_try_bind_weapon_controller()

func _try_bind_weapon_controller() -> void:
	var candidate := get_tree().get_first_node_in_group(&"weapon_controller")
	if candidate == null:
		return
	_weapon_controller = candidate as WeaponController
	if _weapon_controller == null:
		return
	if not _weapon_controller.ammo_changed.is_connected(_on_ammo_changed):
		_weapon_controller.ammo_changed.connect(_on_ammo_changed)
	if not _weapon_controller.weapon_changed.is_connected(_on_weapon_changed):
		_weapon_controller.weapon_changed.connect(_on_weapon_changed)
	_weapon_display_name = _weapon_controller.weapon_data.display_name
	_on_ammo_changed(_weapon_controller.current_ammo, _weapon_controller.weapon_data.max_ammo)

func _on_ammo_changed(current: int, maximum: int) -> void:
	ammo_label.text = "TEMP HUD | %s Ammo: %d / %d" % [_weapon_display_name, current, maximum]

func _on_weapon_changed(data: WeaponData) -> void:
	_weapon_display_name = data.display_name
	_on_ammo_changed(_weapon_controller.current_ammo, data.max_ammo)
