class_name Effect
extends Resource

enum Type {
	DAMAGE,
	HEAL
}

@export var type: Type = Type.DAMAGE
@export var value: int = 0
