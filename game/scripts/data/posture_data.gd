extends Resource
class_name PostureData

@export var posture_max: float = 24.0
@export var break_duration_sec: float = 2.0
@export_range(0.0, 1.0, 0.05) var break_exit_refill_ratio: float = 0.6
@export var regen_delay_sec: float = 1.5
@export var regen_rate_per_sec: float = 6.0
