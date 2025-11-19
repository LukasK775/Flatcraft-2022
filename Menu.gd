extends Node2D

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
var splashTexts = {
	#Series 1
	1:"Ali Approves!",
	2:"Kieran Edition!",
	3:"Probably made by Lukas.",
	4:"Don't forget your bicycle helmet!",
	5:"Extended Edition!",
	6:"It's cool I guess...",
	7:"This better give me a good result.",
	8:"How fast will it run?",
	9:"Better than snake.",
	10:"It's done!!!",
	11:"Not on Python!",
	12:"Developer's Rushed Release!",
	13:"Look at this cool splash text!",
	14:"Castle Crashers, sometime?",
	15:"This is a randomly chosen splash message!",
	16:"It works I guess.",
	17:"Documentation completed!",
	18:"Might be something...",
	19:"Not inspired by minecraft at all! /s",
	20:"Do you approve?",
	21:"Also try Minicraft!",
	22:"Minicraft, anyone?",
	#Series 2
	23:"Super Early Release Edition.",
	24:"Because I said so.",
	25:"A work in progress (and of art!)",
	26:"Yes, Flatcraft",
	27:"Hold on, what?",
	28:"Testing testing!",
	29:"2D and Topdown.",
	30:"Inspired by Notch's Minicraft game!",
	31:"Worth an A Level.",
	32:"Getting somewhere.",
	33:"What do you think of this background?",
	#Series 3
	34:"It's a game!",
	35:"Like Minecraft, but flat.",
	36:"Be aware of FaltCarft!",
	37:"Second Edition!",
	38:"You cannot use the double gulp cup for the slurpee.",
	39:"I used to do this on a Microsoft Ergo Keyboard...",
	40:"More Splash Texts Edition!",
	41:"Literally a game.",
	42:"Super Rare Text! Not really...",
	43:"Big Floppa Support!",
	44:"How far have you gotten?",
	45:"Not enough splash texts!",
	46:"Back for more?",
	47:"One kind of a game.",
	48:"Secrets inside.",
	49:"Worlds!",
	50:"Are you ready?",
	#Series 4
	51:"Caves of the unknown.",
	52:"Very Angry.",
	53:"To the depths and to the skies!",
	54:"Extreme mode is very tough.",
	55:"Super Easy is self explanatory!",
	56:"Can you beat it in Extreme Hardcore?",
	57:"The animals are your friends.",
	58:"Becareful of Poison Water!",
	59:"Watch your stamina!",
	60:"Whats your highest score?",
	#Series 5
	61:"More Text Edition",
	62:"Gold has a purpose.",
	63:"Suit up.",
	64:"Sparkly lights.",
	65:"Iron time.",
	#Series 6
	66:"Theres a ninja behind you!",
	67:"Don't punch the cacti.",
	68:"HTML5 Support!!",
	69:"Nice.",
	70:"Beware the Air Wizard!",
	71:"Got any bonus points?",
	72:"Did you take my gemeralds?",
	73:"Apparently I'm heartless!",
	74:"Got a nice world seed?",
	75:"Brew up some potions!",
	76:"It's dark in here!",
	77:"My amethysts! Not yours!",
	78:"Armor is great!",
	79:"Hoarding apples...",
	80:"Please replant the trees.",
	81:"Yo I can't see anything.",
	82:"Better shovels drain less energy!",
	83:"Hardcore Altars are very useful.",
	84:"What? Onyx?",
	85:"Need more bonus points!",
	86:"Super Medkits to the rescue!",
	87:"The Craft of 87",
	88:"The potions... use them",
	89:"Gift boxes!!",
	90:"Get some rest with beds!",
	91:"Lots of ninjas ahead",
	92:"Not enough Gemeralds!",
	93:"Ninjas can see you at a larger range, be careful.",
	94:"Woah! Lobbers!",
	95:"Do not run into your explosions.",
	96:"All you need is armour!!",
	97:"Infinibombs!!",
	98:"Flatcraft 2 Soon.",
	99:"Hi can have ur resources",
	100:"This is the 100th message!!",
	101:"Amethyst Edition!!"
}

var SpecialEventMessages = {
	"25-12":{
		"Messages":["Merry Christmas if you celebrate it!","Hey hey it's the time to give and recieve!","Do enjoy this holly jolly day.","It's gifts day!!"],
		"Color":Color.aquamarine,
		"DateTime":"",
	},
	"31-10":{
		"Messages":["Very spooky.","Ahhhh it's spooky month!!","Jumpscared.","It's terrifying today!","Happy halloween.","Did you get tricks or treats?"],
		"Color":Color.orangered,
		"DateTime":"",
	},
	"12-5":{
		"Messages":["It's the creators birthday!!","A happy birthday to NewPuncher.","Yo happy birthday Lukas.","Celebratory day!!","help i dont want to be responsible for anything","what the hell its not my birthday??"],
		"Color":Color.blueviolet,
		"DateTime":"",
	},
	"1-4":{
		"Messages":["Have you been fooled today?","This is the last time you'll see this message... JK!","Prepare for unfunny jokes.","Whats your trick today?"],
		"Color":Color.lightgreen,
		"DateTime":"",
	},
	"25-3":{
		"Messages":["Drink a can in rememberance."],
		"Color":Color.darkred,
		"DateTime":"",
	},
	"8-4":{
		"Messages":["Rocket jumping in heaven!"],
		"Color":Color.lightblue,
		"DateTime":""
	},
}
var noise = OpenSimplexNoise.new()
var rng = RandomNumberGenerator.new()


export var OnMenu = true
export var BonusPoints = 0



func Hasher(s):
	return s.hash()
	
func _ready():
	Engine.time_scale = 1
	var dir = Directory.new()
	dir.make_dir("user://Worlds")
	randomize()
	var newText = str("[center]",splashTexts[int(rand_range(1,len(splashTexts)))].to_upper(),"[/center]")
	$Camera2D/SplashText.bbcode_text = newText
	if newText == "[center]VERY ANGRY.[/center]":
		$Camera2D/SplashText.modulate = Color(255,0,0,1)
	var gameDate = OS.get_datetime()
	var EventMessage = str(gameDate["day"],"-",gameDate["month"])
	if SpecialEventMessages.has(EventMessage):
		var SpecialInfo = SpecialEventMessages[EventMessage]
		var SpecialTexts = SpecialInfo["Messages"]
		$Camera2D/SplashText.bbcode_text = str("[center]",SpecialTexts[int(rand_range(0,len(SpecialTexts)))].to_upper(),"[/center]")
		$Camera2D/SplashText.modulate = SpecialInfo["Color"]
	randomize()
	var titleChance = int(rand_range(1,1000))
	if titleChance == 1000:
		$Camera2D/Sprite.region_rect = Rect2(Vector2(104,0.73),Vector2(102,15.8))
	else:
		$Camera2D/Sprite.region_rect = Rect2(Vector2(2.25,2.27),Vector2(100,14.5))
	var GFiles = File.new()
	if GFiles.open_compressed(str("user://playerInfo.dat"),File.READ,File.COMPRESSION_GZIP) == OK:
		var DText = GFiles.get_as_text()
		var DJson = parse_json(DText)
	randomize()
	noise.seed = randi()
	rng.seed = noise.seed
	noise.octaves = 9
	noise.period = 20.0
	noise.persistence = 0.5
	for x in range(1,150):
		for z in range(1,150):
			var factor = noise.get_noise_2d(x,z)
			if factor <= 0.19:
				$Terrain.set_cell(x,z,0)
				$Background.set_cell(x,z,1)
			if factor <= -0.09 and factor >= -0.25:
				$Terrain.set_cell(x,z,1)
				$Background.set_cell(x,z,1)
				var cactusChance = rng.randi_range(1,15)
				if cactusChance == 15:
					$Scenery.set_cell(x,z,13)
			if factor <= -0.23:
				$Background.set_cell(x,z,0)
				$Terrain.set_cell(x,z,-1)
			if factor >= 0.19:
				$Terrain.set_cell(x,z,2)
				$Background.set_cell(x,z,1)
			if $Terrain.get_cell(x,z) == 0:
				var treeChance = rng.randi_range(1,4)
				if treeChance == 4:
					$Scenery.set_cell(x,z,1)
	$Terrain.update_bitmask_region(Vector2(0,0),Vector2(150,150))
	var tween = get_node("Tweener")
	var Title2Chance = rng.randi_range(1,1000)
	if Title2Chance == 1000:
		$Camera2D/Sprite.region_rect = Rect2(105,2,101,14.801)
	while OnMenu:
		tween.interpolate_property($Camera2D, "position",
		$Camera2D.position, Vector2(rng.randi_range(550,2500),rng.randi_range(330,2500)), 25,
		Tween.TRANS_LINEAR, Tween.EASE_IN_OUT)
		tween.start()
		if OnMenu:
			yield(get_tree().create_timer(25),"timeout")
		else:
			break
	
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass


func MainMenuToggle(cond):
	$Camera2D/LoadButton.visible = cond
	$Camera2D/LoadWorldText.visible = cond
	$Camera2D/NewWorldText.visible = cond
	$Camera2D/Changelogs.visible = cond
	$Camera2D/TextureButton.visible = cond
	$Camera2D/SplashText.visible = cond
	$Camera2D/Watermark.visible = cond
	$Camera2D/Sprite.visible = cond
	
func _on_TextureButton_pressed():
	MainMenuToggle(false)
	$Camera2D/NewWorldFrame/NewWorld.popup()

var DiffIds = {
	"1":"Super Easy",
	"2":"Easy",
	"3":"Normal",
	"4":"Hard",
	"5":"Very Hard",
	"6":"Extreme"
}

var Gamemodes = {
	"1":"Survival",
	"2":"Creative",
	"3":"Hardcore"
}

func _on_LoadButton_pressed():
	MainMenuToggle(false)
	$Camera2D/LoadWorldFrame/LoadWorld.popup()
	var Dir = Directory.new()
	if Dir.open("user://Worlds") == OK:
		Dir.list_dir_begin()
		var file_name = Dir.get_next()
		while file_name != "":
			if Dir.current_is_dir() and file_name != "." and file_name != "..":
				var NewText = $Camera2D/LoadWorldFrame/LoadWorld/ScrollContainer/VBoxContainer/WorldNameLabel.duplicate()
				$Camera2D/LoadWorldFrame/LoadWorld/ScrollContainer/VBoxContainer.add_child(NewText)
				NewText.get_node("DeleteButton").connect("carrydeleteInfo", self, "delete_handle")
				var Files = File.new()
				Files.open(str("user://Worlds/",file_name,"/gameInfo.dat"),File.READ)
				var InfoText = Files.get_as_text()
				Files.close()
				var InfoDict = parse_json(InfoText)
				NewText.name = str("World_",file_name)
				NewText.RealWorldName = file_name
				NewText.text = str(file_name," | ",DiffIds[str(InfoDict["Difficulty"])]," | ",Gamemodes[str(InfoDict["Gamemode"])])
				NewText.visible = true
			file_name = Dir.get_next()

var worldNameToDel = ""

func delete_handle(n):
	worldNameToDel = n

func _on_DeleteDialog_confirmed():
	var Dir = Directory.new()
	var dirName = str("user://Worlds/",worldNameToDel,"/")
	if Dir.open(dirName) == OK:
		Dir.remove(str(dirName,"/gameData.dat"))
		Dir.remove(str(dirName,"/gameInfo.dat"))
		Dir.remove(dirName)
		$Camera2D/LoadWorldFrame/LoadWorld/ScrollContainer/VBoxContainer/.get_node(str("World_",worldNameToDel)).queue_free()
	else:
		print("Couldn't find dir!")


func _on_LoadWorld_popup_hide():
	MainMenuToggle(true)
	var LabelNodes = get_node("Camera2D/LoadWorldFrame/LoadWorld/ScrollContainer/VBoxContainer")
	for c in LabelNodes.get_children():
		if not "WorldNameLabel" in c.name:
			c.queue_free()
	
func _on_NewWorld_popup_hide():
	MainMenuToggle(true)


func _on_BackButton_pressed():
	$Camera2D/CLPanel.hide()
	MainMenuToggle(true)


func _on_Changelogs_pressed():
	MainMenuToggle(false)
	$Camera2D/CLPanel.visible = true
