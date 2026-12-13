extends HSlider




func _on_value_changed(value: float) -> void:
	$"../Label2".text = "Turn Count: " + str(int(value))
	DataTracker.finalTurn = int(value)
