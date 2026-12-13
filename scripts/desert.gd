extends Node3D

var score = 0
@onready var array_of_grids = get_tree().get_nodes_in_group("Grid")
@onready var score_label: Label = $CanvasLayer/score
@onready var timer: Timer = $Timer
@onready var round_timer: Label = $CanvasLayer/round_timer
@onready var roundtimer: Timer = $CanvasLayer/roundtimer



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for griditem in array_of_grids:
		griditem.scoreincrease.connect(scores)

func scores():
	score += 1
	print("SCORES YAY IT WOKRS ", score)
	score_label.text= "The amount of smashed is " + str(score)

	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	round_timer.text = str(int(ceil(roundtimer.time_left)))



func _on_timer_timeout() -> void:
	var time_on_score = clampf(10/(score+0.1),0.1,5.0)
	var notactivesandhole :Array = []
	for grids in array_of_grids :
		if not grids.grid_activated :
			notactivesandhole.append(grids)
	var active = notactivesandhole.pick_random()
	var anim_speed:float = clampf(score/5.0,1.0,4.0)
	timer.wait_time = randf_range(0.5,3)
	print(active.name)
	active.activate(time_on_score,anim_speed)
	print("the time of waitin",time_on_score,"the anim speed is" ,anim_speed)

func _on_timer_2_timeout() -> void:
	pass


func _on_roundtimer_timeout() -> void:
	Global.last_score = score
	if score > Global.high_score:
		Global.high_score = score
	get_tree().change_scene_to_file("res://scenes/game_over.tscn")
