extends Node3D

@onready var wormy: Node3D = $wormy
@onready var animation_player: AnimationPlayer = $wormy/AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pop"):
		animation_player.play("popup")
		await animation_player.animation_finished
		animation_player.play_backwards("popup")
