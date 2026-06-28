class_name BattleManager extends Node2D

enum BattleState { 
	START,
	PLAYER_TURN,
	ENEMY_TURN,
	VICTORY,
	DEFEAT
}

var state: BattleState = BattleState.START
var active: Character

signal state_changed(state: BattleState)
signal turn_order_changed(timeline: Array[Character])

@onready var party: Node2D = $Actors/Players
@onready var enemies: Node2D = $Actors/Enemies
@onready var UI: CanvasLayer = $UI

var turn_queue: TurnQueue

func _ready() -> void:
	var characters: Array[Character] = []
	characters.assign(party.get_children())
	characters.append_array(enemies.get_children())
	turn_queue = TurnQueue.new(characters)
	_next_turn()
	
func _next_turn() -> void:
	active = turn_queue.get_next()
	
	turn_order_changed.emit(turn_queue.get_timeline())
	
	if active.is_player:
		_set_state(BattleState.PLAYER_TURN)
	else:
		_set_state(BattleState.ENEMY_TURN)

func _set_state(new: BattleState) -> void:
	state = new
	state_changed.emit(new)
