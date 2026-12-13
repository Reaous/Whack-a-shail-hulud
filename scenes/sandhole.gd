extends Node3D

@onready var wormy: Node3D = $wormy
@onready var animation_player: AnimationPlayer = $wormy/AnimationPlayer
@onready var body_clickable :bool =false
@onready var impact: AudioStreamPlayer = $impact

#im 
var score = 0

@onready var grid_activated : bool = false
var smashed : bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

signal scoreincrease(hit_pos :Vector3)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if body_clickable== true:
		if grid_activated == true:
			if Input.is_action_just_pressed("click"):
				scoreincrease.emit(global_position)
				smashed = true
				grid_activated = false
				animation_player.play("smash")
				impact.play()
				await animation_player.animation_finished
				wormy.hide()
				animation_player.play("RESET")
				


func activate(time,anim_speed) -> void :
	smashed =false
	animation_player.play("RESET")
	wormy.show()
	grid_activated = true
	animation_player.speed_scale = anim_speed
	animation_player.play("popup")
	await animation_player.animation_finished
	await get_tree().create_timer(time).timeout
	if smashed == false:
		grid_activated = false
		animation_player.play_backwards("popup")
	else :
		pass
	

func _on_area_3d_mouse_entered() -> void:
	body_clickable = true
	


func _on_area_3d_mouse_exited() -> void:
	body_clickable=false
