extends Node3D
@onready var sketchfab_model: Node3D = $Sketchfab_model


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var tween =create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_BOUNCE)
	tween.tween_property(sketchfab_model,"rotation_degrees:x",45,0.5)
	await tween.finished 
	queue_free()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
