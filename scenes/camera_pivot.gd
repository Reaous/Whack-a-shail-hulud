extends Node3D
@onready var camera_pivot: Node3D = $"."


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func rotation(end,time)->void:
	var tween = get_tree().create_tween()
	tween.tween_property(camera_pivot,"rotation_degrees:y",end,time)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("move"):
		rotation(45,0.5)
