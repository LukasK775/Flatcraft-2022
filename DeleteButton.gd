extends Button


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

signal carrydeleteInfo



# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass


func _on_DeleteButton_pressed():
	emit_signal("carrydeleteInfo",self.get_parent().RealWorldName)
	get_node("../../../../../../LoadWorldFrame/DeleteDialog").popup()
	get_node("../../../../../../LoadWorldFrame/DeleteDialog").dialog_text = str("Are you sure you want to delete the world '",get_parent().RealWorldName,"'?")
