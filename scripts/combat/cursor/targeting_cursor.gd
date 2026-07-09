class_name TargetingCursor 
extends Node2D

var _current_target: Character = null:
	set(value):
		_current_target = value
		if _current_target:
			position = _current_target.position - Vector2(0, _current_target.sprite.texture.get_height())

var targets: Array[Node] = []:
	set(value):
		targets = value
		
		if not targets.is_empty() and not _current_target in targets:
				_current_target = targets[0]

signal target_selected(target: Character)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_released("ui_accept") and _current_target:
		target_selected.emit(_current_target)
		queue_free()
	elif event.is_action_released("ui_cancel"):
		queue_free()
	if event.is_action_released("ui_up"):
		_current_target = targets[(targets.find(_current_target) - 1) % targets.size()]
	elif event.is_action_released("ui_down"):
		_current_target = targets[(targets.find(_current_target) + 1) % targets.size()]
