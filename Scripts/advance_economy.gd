extends Button

var D6 = load("res://Assets/Die6.png")

func _on_pressed() -> void:
	$"../../Economy_Die/StaticBody2D/Sprite2D".texture = D6
	$"../../Economy_Die".rollNum = 6
	DataTracker.P1_advance = false
