extends WindowDialog


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	var btn = self.get_close_button()
	btn.queue_free()
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

# Respawn functionality when a player presses Respawn
func _on_RespawnButton_pressed():
	get_node("../../Player").Respawn() # Call the respawn function from the player
	self.hide() # Hide the popup

