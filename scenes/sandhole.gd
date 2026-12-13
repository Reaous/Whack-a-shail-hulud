extends Node3D

@onready var wormy: Node3D = $wormy
@onready var animation_player: AnimationPlayer = $wormy/AnimationPlayer
@onready var body_clickable :bool =false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if body_clickable== true:
		if Input.is_action_just_pressed("click"):
			animation_player.play("popup")
			await animation_player.animation_finished
			animation_player.play_backwards("popup")
	else:
		pass





func _on_area_3d_mouse_entered() -> void:
	print ("body entered")
	body_clickable = true
	


func _on_area_3d_mouse_exited() -> void:
	print ("body exited")
	body_clickable=false
