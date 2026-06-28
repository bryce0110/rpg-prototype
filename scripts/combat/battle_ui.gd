extends CanvasLayer

@onready var timeline: HBoxContainer = $Timeline

func _ready() -> void:
	var battle: BattleManager = get_parent()
	battle.turn_order_changed.connect(_refresh_timeline)

func _refresh_timeline(order: Array[Character]) -> void:
	# TODO: Turn TimelineSlots into their own scene, to make this more dynamic
	var slots: Array[Node] = timeline.get_children()

	for i in slots.size():
		if i < order.size():
			slots[i].visible = true
			slots[i].get_node("Icon").texture = order[i].icon
		else:
			slots[i].visible = false
