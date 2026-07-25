class_name BattleAnimator
extends Node2D

signal anim_finished

func play_attack(attacker: Character, targets: Array[Character]) -> void:
	_attacker_animation(attacker)
	await _target_animation(targets)
	anim_finished.emit()

func _attacker_animation(attacker: Character) -> void:
	attacker.anim.play("attack_basic")

func _target_animation(targets: Array[Character]) -> void:
	for target in targets:
		target.anim.play("hit_basic")
		await target.anim.animation_finished
