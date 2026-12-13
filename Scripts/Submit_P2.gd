extends Button

signal valid_input
signal invalid

var Military = null
var Happiness = null
var Science = null
var Magic = null
var History = null
var Economy = null
 
func _on_pressed() -> void:
	#check legal moves
	Military = $"../Military_Die".position
	Happiness = $"../Happiness_Die".position
	Science = $"../Science_Die".position
	Magic = $"../Magic_Die".position
	History = $"../History_Die".position
	Economy = $"../Economy_Die".position
	
	if (Military == $"../Node2D12".position) or (Military == $"../Node2D9".position) or (Military == $"../Node2D16".position) or (Military == $"../Node2D14".position) or ($"../Military_Die".rollNum >= 6 and Military == $"../Node2D3".position) or ($"../Military_Die".rollNum >= 5 and Military == $"../Node2D17".position):
		if (Happiness == $"../Node2D13".position) or (Happiness == $"../Node2D9".position) or (Happiness == $"../Node2D15".position) or (Happiness == $"../Node2D14".position) or ($"../Happiness_Die".rollNum >= 6 and Happiness == $"../Node2D4".position) or ($"../Happiness_Die".rollNum >= 5 and Happiness == $"../Node2D17".position):
			if (Science == $"../Node2D".position) or (Science == $"../Node2D9".position) or (Science == $"../Node2D16".position) or (Science == $"../Node2D18".position) or ($"../Science_Die".rollNum >= 5 and Science == $"../Node2D17".position) or ($"../Science_Die".rollNum >= 6 and Science == $"../Node2D5"):
				if (Magic == $"../Node2D".position) or (Magic == $"../Node2D9".position) or (Magic == $"../Node2D16".position) or ($"../Magic_Die".rollNum >= 4 and Magic == $"../Node2D11".position) or ($"../Magic_Die".rollNum >= 5 and Magic == $"../Node2D17".position) or ($"../Magic_Die".rollNum >= 6 and Magic == $"../Node2D6".position):
					if (History == $"../Node2D9".position) or (History == $"../Node2D16".position) or (History == $"../Node2D17".position) or ($"../History_Die".rollNum >= 6 and History == $"../Node2D7".position):
						if (Economy == $"../Node2D2".position) or (Economy == $"../Node2D9".position) or (Economy == $"../Node2D16".position) or (Economy == $"../Node2D18".position) or ($"../Economy_Die".rollNum >= 5 and Economy == $"../Node2D17".position) or ($"../Economy_Die".rollNum >= 6 and Economy == $"../Node2D8".position):
							emit_signal("valid_input")
							print("all legal")
						else:
							emit_signal("invalid")
					else:
						emit_signal("invalid")
				else:
					emit_signal("invalid")
			else:
				emit_signal("invalid")
		else:
			emit_signal("invalid")
	else:
		emit_signal("invalid")

func _on_invalid() -> void:
	$"../InvalidReminder".visible = true
	await get_tree().create_timer(3.0).timeout
	$"../InvalidReminder".visible = false

func _on_valid_input() -> void:
	#submit dice
	#Research
	if (Science == $"../Node2D".position):
		DataTracker.P2_resources_gained += $"../Science_Die".rollNum
	elif (Magic == $"../Node2D".position):
		DataTracker.P2_resources_gained += $"../Magic_Die".rollNum
	#Collect Taxes
	if (Economy == $"../Node2D2".position):
		DataTracker.P2_resources_gained += $"../Economy_Die".rollNum
		
	#Go to War
	if (Military == $"../Node2D12".position):
		DataTracker.P2_war = $"../Military_Die".rollNum
	#Spread Propaganda
	if (Happiness == $"../Node2D13".position):
		DataTracker.P2_propaganda = $"../Happiness_Die".rollNum
	
	#Record History
	if (History == $"../Node2D17".position):
		DataTracker.P2_History += ($"../History_Die".rollNum / 2)
	if (Military == $"../Node2D17".position):
		DataTracker.P2_History += ($"../Military_Die".rollNum - 4)
	if (Happiness == $"../Node2D17".position):
		DataTracker.P2_History += ($"../Happiness_Die".rollNum - 4)
	if (Science == $"../Node2D17".position):
		DataTracker.P2_History += ($"../Science_Die".rollNum - 4)
	if (Magic == $"../Node2D17".position):
		DataTracker.P2_History += ($"../Magic_Die".rollNum - 4)
	if (Economy == $"../Node2D17".position):
		DataTracker.P2_History += ($"../Economy_Die".rollNum - 4)
		
	#Throw a Festival
	if (Happiness == $"../Node2D15".position) and (Military == $"../Node2D16".position or Science == $"../Node2D16".position or Magic == $"../Node2D16".position or History == $"../Node2D16".position or Economy == $"../Node2D16".position) and DataTracker.P1_resources >= 10:
		DataTracker.P2_points_gained += 100
		DataTracker.P2_Festive = 2
		DataTracker.P2_resources -= 10
		
	#Expand Territory
	if (Military == $"../Node2D14".position or Happiness == $"../Node2D14".position) and (Science == $"../Node2D18".position or Economy == $"../Node2D18".position) and DataTracker.P1_resources >= 2:
		match DataTracker.P2_Territory:
			0:
				DataTracker.P2_points_gained += 10
			1:
				DataTracker.P2_points_gained += 30
			2: 
				DataTracker.P2_points_gained += 50
			3:
				DataTracker.P2_points_gained += 75
			4:
				DataTracker.P2_points_gained += 100
			5: 
				DataTracker.P2_points_gained += 150
			_:
				DataTracker.P2_points_gained += 200
		DataTracker.P2_Territory += 1
		DataTracker.P2_resources_gained -= 2
		
	#Focus Efforts
	if (Military == $"../Node2D9".position) or (Happiness == $"../Node2D9".position) or (Science == $"../Node2D9".position) or (Magic == $"../Node2D9".position) or (History == $"../Node2D9".position) or (Economy == $"../Node2D9".position):
		DataTracker.P2_reroll = true
		
	#Advance Efforts
	if (Magic == $"../Node2D11".position):
		DataTracker.P2_advance = true
		
	#Build a Temple
	if (Military == $"../Node2D3".position) and (Happiness == $"../Node2D4".position) and (Science == $"../Node2D5".position) and (Magic == $"../Node2D6".position) and (History == $"../Node2D7".position) and (Economy == $"../Node2D8".position) and DataTracker.P1_resources >= 10:
		DataTracker.P2_points_gained += 300
		DataTracker.P2_resources_gained -= 10
		
	#competitive actions
	var war_num = DataTracker.P1_war - DataTracker.P2_war
	if war_num > 0:
		DataTracker.P1_score += (abs(war_num) * 10)
		DataTracker.P2_score -= (abs(war_num) * 10)
	elif war_num < 0:
		DataTracker.P2_score += (abs(war_num) * 10)
		DataTracker.P1_score -= (abs(war_num) * 10)
	
	var prop_num = DataTracker.P1_propaganda - DataTracker.P2_propaganda
	if prop_num > 0:
		DataTracker.P1_resources += 3
		DataTracker.P2_resources -= 3
	elif prop_num < 0:
		DataTracker.P2_resources += 3
		DataTracker.P1_resources -= 3
	
	#resolve gains
	#Record History timer
	DataTracker.P1_History -= 1
	if DataTracker.P1_History <= 0:
		DataTracker.P1_points_gained -= 50
		DataTracker.P1_History = 3
	DataTracker.P2_History -= 1
	if DataTracker.P2_History <= 0:
		DataTracker.P2_points_gained -= 50
		DataTracker.P2_History = 3
	
	#Festival timer
	if DataTracker.P1_Festive > 0:
		DataTracker.P1_Festive -= 1
	if DataTracker.P2_Festive > 0:
		DataTracker.P2_Festive -= 1
		
	#Resolve
	DataTracker.P1_score += DataTracker.P1_points_gained
	DataTracker.P1_points_gained = 0
	DataTracker.P2_score += DataTracker.P2_points_gained
	DataTracker.P2_points_gained = 0
	
	DataTracker.P1_resources += DataTracker.P1_resources_gained
	DataTracker.P1_resources_gained = 0
	DataTracker.P2_resources += DataTracker.P2_resources_gained
	DataTracker.P2_resources_gained = 0
	
	#resource balance
	if DataTracker.P1_resources < 0:
		DataTracker.P1_resources = 0
	if DataTracker.P2_resources < 0:
		DataTracker.P2_resources = 0
	
	#next turn // player 1
	if DataTracker.turnCount == DataTracker.finalTurn:
		get_tree().change_scene_to_file("res://Scenes/Victory Screen.tscn.tscn")
	elif DataTracker.turnCount < DataTracker.finalTurn:
		DataTracker.turnCount += 1
		get_tree().change_scene_to_file("res://Scenes/Player1.tscn")
	

	
