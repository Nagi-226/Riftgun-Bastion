extends Resource
class_name WeaponData

@export var weapon_id: StringName = &"pulse_pistol"
@export var display_name: String = "Pulse Pistol"
@export var damage: float = 12.0
@export var posture_damage: float = 8.0
@export var fire_interval: float = 0.18
@export var projectile_speed: float = 980.0
@export var projectile_lifetime: float = 1.4
@export var max_ammo: int = 24
@export var ammo_per_shot: int = 1
@export var muzzle_offset: Vector2 = Vector2(28, -34)
@export var pellet_count: int = 1
@export var spread_cone_deg: float = 0.0
@export var reload_duration: float = 0.0
