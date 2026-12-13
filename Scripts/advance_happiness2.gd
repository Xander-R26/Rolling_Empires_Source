extends Button

var D6 = load("res://Assets/Die6.png")

func _on_pressed() -> void:
	$"../../Happiness_Die/StaticBody2D/Sprite2D".texture = D6
	$"../../Happiness_Die".rollNum = 6
	DataTracker.P2_advance = false
