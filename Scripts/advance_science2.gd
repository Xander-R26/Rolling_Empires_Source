extends Button

var D6 = load("res://Assets/Die6.png")

func _on_pressed() -> void:
	$"../../Science_Die/StaticBody2D/Sprite2D".texture = D6
	$"../../Science_Die".rollNum = 6
	DataTracker.P2_advance = false
