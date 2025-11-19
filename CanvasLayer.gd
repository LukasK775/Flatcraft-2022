extends CanvasLayer


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass

# A function used for redisplaying stamina from a signal.
func _on_Player_StamChanged(): 
	var Player = get_node("../Player") # Get the player
	var PStam = Player.Stamina # Check their stamina.
	if Player.PlayerEffects.has("Energy"):
		Player.Stamina = 10
		PStam = Player.Stamina
	for i in range(1,10): 
		if i <= PStam: # Show active stamina icon
			var eN = str("EG",i)
			var ENode = get_node(eN)
			ENode.texture.region = Rect2(49,29,6,6)
		else: # Show inactive/greyed stamina icon.
			var eN = str("EG",i)
			var ENode = get_node(eN)
			ENode.texture.region = Rect2(49,36,6,6)
	if PStam < 10: # Hacky fix.
		$EG10.texture.region = Rect2(49,36,6,6)
	else:
		$EG10.texture.region = Rect2(49,29,6,6)

# Used to redisplay the players health.
func _on_Player_HealthChanged():
	var Player = get_node("../Player")
	var PStam = Player.Health # Check the players health.
	for i in range(1,10): # Show this as a red heart (indication of health)
		if i <= PStam:
			var eN = str("HP",i)
			var ENode = get_node(eN)
			ENode.texture.region = Rect2(41,29,7,6)
		else: # Show this is a grey heart (indication of no health)
			var eN = str("HP",i)
			var ENode = get_node(eN)
			ENode.texture.region = Rect2(41,36,7,6)
	if PStam < 10: # Hacky fix.
		$HP10.texture.region = Rect2(41,36,7,6)
	else:
		$HP10.texture.region = Rect2(41,29,7,6)


func _on_DepoMode_pressed():
	get_node("ChestDeposit/Control").grab_focus()


func _on_StoreMode_pressed():
	get_node("ChestInventory/Control").grab_focus()


func _on_Player_StatusDisplay():
	var EffectDictionary = {
		"Energy":{
			"Color":Color.yellow,
		},
		"Regen":{
			"Name":"Regeneration",
			"Color":Color.green,
		},
		"Strength":{
			"Color":Color.red,
		},
		"Speed":{
			"Name":"Swiftness",
			"Color":Color.cyan,
		},
	}
	var EffectPanel = get_node("PotPanel/ScrollContainer/VBoxContainer")
	if not get_node("../Player").PlayerEffects.empty():
		get_node("PotPanel").visible = true
		get_node("PotPanel").show()
		for Effect in get_node("../Player").PlayerEffects.keys():
			var EffectNode = str("Effect_",Effect)
			var Duration = int(get_node("../Player").PlayerEffects[Effect])
			var EffectRealName = ""
			if EffectDictionary[Effect].has("Name"):
				EffectRealName = EffectDictionary[Effect]["Name"]
			else:
				EffectRealName = Effect
			if EffectPanel.get_node_or_null(EffectNode):
				EffectPanel.get_node(EffectNode).text = str(EffectRealName, " | ",Duration,"s")
				EffectPanel.get_node(EffectNode).modulate = EffectDictionary[Effect]["Color"]
			else:
				var NewNode = EffectPanel.get_node("EItem").duplicate()
				EffectPanel.add_child(NewNode)
				NewNode.name = str("Effect_",Effect)
				NewNode.visible = true
				NewNode.text = str(EffectRealName, " | ",Duration,"s")
				NewNode.modulate = EffectDictionary[Effect]["Color"]
	else:
		get_node("PotPanel").visible = false
		get_node("PotPanel").hide()
