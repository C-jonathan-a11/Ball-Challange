extends StaticBody2D


var Poison = false
@onready var level = get_tree().root.get_node("level")
@onready var area_collider = $Area2D/CollisionShape2D
@onready var button: Button = $Button

func _process(delta: float) -> void:
	if !Poison:
		$AnimatedSprite2D.position.x = $CollisionPolygon2D3.global_position.x -  global_position.x 
		$AnimatedSprite2D.position.y = $CollisionPolygon2D3.global_position.y -  global_position.y 
	else:
		$AnimatedSprite2D.position = Vector2.ZERO

func _on_area_2d_body_entered(body: Node2D,direct=false) -> void:
	if body.is_in_group("ball"):
		
		$AnimationPlayer.play("Disabled")
		get_parent().disable_all()
		
		if Poison or direct:
			get_parent().lose()
		get_parent().next()

func reset():
	button.modulate = Color(1,1,1,1)
	Poison =false
	$Area2D/CollisionShape2D.disabled = false
	$Button.disabled = false
	$AnimatedSprite2D.play("default")
	$AnimationPlayer.play("Enabled")
func _on_button_pressed() -> void:
	if not Poison:
		Poison = true
		$"../ResourcePreloader".added_cups += 1
		get_parent().check()
	$AnimatedSprite2D.play("poisen")
	$Button.disabled = true
