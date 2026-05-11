extends Node2D

@onready var sources = $ResourcePreloader

var rounds = 2
func _process(delta: float) -> void:
	if sources.player1_score >= 3:
		
		$"/root/WinGetter".winner = "Player 1"
		get_tree().change_scene_to_file("res://win.tscn")
	if sources.player2_score >= 3:
		$"/root/WinGetter".winner = "Playr 2"
		get_tree().change_scene_to_file("res://win.tscn")
func lose():
	if sources.turn == "player1":
		sources.player2_score += 1
	if sources.turn == "player2":
		sources.player1_score += 1
	
	pass
func disable_all():
	for i in get_children():
			if i.is_in_group("Cups"):
				i.area_collider.disabled = true
func check():
	if sources.added_cups == sources.cups_nunber:
		for i in get_children():
			if i.is_in_group("Cups"):
				i.button.disabled = true
				i.button.modulate = Color(0,0,0,0)
		$Control.show()
func reset():
	
	sources.added_cups = 0
	disable_all()
	await get_tree().create_timer(1).timeout
	for i in get_children():
			if i.is_in_group("Cups"):

				i.reset()
func next():
	reset()
	rounds -=1
	if rounds == 0:
		sources.round += 1
		sources.cups_nunber += 1
		rounds = 2
	elif sources.turn == "player1":
		sources.turn = "player2"
	else:
		sources.turn = "player1"
	await get_tree().create_timer(1).timeout
	get_parent().reset()
		
		
	
