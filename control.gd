extends Control

@onready var ball = preload("res://ball.tscn")
@onready var level = get_tree().root.get_node("level")
func _on_button_pressed() -> void:
	for i:Button in get_children():
		if i.button_pressed:
			hide()
			var new_ball :RigidBody2D= ball.instantiate()
			new_ball.global_position = i.global_position + Vector2(randf_range(0,59),randf_range(0,59))
			level.add_child(new_ball)
			break
