extends Container


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if DataTracker.P1_reroll == false:
		$".".position = Vector2(0, -200)
	elif DataTracker.P1_reroll == true:
		$".".position = Vector2(0, 0)
