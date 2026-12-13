extends Label

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _ready() -> void:
	$".".text = "P1 Score: " + str(DataTracker.P1_score) + "\nP1 Resources: " + str(DataTracker.P1_resources) + "\nP2 Score: " + str(DataTracker.P2_score) + "\nP2 Resources: " + str(DataTracker.P2_resources) + "\nTurn: " + str(DataTracker.turnCount)
	
