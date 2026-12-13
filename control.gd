extends Control
@onready var titlelabel: Label = $CenterContainer/VBoxContainer/Titlelabel
@onready var score: Label = $CenterContainer/VBoxContainer/Score


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	titlelabel.text = ("Game over >:D ")
	score.text = "Your score was " +str(Global.last_score) +"\n" + "Your high score was/is : " + str(Global.high_score) + " " + "( WOAH SO HIGH >:3)"

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	Global.last_score = 0
	get_tree().change_scene_to_file("res://scenes/desert.tscn")
