extends Node3D
@onready var camera_pivot: Node3D = $"."
@onready var is_up :bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func rotation_side(end,time)->void:
	var tween = get_tree().create_tween()
	tween.set_trans(Tween.TRANS_BOUNCE)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(camera_pivot,"rotation_degrees:y",end,time).as_relative()

	
func rotation_up(end,time)->void:
	var tween =get_tree().create_tween()
	tween.set_trans(Tween.TRANS_EXPO)
	tween.set_ease(Tween.EASE_IN)
	tween.tween_property(camera_pivot,"rotation_degrees:x",end,time).as_relative()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("right"):
		rotation_side(90.,1)
		
	if Input.is_action_just_pressed("left"):
		rotation_side(-90,1)
	
	if Input.is_action_just_pressed("up"):
		if is_up == false:
			rotation_up(-15,1)
			is_up = true
		else:
			pass
			
	if Input.is_action_just_pressed("down"):
		if is_up == true:
			rotation_up(15,1)
			is_up = false
		else:
			pass
