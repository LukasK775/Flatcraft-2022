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


func _on_CWorld_pressed():
	var WorldName = self.get_parent().get_node("WorldTXT").text
	if WorldName == "" or WorldName.format(" ","") == "":
		WorldName = "BlankWorld"
	var SeedText = self.get_parent().get_node("SeedTXT").text
	var WorldDiff = self.get_parent().get_node("DiffOptions").get_selected_id()
	var WorldGM = self.get_parent().get_node("GamemodeOptions").get_selected_id()
	var Dir = Directory.new()
	if not Dir.file_exists(str("user://Worlds/",WorldName)):
		Dir.make_dir(str("user://Worlds/",WorldName))
		var Files = File.new()
		var DirName = str("user://Worlds/",WorldName,"/gameInfo.dat")
		Files.open(DirName, File.WRITE)
		var SaveDict = {
			"Difficulty":WorldDiff,
			"Gamemode":WorldGM,
			"Version":get_node("../../../Version").text
		}
		Files.store_line(to_json(SaveDict))
		Files.close()
		var scene = preload("res://MainGame.tscn").instance()
		var hasCustomSeed = false
		if SeedText != "":
			hasCustomSeed = true
		scene._initi([WorldDiff,WorldGM,WorldName,true,hasCustomSeed,SeedText.hash()]) # init root node
		#get_tree().change_scene("res://MainGame.tscn")	
		get_node("../../../../../").add_child(scene)
		get_node("../../../../").queue_free()
	
	



