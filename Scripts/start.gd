extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().get_root().get_node("Root").play_music("res://Music/Raining Bits.ogg")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	get_tree().get_root().get_node("Root").load_scene("res://Scenes/world.tscn")


func _on_credits_pressed() -> void:
	get_tree().get_root().get_node("Root").load_scene("res://Scenes/credits.tscn")


func _on_music_pressed() -> void:
	get_tree().get_root().get_node("Root").load_scene("res://Scenes/music_controls.tscn")
