extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.text = Engine.get_license_text()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_back_pressed() -> void:
	get_tree().get_root().get_node("Root").load_scene("res://Scenes/start.tscn")
