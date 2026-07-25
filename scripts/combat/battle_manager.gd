class_name BattleManager extends Node2D

# TODO: Make this an actual state machine
enum BattleState { 
	START,
	PLAYER_TURN,
	ENEMY_TURN,
	TARGETING,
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
@onready var battle_animator: BattleAnimator = $BattleAnimator

var turn_queue: TurnQueue

func _ready() -> void:
	var characters: Array[Character] = []
	characters.assign(party.get_children())
	characters.append_array(enemies.get_children())
	turn_queue = TurnQueue.new(characters)

	UI.ability_selected.connect(_ability_selected)
	# I really don't like this bubbled up signal, but I don't know if an event bus is suited for this either
	# Maybe revisit the possibility of an event bus later, once one is added to the project
	UI.target_selected.connect(_target_selected)
	_next_turn()
	
func _next_turn() -> void:
	_remove_dead_actors()
	if _check_battle_end():
		return

	active = turn_queue.get_next()
	
	turn_order_changed.emit(turn_queue.get_timeline())
	
	if active.is_player:
		_set_state(BattleState.PLAYER_TURN)
	else:
		_set_state(BattleState.ENEMY_TURN)

func _set_state(new: BattleState) -> void:
	state = new
	state_changed.emit(new)

	match new:
		BattleState.PLAYER_TURN:
			print("%s's turn!" % active.stats.name)
		BattleState.ENEMY_TURN:
			print("%s's turn!" % active.stats.name)
			_enemy_turn()
		BattleState.VICTORY:
			print("Victory!")
		BattleState.DEFEAT:
			print("Defeat!")

func _ability_selected() -> void:
	_set_state(BattleState.TARGETING)

func _target_selected(target: Character) -> void:
	if not target:
		_set_state(BattleState.PLAYER_TURN)
		return
	await battle_animator.play_attack(active, [target])
	active.attack(target)
	_end_turn()

# TODO: Implement actual AI that does something sensible
func _enemy_turn() -> void:
	var targets = party.get_children()
	
	if targets.size() > 0:
		var target: Character = targets.pick_random()
		await battle_animator.play_attack(active, [target])
		active.attack(target)
		_end_turn()

func _remove_dead_actors() -> void:
	turn_queue.actors = turn_queue.actors.filter(func(c: Character) -> bool: return c.hp > 0)

func _end_turn() -> void:
	turn_queue.push_back(active, 100)
	_next_turn()

func _check_battle_end() -> bool:
	if party.get_children().all(func(c: Character) -> bool: return c.hp <= 0):
		_set_state(BattleState.DEFEAT)
	elif enemies.get_children().all(func(c: Character) -> bool: return c.hp <= 0):
		_set_state(BattleState.VICTORY)
	return state == BattleState.DEFEAT || state == BattleState.VICTORY
