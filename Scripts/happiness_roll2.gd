extends Button

var rollNum = 0
var D1 = load("res://Assets/Die1.png")
var D2 = load("res://Assets/Die2.png")
var D3 = load("res://Assets/Die3.png")
var D4 = load("res://Assets/Die4.png")
var D5 = load("res://Assets/Die5.png")
var D6 = load("res://Assets/Die6.png")

func _on_pressed() -> void:
	rollNum = randi_range(1, 6)
	if rollNum == 1:
		$"../../Happiness_Die/StaticBody2D/Sprite2D".texture = D1
		$"../../Happiness_Die".rollNum = 1
	if rollNum == 2:
		$"../../Happiness_Die/StaticBody2D/Sprite2D".texture = D2
		$"../../Happiness_Die".rollNum = 2
	if rollNum == 3:
		$"../../Happiness_Die/StaticBody2D/Sprite2D".texture = D3
		$"../../Happiness_Die".rollNum = 3
	if rollNum == 4:
		$"../../Happiness_Die/StaticBody2D/Sprite2D".texture = D4
		$"../../Happiness_Die".rollNum = 4
	if rollNum == 5:
		$"../../Happiness_Die/StaticBody2D/Sprite2D".texture = D5
		$"../../Happiness_Die".rollNum = 5
	if rollNum == 6:
		$"../../Happiness_Die/StaticBody2D/Sprite2D".texture = D6
		$"../../Happiness_Die".rollNum = 6
	
	DataTracker.P2_reroll = false
