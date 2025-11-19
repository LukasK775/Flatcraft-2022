extends OptionButton


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	self.add_item("Survival",1)
	self.add_item("Creative",2)
	self.add_item("Hardcore",3)


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
