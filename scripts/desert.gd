extends Node3D

var score = 0
@onready var array_of_grids = get_tree().get_nodes_in_group("Grid")
@onready var score_label: Label = $CanvasLayer/score
@onready var timer: Timer = $Timer
@onready var round_timer: Label = $CanvasLayer/round_timer
@onready var roundtimer: Timer = $CanvasLayer/roundtimer
@onready var powerup_on :bool = false
const HAMMER = preload("uid://bdfn70beb2kn2")
@onready var powerup: Button = $CanvasLayer/powerup
@onready var powerup_timer: Timer = $powerup_timer
@onready var bgmusic: AudioStreamPlayer = $bgmusic
var showtheusers :int =0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for griditem in array_of_grids:
		griditem.scoreincrease.connect(scores)
	powerup.disabled = true
	
func scores(hit_pos :Vector3 )->void :
	score += 1
	print("SCORES YAY IT WOKRS ", score)
	score_label.text= "The amount of smashed is " + str(score)
	var ham_grid =HAMMER.instantiate()
	add_child(ham_grid)
	ham_grid.global_position =hit_pos
	if score>8:
		if showtheusers == 0:
			var tween = get_tree().create_tween()
			tween.set_ease(Tween.EASE_OUT)
			tween.set_trans(Tween.TRANS_EXPO)
			tween.tween_property(powerup,"scale",Vector2(1.5,1.5),0.7)
			tween.chain().tween_property(powerup,"scale",Vector2(1,1),0.5)
			showtheusers += 1
		if powerup_on == false :
			powerup.disabled = false
		powerup_on = true
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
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
	Engine.time_scale =1
	Global.last_score = score
	if score > Global.high_score:
		Global.high_score = score
	get_tree().change_scene_to_file("res://scenes/game_over.tscn")


func _on_button_pressed() -> void :
	powerup.disabled =true
	Engine.time_scale = 0.4
	powerup_timer.start(5)
	var tween =get_tree().create_tween()
	tween.tween_property(bgmusic,"pitch_scale",0.6,0.5)


func _on_powerup_timer_timeout() -> void:
	Engine.time_scale = 1
	powerup_on= false

	var tween =get_tree().create_tween()
	tween.tween_property(bgmusic,"pitch_scale",1,0.5)
