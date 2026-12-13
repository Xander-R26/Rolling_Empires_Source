extends StaticBody2D

var dragging = false
var startPos = null
var hovering = false
var slot = null

signal dragsignal;

func _ready():
	dragsignal.connect(_set_drag_pc)
	startPos = $"..".position
	
func _process(delta):
	if dragging:
		var mousepos = get_viewport().get_mouse_position()
		$"..".position = Vector2(mousepos.x, mousepos.y)

func _set_drag_pc():
	dragging=!dragging

func _on_StaticBody2D_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			emit_signal("dragsignal")
		elif event.button_index == MOUSE_BUTTON_LEFT and !event.pressed:
			emit_signal("dragsignal")
			if hovering == true:
				var slotPos = slot.global_position
				$"..".position = Vector2(slotPos.x, slotPos.y)
			elif hovering == false:
				$"..".position = Vector2(startPos.x, startPos.y)
	elif event is InputEventScreenTouch:
		if event.pressed and event.get_index() == 0:
			self.position = event.get_position()


func _on_area_2d_area_entered(area: Area2D) -> void:
	hovering = true
	slot = area

func _on_area_2d_area_exited(area: Area2D) -> void:
	hovering = false
