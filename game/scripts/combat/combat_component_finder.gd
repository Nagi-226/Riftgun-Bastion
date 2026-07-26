extends RefCounted
class_name CombatComponentFinder

static func find_health_component(host: Node) -> HealthComponent:
	for child in host.get_children():
		if child is HealthComponent:
			return child as HealthComponent
	return null

static func find_posture_component(host: Node) -> PostureComponent:
	for child in host.get_children():
		if child is PostureComponent:
			return child as PostureComponent
	return null
