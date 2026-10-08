class_name Ability
extends Resource

enum Target { 
	SINGLE_ENEMY,
	SINGLE_ALLY,
	ALL_ENEMIES,
	ALL_ALLIES,
	SELF
}

@export var ability_name: String = ""
@export var mp_cost: int = 0
## The "time cost" of the ability. Determines the delay until the user's next turn after using the ability.
@export var action_cost: float = 100.0
@export var target: Target = Target.SINGLE_ENEMY
## What the ability does. The includes damage, healing, buffs/debuffs, etc.
@export var effects: Array[Effect] = []
