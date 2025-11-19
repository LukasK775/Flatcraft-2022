extends OptionButton


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	self.add_item("Super Easy",1)
	self.add_item("Easy",2)
	self.add_item("Normal",3)
	self.add_item("Hard",4)
	self.add_item("Very Hard",5)
	self.add_item("Extreme",6)
	self.select(2)


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
