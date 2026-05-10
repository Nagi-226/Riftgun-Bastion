extends Resource
class_name PlayerMovementData

@export_group("Run")
@export var run_acceleration: float = 2400.0
@export var run_max_speed: float = 420.0
@export var ground_friction: float = 2800.0
@export var air_acceleration: float = 1600.0
@export var air_friction: float = 700.0

@export_group("Jump")
@export var gravity: float = 1800.0
@export var max_fall_speed: float = 1400.0
@export var jump_velocity: float = -680.0
@export var double_jump_velocity: float = -600.0
@export var air_jump_count: int = 1
@export var coyote_time_frames: int = 6
@export var jump_buffer_frames: int = 6

@export_group("Dash")
@export var dash_speed: float = 900.0
@export var dash_duration: float = 0.15
@export var dash_cooldown: float = 0.65
@export var dash_iframe_duration: float = 0.10

func coyote_time_seconds() -> float:
	return float(coyote_time_frames) / 60.0

func jump_buffer_seconds() -> float:
	return float(jump_buffer_frames) / 60.0
