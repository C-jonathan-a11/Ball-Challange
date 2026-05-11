extends Node2D

@onready var ball :RigidBody2D
@onready var system: Node2D = $system

func reset():
	for i in get_children():
		if i.is_in_group("ball"):
			i.queue_free()
			break
func _process(delta: float) -> void:
	if get_node("ball"):
		if get_node("ball").sleeping:
			system.disable_all()
			system.lose()
			system.next()
	$Control/Label.text = "P1 Score: " +str($system/ResourcePreloader.player1_score)
	$Control/Label2.text = "P2 Score: " +str($system/ResourcePreloader.player2_score)
	$Control/Label3.text = $system/ResourcePreloader.turn + " - round " + str($system/ResourcePreloader.round)
