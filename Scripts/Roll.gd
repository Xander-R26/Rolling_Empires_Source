extends Node2D

var rollNum = 6
var D1 = load("res://Assets/Die1.png")
var D2 = load("res://Assets/Die2.png")
var D3 = load("res://Assets/Die3.png")
var D4 = load("res://Assets/Die4.png")
var D5 = load("res://Assets/Die5.png")
var D6 = load("res://Assets/Die6.png")

func _ready() -> void:
	rollNum = randi_range(1, 6)
	if rollNum == 1:
		$StaticBody2D/Sprite2D.texture = D1
	if rollNum == 2:
		$StaticBody2D/Sprite2D.texture = D2
	if rollNum == 3:
		$StaticBody2D/Sprite2D.texture = D3
	if rollNum == 4:
		$StaticBody2D/Sprite2D.texture = D4
	if rollNum == 5:
		$StaticBody2D/Sprite2D.texture = D5
	if rollNum == 6:
		$StaticBody2D/Sprite2D.texture = D6
	
#func _on_button_pressed() -> void:
	#rollNum = randi_range(1, 6)
	#if rollNum == 1:
		#$StaticBody2D/Sprite2D.texture = D1
	#if rollNum == 2:
		#$StaticBody2D/Sprite2D.texture = D2
	#if rollNum == 3:
		#$StaticBody2D/Sprite2D.texture = D3
	#if rollNum == 4:
		#$StaticBody2D/Sprite2D.texture = D4
	#if rollNum == 5:
		#$StaticBody2D/Sprite2D.texture = D5
	#if rollNum == 6:
		#$StaticBody2D/Sprite2D.texture = D6
