extends Button


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass

var LoadingWorld = false

func _on_LoadButton_pressed():
	var WorldN = get_parent().RealWorldName
	var SaveDir = str("user://Worlds/",WorldN)
	var worldInfo = str(SaveDir,"/gameInfo.dat")
	var Files = File.new()
	if Files.open(worldInfo,File.READ) == OK and LoadingWorld == false:
		var data_text = Files.get_as_text()
		LoadingWorld = true
		Files.close()
		var parseData = parse_json(data_text)
		var scene = preload("res://MainGame.tscn").instance()
		scene._initi([parseData["Difficulty"],parseData["Gamemode"],WorldN,false,false,0]) # init root node
		#get_tree().change_scene("res://MainGame.tscn")	
		get_node("../../../../../../../../").add_child(scene)
		get_node("../../../../../../../").queue_free()
