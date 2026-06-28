class_name TurnQueue extends RefCounted

var actors: Array[Character] = []

func _init(battle_actors: Array[Character]) -> void:
	actors = battle_actors

func get_next() -> Character:
	_sort()
	return actors[0]

func get_timeline(count: int = 6) -> Array[Character]:
	_sort()
	return actors.slice(0, count)

func push_back(actor: Character, action_cost: float) -> void:
	actor.time += action_cost

func _sort() -> void:
	actors.sort_custom(func(a: Character, b: Character) -> bool: return a.time < b.time)
