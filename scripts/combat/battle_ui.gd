extends CanvasLayer

@export var cursor: PackedScene

@onready var timeline: HBoxContainer = $Timeline
@onready var attack: Button = $Attack
@onready var battle: BattleManager = get_parent()

signal ability_selected
signal target_selected(target: Character)

func _ready() -> void:
	battle.turn_order_changed.connect(_refresh_timeline)
	battle.state_changed.connect(_on_state_changed)
	attack.pressed.connect(_attack_pressed)

func _on_state_changed(state: BattleManager.BattleState) -> void:
	attack.visible = (state == BattleManager.BattleState.PLAYER_TURN)

func _attack_pressed() -> void:
	# battle.active.attack(battle.enemies.get_children()[0])
	# battle._end_turn()
	ability_selected.emit()
	choose_target()

func choose_target() -> void:
	var target_cursor = cursor.instantiate() as TargetingCursor
	target_cursor.targets = battle.enemies.get_children()
	target_cursor.target_selected.connect(func(t): target_selected.emit(t))
	add_child(target_cursor)

func _refresh_timeline(order: Array[Character]) -> void:
	# TODO: Turn TimelineSlots into their own scene, to make this more dynamic
	var slots: Array[Node] = timeline.get_children()

	for i in slots.size():
		if i < order.size():
			slots[i].visible = true
			slots[i].get_node("Icon").texture = order[i].icon
		else:
			slots[i].visible = false
