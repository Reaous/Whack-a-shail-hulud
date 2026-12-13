extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	var array_of_grids = get_tree().get_nodes_in_group("Grid")
	var active = array_of_grids.pick_random()
	print(active.name)
	active.activate(3)

func _on_timer_2_timeout() -> void:
	pass
