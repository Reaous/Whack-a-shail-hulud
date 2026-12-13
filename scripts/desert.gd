extends Node3D

var score = 0
@onready var array_of_grids = get_tree().get_nodes_in_group("Grid")
@onready var label: Label = $CanvasLayer/Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for griditem in array_of_grids:
		griditem.scoreincrease.connect(scores)

func scores():
	score += 1
	print("SCORES YAY IT WOKRS ", score)
	label.text= "The amount of smashed is " + str(score)

	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_timer_timeout() -> void:
	var time_on_score = clampf(10/(score+0.1),0.1,5.0)
	var active = array_of_grids.pick_random()
	var anim_speed:float = clampf(score/5.0,1.0,4.0)
	print(active.name)
	active.activate(time_on_score,anim_speed)
	print("the time of waitin",time_on_score,"the anim speed is" ,anim_speed)

func _on_timer_2_timeout() -> void:
	pass
