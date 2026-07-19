@tool
extends TextureProgressBar

@export var bar_red = preload("res://Textures/barHorizontal_red_mid 200.png")
@export var bar_green = preload("res://Textures/barHorizontal_green_mid 200.png")
@export var bar_yellow = preload("res://Textures/barHorizontal_yellow_mid 200.png")

func update_health(_value):
	value = _value
	texture_progress = bar_green
	if value <= 0.75 * 10:
		texture_progress = bar_yellow
	if value <= 0.45 * 10:
		texture_progress = bar_red
