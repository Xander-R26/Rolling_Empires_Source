extends Area2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if DataTracker.P1_advance == false:
		$".".position = Vector2(0, -700)


func _on_military_roll_pressed() -> void:
	$".".position = Vector2(0, -700)


func _on_economy_roll_pressed() -> void:
	$".".position = Vector2(0, -700)


func _on_history_roll_pressed() -> void:
	$".".position = Vector2(0, -700)


func _on_magic_roll_pressed() -> void:
	$".".position = Vector2(0, -700)


func _on_science_roll_pressed() -> void:
	$".".position = Vector2(0, -700)


func _on_happiness_roll_pressed() -> void:
	$".".position = Vector2(0, -700)
