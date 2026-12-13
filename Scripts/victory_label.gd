extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if DataTracker.P1_score > DataTracker.P2_score:
		$".".text = "Player 1 Wins!"
	elif DataTracker.P1_score < DataTracker.P2_score:
		$".".text = "Player 2 Wins!"
	else:
		$".".text = "It's a Tie!"
