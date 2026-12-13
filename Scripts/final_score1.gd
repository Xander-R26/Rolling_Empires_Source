extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$".".text = "Player 1 Score: \n" + str(DataTracker.P1_score)
