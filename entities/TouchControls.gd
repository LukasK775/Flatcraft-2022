extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass




#func _on_MoveUP_button_down():
	#var Ev = InputEventKey.new()
	#Ev.scancode = KEY_UP
	#Ev.pressed = true
	#Input.parse_input_event(Ev)


#func _on_MoveUP_button_up():
	#var Ev = InputEventKey.new()
	#Ev.scancode = KEY_UP
	#Ev.pressed = false
	#Input.parse_input_event(Ev)


#func _on_MoveDOWN_button_down():
#	var Ev = InputEventKey.new()
	#Ev.scancode = KEY_DOWN
	#Ev.pressed = true
	#Input.parse_input_event(Ev)


#func _on_MoveDOWN_button_up():
#	var Ev = InputEventKey.new()
	#Ev.scancode = KEY_DOWN
	#Ev.pressed = false
	#Input.parse_input_event(Ev)


#func _on_MoveRIGHT_button_down():
	#var Ev = InputEventKey.new()
	#Ev.scancode = KEY_RIGHT
	#Ev.pressed = true
	#Input.parse_input_event(Ev)


#func _on_MoveRIGHT_button_up():
	#var Ev = InputEventKey.new()
	#Ev.scancode = KEY_RIGHT
	#Ev.pressed = false
#	Input.parse_input_event(Ev)


#func _on_MoveLEFT_button_down():
	#var Ev = InputEventKey.new()
#	Ev.scancode = KEY_LEFT
#	Ev.pressed = true
	#Input.parse_input_event(Ev)


#func _on_MoveLEFT_button_up():
	#var Ev = InputEventKey.new()
	#Ev.scancode = KEY_LEFT
#	Ev.pressed = false
	#Input.parse_input_event(Ev)


func _on_XButton_button_down():
	var Ev = InputEventKey.new()
	Ev.scancode = KEY_X
	Ev.pressed = true
	Input.parse_input_event(Ev)


func _on_XButton_button_up():
	var Ev = InputEventKey.new()
	Ev.scancode = KEY_X
	Ev.pressed = false
	Input.parse_input_event(Ev)


func _on_ZButton_button_down():
	var Ev = InputEventKey.new()
	Ev.scancode = KEY_Z
	Ev.pressed = true
	Input.parse_input_event(Ev)


func _on_ZButton_button_up():
	var Ev = InputEventKey.new()
	Ev.scancode = KEY_Z
	Ev.pressed = false
	Input.parse_input_event(Ev)


func _on_CButton_button_down():
	var Ev = InputEventKey.new()
	Ev.scancode = KEY_C
	Ev.pressed = true
	Input.parse_input_event(Ev)


func _on_CButton_button_up():
	var Ev = InputEventKey.new()
	Ev.scancode = KEY_C
	Ev.pressed = false
	Input.parse_input_event(Ev)

func _on_MenuButton_button_down():
	var Ev = InputEventKey.new()
	Ev.scancode = KEY_ESCAPE
	Ev.pressed = true
	Input.parse_input_event(Ev)


func _on_MenuButton_button_up():
	var Ev = InputEventKey.new()
	Ev.scancode = KEY_ESCAPE
	Ev.pressed = false
	Input.parse_input_event(Ev)


func _on_VButton_button_down():
	var Ev = InputEventKey.new()
	Ev.scancode = KEY_V
	Ev.pressed = true
	Input.parse_input_event(Ev)


func _on_VButton_button_up():
	var Ev = InputEventKey.new()
	Ev.scancode = KEY_V
	Ev.pressed = false
	Input.parse_input_event(Ev)
