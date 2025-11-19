extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"

var noise = OpenSimplexNoise.new() # Noise used for terrain generation
var rng = RandomNumberGenerator.new() # RNG used for determining world randomness.
export var OverworldBlockH = {} # Exported variables which can be modified anywhere
export var OverworldScenH = {}
export var Cave1BlockH = {}
export var Cave1ScenH = {}
export var Cave2BlockH = {}
export var Cave2ScenH = {}
export var Cave3BlockH = {}
export var Cave3ScenH = {}
export var AirScenH = {}
export var AirBlockH = {}
export (int) var AirWDefeat = false
export (Dictionary) var AirSpecial
export (Dictionary) var OverworldSpecial
export (Dictionary) var Cave1Special
export (Dictionary) var Cave2Special
export (Dictionary) var Cave3Special
export (Dictionary) var OverworldT
export (Dictionary) var OverworldB
export (Dictionary) var OverworldS
export (Dictionary) var Cave1T
export (Dictionary) var Cave1B
export (Dictionary) var Cave1S
export (Dictionary) var Cave2T
export (Dictionary) var Cave2B
export (Dictionary) var Cave2S
export (Dictionary) var Cave3T
export (Dictionary) var Cave3B
export (Dictionary) var Cave3S
export (Dictionary) var AirT
export (Dictionary) var AirB
export (Dictionary) var AirS
export (Dictionary) var OverworldE
export (Dictionary) var AirE
export (Dictionary) var Cave1E
export (Dictionary) var Cave2E
export (Dictionary) var Cave3E
export (String) var GameState
export (bool) var PlayerLoaded
export (int) var CurrentLayer = 2 #1 = Sky, 2 = Overworld, 3 = Cavern 1, 4 = Cavern 2, 5 = Cavern 3.
export (int) var Score
export (int) var ClockTime
export (int) var GameDiff
export (int) var GameGM
export (String) var WorldName
export (int) var EnemyCount = 0
export (Vector2) var SpawnPoint
signal updatePlayerUI
var Night = false
var MaxEnemies = 22
var SaveData = { # Default Save Data to remember
	"PlayerPos":Vector2(0,0),
	"AirWDefeat":false,
	"OverworldT":{},
	"OverworldB":{},
	"OverworldS":{},
	"OverworldScenH":{},
	"OverworldBlockH":{},
	"Cave1T":{},
	"Cave1B":{},
	"Cave1S":{},
	"Cave1ScenH":{},
	"Cave1BlockH":{},
	"Cave2T":{},
	"Cave2B":{},
	"Cave2S":{},
	"Cave2ScenH":{},
	"Cave2BlockH":{},
	"Cave3T":{},
	"Cave3B":{},
	"Cave3S":{},
	"Cave3ScenH":{},
	"Cave3BlockH":{},
	"OverworldSpecialData":{},
	"Cave1SpecialData":{},
	"Cave2SpecialData":{},
	"Cave3SpecialData":{},
	"PlayerHealth":10,
	"PlayerStam":10,
	"PlayerEffects":{},
	"Inventory":{},
	"Seed":0,
	"Score":0,
	"TimeAlive":0,
	"WorldClockTime":0,
	"SpawnPoint":Vector2(0,0),
}

var isCreatingNewWorld = false
var seedNumbers = 0
var usingCustomSeed = false


	
var TileLightPowers = {
	7:1.75,
}

func TouchScreenDetect():
	var is_ios = JavaScript.eval("/iPad|iPhone|iPod/.test(navigator.platform)", true)
	var is_android = JavaScript.eval("/android/i.test(navigator.userAgent)", true)
	if is_ios or is_android:
#		$TouchCont.get_node("CanvasLayer").get_node("MoveUP").visible = true
#		$TouchCont.get_node("CanvasLayer").get_node("MoveDOWN").visible = true
#		$TouchCont.get_node("CanvasLayer").get_node("MoveLEFT").visible = true
#		$TouchCont.get_node("CanvasLayer").get_node("MoveRIGHT").visible = true
		$TouchCont.get_node("CanvasLayer").get_node("ZButton").visible = true
		$TouchCont.get_node("CanvasLayer").get_node("XButton").visible = true
		$TouchCont.get_node("CanvasLayer").get_node("CButton").visible = true
		$TouchCont.get_node("CanvasLayer").get_node("MenuButton").visible = true
		$TouchCont.get_node("CanvasLayer").get_node("VButton").visible = true
		$CanvasLayer.get_node("Inv").rect_scale = Vector2(1.8,1.8)
		$CanvasLayer.get_node("Crafting").rect_position = Vector2(25.736,250)
		$CanvasLayer.get_node("Crafting").rect_scale = Vector2(1.6,1.6)
		$TouchCont.get_node("CanvasLayer/Virtual joystick").visible = true
	else:
#		$TouchCont.get_node("CanvasLayer").get_node("MoveUP").visible = false
#		$TouchCont.get_node("CanvasLayer").get_node("MoveDOWN").visible = false
#		$TouchCont.get_node("CanvasLayer").get_node("MoveLEFT").visible = false
#		$TouchCont.get_node("CanvasLayer").get_node("MoveRIGHT").visible = false
		$TouchCont.get_node("CanvasLayer").get_node("ZButton").visible = false
		$TouchCont.get_node("CanvasLayer").get_node("XButton").visible = false
		$TouchCont.get_node("CanvasLayer").get_node("CButton").visible = false
		$TouchCont.get_node("CanvasLayer").get_node("MenuButton").visible = false
		$TouchCont.get_node("CanvasLayer").get_node("VButton").visible = false
		$TouchCont.get_node("CanvasLayer/Virtual joystick").visible = false

func ApplyLight(TileID,xPos,yPos): # Applies light for torches and other light sources
	var newLight = $Player.get_node("Light2D").duplicate()
	newLight.position = $Scenery.map_to_world(Vector2(xPos,yPos))
	newLight.position += Vector2(8,8)
	newLight.texture_scale = 0.2*TileLightPowers[TileID]
	newLight.name = str("Light-",xPos,"-",yPos)
	$LightSources.add_child(newLight)

func AttemptAcornGrow(xPos,yPos): # Used to turn acorns into trees
	randomize()
	rng.seed = randi()
	var waitTime = rng.randi_range(30,90)
	yield(get_tree().create_timer(waitTime),"timeout")
	if $Scenery.get_cell(xPos,yPos) == 8:
		$Scenery.set_cell(xPos,yPos,1)
		OverworldS[str(xPos,"-",yPos)] = 1
		var CoOrd = str(xPos,"-",yPos)
		OverworldScenH[CoOrd] = rng.randi_range(15,25)

func AttemptCactiGrow(xPos,yPos): # Used to turn acorns into trees
	randomize()
	rng.seed = randi()
	var waitTime = rng.randi_range(50,120)
	yield(get_tree().create_timer(waitTime),"timeout")
	if $Scenery.get_cell(xPos,yPos) == 14:
		$Scenery.set_cell(xPos,yPos,13)
		OverworldS[str(xPos,"-",yPos)] = 13
		var CoOrd = str(xPos,"-",yPos)
		OverworldScenH[CoOrd] = rng.randi_range(5,14)

func ApplyWater(xPos,yPos): # Used for water handling.
	if $Background.get_cell(xPos+1,yPos) == 0 and $Background.get_cell(xPos,yPos) == 3:
		yield(get_tree().create_timer(0.3),"timeout")
		if $Background.get_cell(xPos,yPos) == 3:
			$Background.set_cell(xPos,yPos,0)
			var _WaterPos = Vector2(xPos+1,yPos)
			UpdateTerrain("Background",xPos,yPos)
			ApplyWater(xPos+1,yPos)
			ApplyWater(xPos,yPos+1)
			ApplyWater(xPos-1,yPos)
			ApplyWater(xPos,yPos-1)
	if $Background.get_cell(xPos,yPos+1) == 0 and $Background.get_cell(xPos,yPos) == 3:
		yield(get_tree().create_timer(0.3),"timeout")
		if $Background.get_cell(xPos,yPos) == 3:
			$Background.set_cell(xPos,yPos,0)
			var _WaterPos = Vector2(xPos,yPos+1)
			UpdateTerrain("Background",xPos,yPos)
			ApplyWater(xPos+1,yPos)
			ApplyWater(xPos,yPos+1)
			ApplyWater(xPos-1,yPos)
			ApplyWater(xPos,yPos-1)
	if $Background.get_cell(xPos-1,yPos) == 0 and $Background.get_cell(xPos,yPos) == 3:
		yield(get_tree().create_timer(0.3),"timeout")
		if $Background.get_cell(xPos,yPos) == 3:
			$Background.set_cell(xPos,yPos,0)
			var _WaterPos = Vector2(xPos-1,yPos)
			UpdateTerrain("Background",xPos,yPos)
			ApplyWater(xPos+1,yPos)
			ApplyWater(xPos,yPos+1)
			ApplyWater(xPos-1,yPos)
			ApplyWater(xPos,yPos-1)
	if $Background.get_cell(xPos,yPos-1) == 0 and $Background.get_cell(xPos,yPos) == 3:
		yield(get_tree().create_timer(0.3),"timeout")
		if $Background.get_cell(xPos,yPos) == 3:
			$Background.set_cell(xPos,yPos,0)
			UpdateTerrain("Background",xPos,yPos)
			ApplyWater(xPos+1,yPos)
			ApplyWater(xPos,yPos+1)
			ApplyWater(xPos-1,yPos)
			ApplyWater(xPos,yPos-1)

	#var TerrainDict = SaveKeys[CurrentLayer][0]
	#var BGDict = SaveKeys[CurrentLayer][1]
	#var ScenDict = SaveKeys[CurrentLayer][2]
	#var SaveN1 = SaveKeys[CurrentLayer][3]
	#var SaveN2 = SaveKeys[CurrentLayer][4]
	#var SaveN3 = SaveKeys[CurrentLayer][5]
	#for x in range(1,150):
		#for z in range(1,150):
			#TerrainDict[str(x,"-",z)] = $Terrain.get_cell(x,z)
			#if $Background.get_cell(x,z) != -1:
				#BGDict[str(x,"-",z)] = $Background.get_cell(x,z)
			#ScenDict[str(x,"-",z)] = $Scenery.get_cell(x,z)
	#SaveData[SaveN1] = TerrainDict
	#SaveData[SaveN2] = BGDict
	#SaveData[SaveN3] = ScenDict

# Used to let the game know we've changed a tile and save it.
func UpdateTerrain(TerrainName,xPos,yPos,extraData={}):
	var TNode = get_node(TerrainName)
	var CurrentDict = {}
	var SaveKey = ""
	var _newDict = {}
	var SpecialDict = {}
	if TerrainName == "Terrain": # Terrain Information
		if CurrentLayer == 1:
			CurrentDict = AirT
			SaveKey = "AirT"
			SpecialDict = AirSpecial
		if CurrentLayer == 2:
			CurrentDict = OverworldT
			SaveKey = "OverworldT"
			SpecialDict = OverworldSpecial
		if CurrentLayer == 3:
			CurrentDict = Cave1T
			SaveKey = "Cave1T"
			SpecialDict = Cave1Special
		if CurrentLayer == 4:
			CurrentDict = Cave2T
			SaveKey = "Cave2T"
			SpecialDict = Cave2Special
		if CurrentLayer == 5:
			CurrentDict = Cave3T
			SaveKey = "Cave3T"
			SpecialDict = Cave3Special
	if TerrainName == "Background": # Background Information
		if CurrentLayer == 1:
			CurrentDict = AirB
			SaveKey = "AirB"
			SpecialDict = AirSpecial
		if CurrentLayer == 2:
			CurrentDict = OverworldB
			SaveKey = "OverworldB"
			SpecialDict = OverworldSpecial
		if CurrentLayer == 3:
			CurrentDict = Cave1B
			SaveKey = "Cave1B"
			SpecialDict = Cave1Special
		if CurrentLayer == 4:
			CurrentDict = Cave2B
			SaveKey = "Cave2B"
			SpecialDict = Cave2Special
		if CurrentLayer == 5:
			CurrentDict = Cave3B
			SaveKey = "Cave3B"
			SpecialDict = Cave3Special
	if TerrainName == "Scenery": # Scenery Information
		if CurrentLayer == 1:
			CurrentDict = AirS
			SaveKey = "AirS"
			SpecialDict = AirSpecial
		if CurrentLayer == 2:
			CurrentDict = OverworldS
			SaveKey = "OverworldS"
			SpecialDict = OverworldSpecial
		if CurrentLayer == 3:
			CurrentDict = Cave1S
			SaveKey = "Cave1S"
			SpecialDict = Cave1Special
		if CurrentLayer == 4:
			CurrentDict = Cave2S
			SaveKey = "Cave2S"
			SpecialDict = Cave2Special
		if CurrentLayer == 5:
			CurrentDict = Cave3S
			SaveKey = "Cave3S"
			SpecialDict = Cave3Special
	var _SaveKeys = {
		1:[AirT,AirB,AirS,"AirT","AirB","AirS"],
		2:[OverworldT,OverworldB,OverworldS,"OverworldT","OverworldB","OverworldS"],
		3:[Cave1T,Cave1B,Cave1S,"Cave1T","Cave1B","Cave1S"],
	}
	AttemptGrassGrow(xPos,yPos)
	if TNode.get_cell(xPos,yPos) == -1:
		CurrentDict.erase(str(xPos,"-",yPos))
		if TNode.name == "Scenery":
			if SpecialDict.has(str(xPos,"-",yPos)):
				SpecialDict.erase(str(xPos,"-",yPos))
			var lightName = str("LightSources/Light-",xPos,"-",yPos)
			if get_node_or_null(lightName):
				get_node(lightName).queue_free()
	else:
		CurrentDict[str(xPos,"-",yPos)] = TNode.get_cell(xPos,yPos)
	if TNode.name == "Scenery":
		if TNode.get_cell(xPos,yPos) == 7:
			ApplyLight(7,xPos,yPos)
		if TNode.get_cell(xPos,yPos) == 8:
			AttemptAcornGrow(xPos,yPos)
		if TNode.get_cell(xPos,yPos) == 14:
			AttemptCactiGrow(xPos,yPos)
	if TNode.name == "Background" and TNode.get_cell(xPos,yPos) == 3:
		ApplyWater(xPos,yPos)
	if not extraData.empty():
		SpecialDict[str(xPos,"-",yPos)] = extraData
	SaveData[SaveKey] = CurrentDict
	
func AttemptGrassGrow(tileX,tileY):
	if $Scenery.get_cell(tileX,tileY) != 3 and $Scenery.get_cell(tileX,tileY) != 4 and $Background.get_cell(tileX,tileY) == 1 and $Terrain.get_cell(tileX,tileY) == -1:
		yield(get_tree().create_timer(rng.randi_range(20,40)),"timeout")
		if $Background.get_cell(tileX,tileY) == 1 and CurrentLayer == 2 and $Scenery.get_cell(tileX,tileY) != 3 and $Scenery.get_cell(tileX,tileY) != 4:
			$Terrain.set_cell(tileX,tileY,0)
			OverworldT[str(tileX,"-",tileY)] = 0
			$Terrain.update_bitmask_region(Vector2(0,0),Vector2(150,150))

# Check for tiles in a list.
func checkSquareAreaList(tile_id,tile_posx,tile_posy,tilerange,tileType):
	var NearbyCount = 0
	var DictsToUse = { # Used to compare dictionaries instead of tilesets.
		1:{
			"TNode":Cave1T,
			"SNode":Cave1S
		},
		2:{
			"TNode":Cave2T,
			"SNode":Cave2S
		},
		3:{
			"TNode":Cave3T,
			"SNode":Cave3S
		},
	}
	tile_posx -= floor(tilerange/2)
	tile_posy -= floor(tilerange/2)
	var tileDict = DictsToUse[tileType]["TNode"]
	var scenDict = DictsToUse[tileType]["SNode"]
	for x in range(1,tilerange): # Check in a square radius given by the function
		for z in range(1,tilerange):
			var CoOrd = str(tile_posx+x,"-",tile_posy+z)
			if tileDict.has(CoOrd) and int(tileDict[CoOrd]) == tile_id:
				NearbyCount += 1
			if tileDict.has(CoOrd) and int(tileDict[CoOrd]) != tile_id:
				NearbyCount -= 1
			if scenDict.has(CoOrd) and int(scenDict[CoOrd]) == 3: # We do not want entrances nearby each other.
				NearbyCount -= 5
	return NearbyCount # Return this value

func checkSquareArea(tile_id,tile_posx,tile_posy,tilerange,tileNode): # Check a square area if there should be a cavern entrance or not
	var NearbyCount = 0
	tile_posx -= floor(tilerange/2)
	tile_posy -= floor(tilerange/2)
	for x in range(1,tilerange):
		for z in range(1,tilerange):
			if tileNode.get_cell(tile_posx+x,tile_posy+z) == tile_id: # If its the desired tile, add 1
				NearbyCount += 1
			if tileNode.get_cell(tile_posx+x,tile_posy+z) != tile_id: # If there is not the desired tile, take away 1
				NearbyCount -= 1
			if $Scenery.get_cell(tile_posx+x,tile_posy+z) == 3: # If there is already a cavern entrance, reduce by 5 to minimise cavern entrances
				NearbyCount -= 5
	return NearbyCount

# Called when the node enters the scene tree for the first time.

func AttemptEnemySpawn(): # Used for trying to spawn in enemies. 
	if CurrentLayer == 2 and Night == true or CurrentLayer > 2 and get_tree().paused == false:
		var validSpace = false
		var Attempts = 3 # The algo will have 3 tries so as to not use up too much memory
		var newSpace = Vector2(0,0)
		var BlacklistedTiles = {
			"Terrain":{
				2:true, # Stone
				3:true, # Air Wizard Stone
				5:true # Invisible Wall
			},
			"Background":{
				-1:true, # Nothing
				0:true, # Water
				4:true, # Poison Water
				6:true, # Wood Flooring
			}
				
		}
		while Attempts > 0 and validSpace == false:
			var playerTilePos = $Scenery.world_to_map($Player.global_position)
			var randomChoice = playerTilePos + Vector2(rng.randi_range(-50,50),rng.randi_range(-50,50)) # Get a random position based on the player
			if randomChoice.x >= -15 and randomChoice.x <= 15:
				if randomChoice.x  < 0:
					randomChoice.x -= 25
				else:
					randomChoice.x  += 25
			if randomChoice.y >= -15 and randomChoice.y <= 15:
				if randomChoice.y  < 0:
					randomChoice.y -= 25
				else:
					randomChoice.y  += 25
			var realSpace = $Scenery.map_to_world(randomChoice)
			if $Terrain.get_cell(randomChoice.x,randomChoice.y) != 2 and $Scenery.get_cell(randomChoice.x,randomChoice.y) == -1 and not BlacklistedTiles["Background"].has($Background.get_cell(randomChoice.x,randomChoice.y)) and not BlacklistedTiles["Terrain"].has($Terrain.get_cell(randomChoice.x,randomChoice.y)) and realSpace.distance_to($Player.global_position) >= 100:
				newSpace = randomChoice
				validSpace = true
			else:
				Attempts -= 1
		if validSpace and EnemyCount < MaxEnemies:
			var Enemies = {
				1:["Zombie1E","Skeleton1E"],
				2:["Zombie1E","Skeleton1E","Slime"],
				3:["Zombie1E","Skeleton1E","Slime"],
				4:["Zombie2E","Skeleton2E","Slime2","Lobber"],
				5:["Zombie3E","Ninja","Slime3","Lobber2"]
			}
			var chosenEnemyName = Enemies[CurrentLayer][rng.randi_range(0,len(Enemies[CurrentLayer])-1)]
			var newEnemy = load(str("res://entities/",chosenEnemyName,".tscn")).instance() # Spawn in our enemy.
			add_child(newEnemy)
			newEnemy.global_position = $Scenery.map_to_world(newSpace)+Vector2(8,8)
			newEnemy.SpawnedLayer = CurrentLayer
			newEnemy.velocity = Vector2.ZERO
			EnemyCount += 1 # Increase so we know when we reach our limit

func GenTerrain(terrainType):
	if terrainType == "Air": # Air Layer Gen
		for x in range(1,150):
				for z in range(1,150):
					var factor = noise.get_noise_2d(x,z)
					var CoOrd = str(x,"-",z)
					AirB[CoOrd] = 5
					if factor <= 0.19: # Cloud Block
						AirT[CoOrd] = 4
					if factor <= -0.23: # Invisible Wall
						AirT[CoOrd] = 5
					if not AirT.has(CoOrd): # If there is no invis wall, add one.
						AirT[CoOrd] = 5
	if terrainType == "Overworld": # Overworld layer Gen
		for x in range(1,150):
				for z in range(1,150):
					var factor = noise.get_noise_2d(x,z)
					if factor <= 0.19:
						$Terrain.set_cell(x,z,0)
						$Background.set_cell(x,z,1)
						OverworldT[str(x,"-",z)] = 0
						OverworldB[str(x,"-",z)] = 1
					if factor <= -0.09 and factor >= -0.24:
						$Terrain.set_cell(x,z,1)
						$Background.set_cell(x,z,1)
						OverworldT[str(x,"-",z)] = 1
						OverworldB[str(x,"-",z)] = 1
						var CactC = rng.randi_range(1,15)
						if CactC == 15:
							var CoOrd = str(x,"-",z)
							$Scenery.set_cell(x,z,13)
							OverworldS[CoOrd] = 13
							OverworldScenH[CoOrd] = rng.randi_range(5,14)
					if factor <= -0.23:
						$Background.set_cell(x,z,0)
						$Terrain.set_cell(x,z,-1)
						$Scenery.set_cell(x,z,-1)
						OverworldB[str(x,"-",z)] = 0
						OverworldT[str(x,"-",z)] = -1
						var CoOrd = str(x,"-",z)
						if OverworldS.has(CoOrd):
							OverworldS.erase(CoOrd)
							OverworldScenH.erase(CoOrd)
					if factor >= 0.19:
						$Terrain.set_cell(x,z,2)
						var CoOrd = str(x,"-",z)
						OverworldBlockH[CoOrd] = 50
						$Background.set_cell(x,z,1)
						OverworldB[str(x,"-",z)] = 1
						OverworldT[str(x,"-",z)] = 2
					if $Terrain.get_cell(x,z) == 0:
						var treeChance = rng.randi_range(1,4)
						if treeChance == 4:
							$Scenery.set_cell(x,z,1)
							OverworldS[str(x,"-",z)] = 1
							var CoOrd = str(x,"-",z)
							OverworldScenH[CoOrd] = rng.randi_range(15,25)
	if terrainType == "Cave1":
		for x in range(1,150):
				for z in range(1,150):
					var factor = noise.get_noise_2d(x*2,z*2)
					if factor < 0.05:
						Cave1B[str(x,"-",z)] = 2 # Set to cave BG
						var OreChance = rng.randi_range(1,10)
						if OreChance == 10: # 10% Iron ore chance
							Cave1S[str(x,"-",z)] = 5 # Spawn a iron ore tile
							Cave1ScenH[str(x,"-",z)] = 35 # Give it 35 hit points.
					if factor >= 0.05:
						var CoOrd = str(x,"-",z)
						Cave1BlockH[CoOrd] = 50
						Cave1B[str(x,"-",z)] = 2
						Cave1T[str(x,"-",z)] = 2
	if terrainType == "Cave2":
		for x in range(1,150):
				for z in range(1,150):
					var factor = noise.get_noise_2d(x*2,z*2)
					if factor <= -0.1: # Water generation
						Cave2T[str(x,"-",z)] = -1 # Remove any terrain
						Cave2B[str(x,"-",z)] = 0
					if factor >= -0.1: # Dirt floor
						Cave2B[str(x,"-",z)] = 2 # Add the dirt floor
						var OreChance = rng.randi_range(1,10)
						if OreChance == 10: # 10% Gold ore chance
							Cave2S[str(x,"-",z)] = 16 # Spawn a gold ore tile
							Cave2ScenH[str(x,"-",z)] = 45 # Give it 45 HP
					if factor >= 0.2: # Stone Terrain
						var CoOrd = str(x,"-",z)
						Cave2BlockH[CoOrd] = 50
						Cave2S[str(x,"-",z)] = -1
						Cave2B[str(x,"-",z)] = 2
						Cave2T[str(x,"-",z)] = 2
					
	if terrainType == "Cave3":
		for x in range(1,150):
				for z in range(1,150):
					var factor = noise.get_noise_2d(x*2,z*2)
					if factor <= 0.03:
						Cave3B[str(x,"-",z)] = 2 # Dirt BG
						var OreChance = rng.randi_range(1,50)
						if OreChance <= 2: # Low chance for Amethyst
							Cave3S[str(x,"-",z)] = 17 
							Cave3ScenH[str(x,"-",z)] = 65 # Give the ore 65 HP
						if OreChance >= 48: # Low Chance for Gemerald
							Cave3S[str(x,"-",z)] = 18
							Cave3ScenH[str(x,"-",z)] = 55 # Give the ore 55 HP
					if factor >= 0.03: # Stone Tiles
						var CoOrd = str(x,"-",z)
						Cave3BlockH[CoOrd] = 50
						Cave3B[str(x,"-",z)] = 2
						Cave3T[str(x,"-",z)] = 2
					if factor >= 0.14: # Poison Water Tiles
						Cave3T[str(x,"-",z)] = -1
						Cave3B[str(x,"-",z)] = 4

func CleanOutArea(TerrainType,cx,cz,trange):
	if TerrainType == "Cave1":
		cx = floor(cx - trange/2)
		cz = floor(cz - trange/2)
		for x in range(0,trange):
			for z in range(0,trange):
				if Cave1S.has([str(cx+x,"-",cz+z)]) and Cave1S[str(cx+x,"-",cz+z)] != 4 and Cave1S[str(cx+x,"-",cz+z)] != 3:
					Cave1T[str(cx+x,"-",cz+z)] = -1
					Cave1B[str(cx+x,"-",cz+z)] = 2
				if not Cave1S.has([str(cx+x,"-",cz+z)]):
					Cave1T[str(cx+x,"-",cz+z)] = -1
					Cave1B[str(cx+x,"-",cz+z)] = 2
	if TerrainType == "Cave2":
		cx = floor(cx - trange/2)
		cz = floor(cz - trange/2)
		for x in range(0,trange):
			for z in range(0,trange):
				if Cave2S.has([str(cx+x,"-",cz+z)]) and Cave2S[str(cx+x,"-",cz+z)] != 4 and Cave2S[str(cx+x,"-",cz+z)] != 3:
					Cave2T[str(cx+x,"-",cz+z)] = -1
					Cave2B[str(cx+x,"-",cz+z)] = 2
				if not Cave2S.has([str(cx+x,"-",cz+z)]):
					Cave2T[str(cx+x,"-",cz+z)] = -1
					Cave2B[str(cx+x,"-",cz+z)] = 2
	if TerrainType == "Cave3":
		cx = floor(cx - trange/2)
		cz = floor(cz - trange/2)
		for x in range(0,trange):
			for z in range(0,trange):
				if Cave3S.has([str(cx+x,"-",cz+z)]) and Cave3S[str(cx+x,"-",cz+z)] != 4:
					Cave3T[str(cx+x,"-",cz+z)] = -1
					Cave3B[str(cx+x,"-",cz+z)] = 2
				if not Cave3S.has([str(cx+x,"-",cz+z)]):
					Cave3T[str(cx+x,"-",cz+z)] = -1
					Cave3B[str(cx+x,"-",cz+z)] = 2

var NoneE = {}
var EnemyDicts = {
		0:NoneE,
		1:AirE,
		2:OverworldE,
		3:Cave1E,
		4:Cave2E,
		5:Cave3E
	}
var EDictNames = {
	0:"NoneE",
	1:"AirE",
	2:"OverworldE",
	3:"Cave1E",
	4:"Cave2E",
	5:"Cave3E"
}		

func strToVector2(string):
	if typeof(string) != TYPE_VECTOR2:
		var newV2 = string.split(",")
		var playerCoX = float(newV2[0].replace("(",""))
		var playerCoY = float(newV2[1].replace(")",""))
		return Vector2(playerCoX,playerCoY)
	else:
		return string

func LoadNewArea(AreaType,LayerID):
	$Terrain.clear()
	$Scenery.clear()
	$Background.clear()
	for n in $LightSources.get_children():
		$LightSources.remove_child(n)
		n.queue_free()
	var EnDict = get(EDictNames[CurrentLayer])
	if CurrentLayer != 1:
		for n in get_children():
			if n.name == "Enemy":
				pass
			if "Enemy" in n.name and n.get("SpawnedLayer") != LayerID:
				EnDict[EnDict.size()+1] = {
					"EnemyName":n.EnemyName,
					"Health":n.Health,
					"Pos":n.position,
					"Layer":CurrentLayer,
				}
	EnemyCount = 0
	CurrentLayer = LayerID
	var EnemyPaths = {
		"AirWizard":"res://entities/AirWizard.tscn",
		"Zombie1":"res://entities/Zombie1E.tscn",
		"Zombie2":"res://entities/Zombie2E.tscn",
		"Zombie3":"res://entities/Zombie3E.tscn",
		"Skeleton1":"res://entities/Skeleton1E.tscn",
		"Skeleton2":"res://entities/Skeleton2E.tscn",
		"Ninja":"res://entities/Ninja.tscn",
		"Slime":"res://entities/Slime.tscn",
		"Slime2":"res://entities/Slime2.tscn",
		"Slime3":"res://entities/Slime3.tscn",
		"Lobber":"res://entities/Lobber.tscn",
		"Lobber2":"res://entities/Lobber2.tscn",
	}
	var newEnDict = get(EDictNames[LayerID])
	if not newEnDict.empty() and CurrentLayer != 1:
		for Ekey in newEnDict.keys():
			var enName = newEnDict[Ekey]["EnemyName"]
			var enemyNode = load(EnemyPaths[enName])
			var EInst = enemyNode.instance()
			EInst.Health = newEnDict[Ekey]["Health"]
			EInst.position = strToVector2(newEnDict[Ekey]["Pos"])
			EInst.SpawnedLayer = newEnDict[Ekey]["Layer"]
			EInst.velocity = Vector2.ZERO
			add_child(EInst)
			EnemyCount += 1
			if EInst.position[0] <= 14:
				EInst.Health = 0
	newEnDict.clear()
	if AreaType == "Air":
		CurrentLayer = 1
		$CanvasModulate.visible = true
		$CaveModulate.visible = false
		for x in range(1,150):
			for z in range(1,150):
				if AirT.has(str(x,"-",z)):
					$Terrain.set_cell(x,z,AirT[str(x,"-",z)])
				if AirB.has(str(x,"-",z)):
					$Background.set_cell(x,z,AirB[str(x,"-",z)])
				if AirS.has(str(x,"-",z)):
					$Scenery.set_cell(x,z,AirS[str(x,"-",z)])
					if AirS[str(x,"-",z)] == 7:
						ApplyLight(7,x,z)
		#if typeof(AirWHealth) == TYPE_BOOL:
			#AirWHealth = 300
		if not AirWDefeat:
			var AirWiz = load("res://entities/AirWizard.tscn").instance()
			AirWiz.SpawnedLayer = CurrentLayer
			add_child(AirWiz)
			while not PlayerLoaded:
				yield(get_tree().create_timer(0.01),"timeout")
			AirWiz.global_position = $Player.global_position + Vector2(0,-30)
			var DiffHealths = AirWiz.DiffHealths
			AirWiz.Health = DiffHealths[int(GameDiff)]
			if int(GameGM) == 3:
				AirWiz.Health *= 2
			#print(AirWiz, AirWiz.global_position, $Player.global_position)
	if AreaType == "Overworld":
		CurrentLayer = 2
		$CanvasModulate.visible = true
		$CaveModulate.visible = false
		for x in range(1,150):
			for z in range(1,150):
				if OverworldT.has(str(x,"-",z)):
					$Terrain.set_cell(x,z,OverworldT[str(x,"-",z)])
				if OverworldB.has(str(x,"-",z)):
					$Background.set_cell(x,z,OverworldB[str(x,"-",z)])
					if OverworldB[(str(x,"-",z))] == 1:
						AttemptGrassGrow(x,z)
				if OverworldS.has(str(x,"-",z)):
					$Scenery.set_cell(x,z,OverworldS[str(x,"-",z)])
					if OverworldS[str(x,"-",z)] == 7:
						ApplyLight(7,x,z)
					if OverworldS[str(x,"-",z)] == 8:
						AttemptAcornGrow(x,z)
					if OverworldS[str(x,"-",z)] == 14:
						AttemptCactiGrow(x,z)
		for x in range(1,150):
			for z in range(1,150):
				if $Background.get_cell(x,z) == 3:
					ApplyWater(x,z)
	if AreaType == "Cave1":
		CurrentLayer = 3
		$CanvasModulate.visible = false
		$CaveModulate.visible = true
		for x in range(1,150):
			for z in range(1,150):
				if Cave1T.has(str(x,"-",z)):
					$Terrain.set_cell(x,z,Cave1T[str(x,"-",z)])
				if Cave1B.has(str(x,"-",z)):
					$Background.set_cell(x,z,Cave1B[str(x,"-",z)])
				if Cave1S.has(str(x,"-",z)):
					$Scenery.set_cell(x,z,Cave1S[str(x,"-",z)])
					if Cave1S[str(x,"-",z)] == 7:
						ApplyLight(7,x,z)
	if AreaType == "Cave2":
		CurrentLayer = 4
		$CanvasModulate.visible = false
		$CaveModulate.visible = true
		for x in range(1,150):
			for z in range(1,150):
				if Cave2T.has(str(x,"-",z)):
					$Terrain.set_cell(x,z,Cave2T[str(x,"-",z)])
				if Cave2B.has(str(x,"-",z)):
					$Background.set_cell(x,z,Cave2B[str(x,"-",z)])
				if Cave2S.has(str(x,"-",z)):
					$Scenery.set_cell(x,z,Cave2S[str(x,"-",z)])
					if Cave2S[str(x,"-",z)] == 7:
						ApplyLight(7,x,z)
	if AreaType == "Cave3":
		CurrentLayer = 5
		$CanvasModulate.visible = false
		$CaveModulate.visible = true
		for x in range(1,150):
			for z in range(1,150):
				if Cave3T.has(str(x,"-",z)):
					$Terrain.set_cell(x,z,Cave3T[str(x,"-",z)])
				if Cave3B.has(str(x,"-",z)):
					$Background.set_cell(x,z,Cave3B[str(x,"-",z)])
				if Cave3S.has(str(x,"-",z)):
					$Scenery.set_cell(x,z,Cave3S[str(x,"-",z)])
					if Cave3S[str(x,"-",z)] == 7:
						ApplyLight(7,x,z)
	$Terrain.update_bitmask_region(Vector2(0,0),Vector2(150,150))

var TravelDict = {
	1:"Air",
	2:"Overworld",
	3:"Cave1",
	4:"Cave2",
	5:"Cave3"
}

func _ready():
	TouchScreenDetect()
	$Player.connect("TileUpdated", self, "UpdateTerrain")
	$Player.connect("LevelChange", self, "LoadNewArea")
	var btn = get_node("CanvasLayer/DeathWindow2").get_close_button()
	btn.visible = false
	if isCreatingNewWorld:
		randomize() # Randomise the world RNG if no seed is being used
		if not usingCustomSeed:
			noise.seed = randi()
		else:
			noise.seed = seedNumbers
		rng.seed = noise.seed
		noise.octaves = 16
		noise.period = 20.0
		noise.persistence = 0.5
		GenTerrain("Overworld")
		GenTerrain("Cave1")
		GenTerrain("Cave2")
		GenTerrain("Cave3")
		GenTerrain("Air")
		for x in range(1,150): # Check the entire map (150x150 tiles)
			for z in range(1,150):
				var CoOrd =  str(x,"-",z) # Easier use
				if $Terrain.get_cell(x,z) == 2:
					var Nearby = checkSquareArea(2,x,z,5,$Terrain) # How nearby is the cavern entrance to stone tiles?
					if Nearby >= 10:
						var CaveDownChance = rng.randi_range(1,70) # Get a random number to determine if theres a cavern entrance or not.
						if CaveDownChance == 70:
							$Terrain.set_cell(x,z,-1)
							OverworldT[str(x,"-",z)] = -1 # Remembering the changes
							$Scenery.set_cell(x,z,3)
							OverworldS[str(x,"-",z)] = 3
							Cave1S[str(x,"-",z)] = 4
							CleanOutArea("Cave1",x,z,3) # Clean up a square radius to allow the player some space
				if $Terrain.get_cell(x,z) != 2 and $Terrain.get_cell(x,z) != 4 and $Scenery.get_cell(x,z) != 3 and $Scenery.get_cell(x,z) != 4:
					var SkyLairChance = rng.randi_range(1,500)
					if SkyLairChance == 500:
						var NearbyCount = 0
						for poX in range(-1,2): # Generating the Walls around the Air Wizard Layer
							for poZ in range(-1,2):
								var ACoOrd = str(x+poX,"-",z+poZ) # For easier use.
								$Terrain.set_cell(x+poX,z+poZ,3)
								OverworldT[ACoOrd] = 3 # Remembering the changes made
								OverworldBlockH[ACoOrd] = 125
								$Background.set_cell(x+poX,z+poZ,1)
								OverworldB[ACoOrd] = 1
								$Scenery.set_cell(x+poX,z+poZ,-1)
								OverworldS[ACoOrd] = -1
						for poX in range(-2,3): # Do a loop which gives the lair a radius of dirt tiles incase it is inaccessible from water
							for poZ in range(-2,3):
								var ACoOrd = str(x+poX,"-",z+poZ)
								if $Background.get_cell(x+poX,z+poZ) == 0:
									$Background.set_cell(x+poX,z+poZ,1)
									OverworldB[ACoOrd] = 0
						$Scenery.set_cell(x,z,4) # A way for the player to get back
						$Background.set_cell(x,z,1)
						$Terrain.set_cell(x,z,-1)
						OverworldS[str(x,"-",z)] = 4
						OverworldB[str(x,"-",z)] = 1
						OverworldT[str(x,"-",z)] = -1
						for coX in range(-1,2): # Some areas may be desolate, so we need to give some space.
							for coY in range(-1,2):
								var ACoOrd = str(x+coX,"-",z+coY)
								AirT[ACoOrd] = 4
						AirS[str(x,"-",z)] = 3
						$Terrain.update_bitmask_region(Vector2(0,0),Vector2(150,150))
				if Cave1T.has(CoOrd) and int(Cave1T[CoOrd]) == 2: # Cavern Layer 2 Generation
					var Nearby = checkSquareAreaList(2,x,z,5,1) # Check nearby tiles
					if Nearby >= 10: 
						var CaveDownChance = rng.randi_range(1,60)
						if CaveDownChance == 60:
							Cave1T[str(x,"-",z)] = -1 # Modify game data so that this is remembered
							Cave1S[str(x,"-",z)] = 3
							Cave2S[str(x,"-",z)] = 4
							CleanOutArea("Cave2",x,z,3) # Give a square area which the player can roam around if there is none.
				if Cave2T.has(CoOrd) and int(Cave2T[CoOrd]) == 2: # Cavern Layer 3 Generation
					var Nearby = checkSquareAreaList(2,x,z,5,2) # Check nearby tiles
					if Nearby >= 10:
						var CaveDownChance = rng.randi_range(1,60)
						if CaveDownChance == 60:
							Cave2T[str(x,"-",z)] = -1 # Modify game data so that this is remembered
							Cave2S[str(x,"-",z)] = 3
							Cave3S[str(x,"-",z)] = 4
							CleanOutArea("Cave3",x,z,3) # Give a square area which the player can roam around if there is none.
		$Terrain.update_bitmask_region(Vector2(0,0),Vector2(150,150)) # Update bitmasks so the tiles look as though they should.
		SaveData["OverworldScenH"] = OverworldScenH # We save all these values so that when the player loads back its there
		SaveData["OverworldBlockH"] = OverworldBlockH
		SaveData["Seed"] = rng.seed
		SaveData["OverworldT"] = OverworldT
		SaveData["OverworldB"] = OverworldB
		SaveData["OverworldS"] = OverworldS
		SaveData["OverworldSP"] = OverworldSpecial
		SaveData["Cave1T"] = Cave1T
		SaveData["Cave1B"] = Cave1B
		SaveData["Cave1S"] = Cave1S
		SaveData["Cave1SP"] = Cave1Special
		SaveData["Cave1ScenH"] = Cave1ScenH
		SaveData["Cave1BlockH"] = Cave1BlockH
		SaveData["CurrentLayer"] = CurrentLayer
		SaveData["Cave2T"] = Cave2T
		SaveData["Cave2B"] = Cave2B
		SaveData["Cave2S"] = Cave2S
		SaveData["Cave2SP"] = Cave2Special
		SaveData["Cave2ScenH"] = Cave2ScenH
		SaveData["Cave2BlockH"] = Cave2BlockH
		SaveData["Cave3T"] = Cave3T
		SaveData["Cave3B"] = Cave3B
		SaveData["Cave3S"] = Cave3S
		SaveData["Cave3SP"] = Cave3Special
		SaveData["Cave3ScenH"] = Cave3ScenH
		SaveData["Cave3BlockH"] = Cave3BlockH
		SaveData["AirT"] = AirT
		SaveData["AirB"] = AirB
		SaveData["AirS"] = AirS
		SaveData["AirSP"] = AirSpecial
		SaveData["AirWDefeat"] = AirWDefeat
		SaveData["ArmorType"] = $Player.ArmorType
		SaveData["PEffects"] = $Player.PlayerEffects
		var SensibleLocation = false # Used to determine when we have a sensible location for spawning.
		while not SensibleLocation:
			var RandomX = rng.randi_range(1,150) # Keep placing the player randomly until a spot has been found.
			var RandomZ = rng.randi_range(1,150)
			if $Terrain.get_cell(RandomX,RandomZ) != 2 and $Scenery.get_cell(RandomX,RandomZ) != 1 and $Background.get_cell(RandomX,RandomZ) != 0 and $Background.get_cell(RandomX,RandomZ) != -1 and $Terrain.get_cell(RandomX,RandomZ) != 4  and $Scenery.get_cell(RandomX,RandomZ) != 4  and $Scenery.get_cell(RandomX,RandomZ) != 3:
				SensibleLocation = true
				var tile_pos = Vector2(RandomX,RandomZ)
				var cell_size = Vector2(16,16)
				var tile_center_pos = $Terrain.map_to_world(tile_pos) + cell_size / 2
				$Player.global_position = tile_center_pos
				if $Player.ArmorType != 0:
					$Player.get_node("ArmorSP").visible = true
					$Player.get_node("ArmorAnim").play(str($Player.ArmorType,"front"))
				PlayerLoaded = true
				SaveData["PlayerPos"] = $Player.global_position
				SaveData["SpawnPoint"] = $Player.global_position
				SpawnPoint = SaveData["SpawnPoint"] # Save the spawn point onto the world file for later.
		var SaveFile = File.new()
		var DirName = str("user://Worlds/",WorldName,"/gameData.dat")
		SaveFile.open_compressed(DirName, File.WRITE, File.COMPRESSION_GZIP)
		SaveFile.store_line(to_json(SaveData))
		SaveFile.close()
	else:
		var SaveDir = str("user://Worlds/",WorldName)
		var worldInfo = str(SaveDir,"/gameData.dat")
		var Files = File.new()
		if Files.open_compressed(worldInfo,File.READ,File.COMPRESSION_GZIP) == OK:
			var data_text = Files.get_as_text()
			Files.close()
			var parseData = parse_json(data_text)
			OverworldT = parseData["OverworldT"]
			OverworldB = parseData["OverworldB"]
			OverworldS = parseData["OverworldS"]
			OverworldBlockH = parseData["OverworldBlockH"]
			OverworldScenH = parseData["OverworldScenH"]
			OverworldSpecial = parseData["OverworldSP"]
			if parseData.has("OverworldE"):
				OverworldE = parseData["OverworldE"]
			if parseData.has("Cave1E"):
				Cave1E = parseData["Cave1E"]
			if parseData.has("Cave2E"):
				Cave2E = parseData["Cave2E"]
			if parseData.has("Cave3E"):
				Cave2E = parseData["Cave3E"]
			if parseData.has("ArmorType"):
				$Player.ArmorType = int(parseData["ArmorType"])
			if parseData.has("PEffects"):
				$Player.PlayerEffects = parseData["PEffects"]
			var PCo = parseData["PlayerPos"]
			var newPC = PCo.split(",")
			var playerCoX = newPC[0].replace("(","")
			var playerCoY = float(newPC[1].replace(")",""))
			Cave1T = parseData["Cave1T"]
			Cave1B = parseData["Cave1B"]
			Cave1S = parseData["Cave1S"]
			Cave2T = parseData["Cave2T"]
			Cave2B = parseData["Cave2B"]
			Cave2S = parseData["Cave2S"]
			Cave3T = parseData["Cave3T"]
			Cave3B = parseData["Cave3B"]
			Cave3S = parseData["Cave3S"]
			AirT = parseData["AirT"]
			AirB = parseData["AirB"]
			AirS = parseData["AirS"]
			AirSpecial = parseData["AirSP"]
			if parseData.has("AirWDefeat"):
				AirWDefeat = parseData["AirWDefeat"]
			else:
				AirWDefeat = false
			Cave1Special = parseData["Cave1SP"]
			Cave2Special = parseData["Cave2SP"]
			Cave3Special = parseData["Cave3SP"]
			SpawnPoint = parseData["SpawnPoint"]
			Score = parseData["Score"]
			var cLayer = parseData["CurrentLayer"]
			LoadNewArea(TravelDict[int(cLayer)],int(cLayer))
			Cave1BlockH = parseData["Cave1BlockH"]
			Cave1ScenH = parseData["Cave1ScenH"]
			Cave2BlockH = parseData["Cave2BlockH"]
			Cave2ScenH = parseData["Cave2ScenH"]
			Cave3BlockH = parseData["Cave3BlockH"]
			Cave3ScenH = parseData["Cave3ScenH"]
			ClockTime = parseData["WorldClockTime"]
			$Terrain.update_bitmask_region(Vector2(0,0),Vector2(150,150))
			$Player.global_position = Vector2(playerCoX,playerCoY)
			if $Player.ArmorType != 0:
				$Player.get_node("ArmorSP").visible = true
				$Player.get_node("ArmorAnim").play(str($Player.ArmorType,"front"))
			PlayerLoaded = true
			$Player.Health = parseData["PlayerHealth"]
			$Player.Stamina = parseData["PlayerStam"]
			if $Player.Stamina < 10:
				$Player.stamCharge()
			emit_signal("updatePlayerUI")
			var oldInv = parseData["Inventory"]
			var newInv = {}
			for key in oldInv.keys():
				var newkey = int(key)
				newInv[newkey] = oldInv[key]
			$Player.Inventory = newInv
	
	if ClockTime >= 3250 and ClockTime <= 3400:
		Night = true
		#var tween = $Tweener
		#var Difference = (3250 - ClockTime)/250
		#tween.interpolate_property($CanvasModulate, "color",
		#Color(Difference,Difference,Difference,1), Color(0,0,0,1), 25,
		#Tween.TRANS_LINEAR, Tween.EASE_IN_OUT)
		#tween.start()
	if ClockTime >= 3250 and Night == false:
		Night = true
		#$CanvasModulate.set_color(Color(0,0,0,1))
	if ClockTime >= 6000 and ClockTime <= 6250:
		Night = false
	#	var tween = $Tweener
		#var Difference = (6250 - ClockTime)/250
	#	tween.interpolate_property($CanvasModulate, "color",
	#	Color(Difference,Difference,Difference,1), Color(1,1,1,1), 25,
	#	Tween.TRANS_LINEAR, Tween.EASE_IN_OUT)
	#	tween.start()
	if ClockTime >= 6250 and Night == true:
		Night = false
	#	$CanvasModulate.set_color(Color(1,1,1,1))
	var ColLerps = {
		0:0,
		0.48:1,
		0.92:0
	}
	while true:
		if get_tree().paused == false:
			if $Player.isSleeping:
				ClockTime += 10
			else:
				ClockTime += 1
			var EnemChance = rng.randi_range(1,30)
			if EnemChance == 30:
				AttemptEnemySpawn()
			var timePoint = float(ClockTime/6500)
			if ClockTime <= 150: # Dark -> Light (Sunrise)
				var LerpWeight = 0
				if (ClockTime*100/150) < 100: # Hacky method for getting past floating point precision.
					if (ClockTime*100/150) < 10: # Due to the fact that Godot doesn't support doubles currently.
						LerpWeight = float(str("0.0",(ClockTime*100)/150))
					else:
						LerpWeight = float(str("0.",(ClockTime*100)/150))
				else:
					LerpWeight = 1
				var LerpValue = lerp(Color(0,0,0,1),Color(1,1,1,1),LerpWeight) # Creates a black to white transition.
				$CanvasModulate.color = LerpValue
			#if timePoint >= float((150/6500)) and timePoint < (3250/6500):
				#$CanvasModulate.color = Color(1,1,1,1)
			if timePoint >= (3250/6500) and Night: # Light -> Dark (Sunset)
				var LerpWeight = clamp(((ClockTime-3250)/150),0,1) # Clamp the value if it goes over 1.
				var LerpValue = lerp(Color(1,1,1,1),Color(0,0,0,1),LerpWeight)
				$CanvasModulate.color = LerpValue # Creates a white to black transition.
			if ClockTime >= 3250 and ClockTime <= 3400 and Night == false:
				Night = true
				#var tween = $Tweener
				#var _Difference = (3250 - ClockTime)/250
				#tween.interpolate_property($CanvasModulate, "color",
				#Color(1,1,1,1), Color(0,0,0,1), 25,
				#Tween.TRANS_LINEAR, Tween.EASE_IN_OUT)
				#tween.start()
					
			if ClockTime >= 3250 and ClockTime <= 6499:
				Night = true	
			if ClockTime >= 6500 and Night == true:
				Night = false
				#var tween = $Tweener
				#var _Difference = (6250 - ClockTime)/250
				#tween.interpolate_property($CanvasModulate, "color",
				#Color(0,0,0,1), Color(1,1,1,1), 25,
				#Tween.TRANS_LINEAR, Tween.EASE_IN_OUT)
				#tween.start()	
			if ClockTime >= 6499:
				Night = false
				ClockTime = 0
			if ClockTime <= 3000:
				Night = false
		yield(get_tree().create_timer(0.1),"timeout")
			

func _initi(otherData):
	GameDiff = otherData[0]
	GameGM = otherData[1]
	WorldName = otherData[2]
	isCreatingNewWorld = otherData[3]
	usingCustomSeed = otherData[4]
	seedNumbers = otherData[5]

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass

func SaveGame():
	SaveData["OverworldT"] = OverworldT
	SaveData["OverworldB"] = OverworldB
	SaveData["OverworldS"] = OverworldS
	SaveData["OverworldSP"] = OverworldSpecial
	SaveData["PlayerHealth"] = $Player.Health
	SaveData["PlayerStam"] = $Player.Stamina
	SaveData["OverworldScenH"] = OverworldScenH
	SaveData["OverworldBlockH"] = OverworldBlockH
	SaveData["Cave1T"] = Cave1T
	SaveData["Cave1B"] = Cave1B
	SaveData["Cave1S"] = Cave1S
	SaveData["AirT"] = AirT
	SaveData["AirB"] = AirB
	SaveData["AirS"] = AirS
	SaveData["AirSP"] = AirSpecial
	SaveData["Cave1SP"] = Cave1Special
	SaveData["SpawnPoint"] = SpawnPoint
	SaveData["Cave1BlockH"] = Cave1BlockH
	SaveData["Cave1ScenH"] = Cave1ScenH
	SaveData["Cave2T"] = Cave2T
	SaveData["Cave2B"] = Cave2B
	SaveData["Cave2S"] = Cave2S
	SaveData["Cave2SP"] = Cave2Special
	SaveData["Cave2BlockH"] = Cave2BlockH
	SaveData["Cave2ScenH"] = Cave2ScenH
	SaveData["Cave3T"] = Cave3T
	SaveData["Cave3B"] = Cave3B
	SaveData["Cave3S"] = Cave3S
	SaveData["Cave3SP"] = Cave3Special
	SaveData["Cave3BlockH"] = Cave3BlockH
	SaveData["Cave3ScenH"] = Cave3ScenH
	SaveData["AirWDefeat"] = AirWDefeat
	SaveData["ArmorType"] = $Player.ArmorType
	SaveData["PlayerPos"] = $Player.global_position
	SaveData["Inventory"] = $Player.Inventory
	SaveData["PEffects"] = $Player.PlayerEffects
	SaveData["Score"] = Score
	SaveData["CurrentLayer"] = CurrentLayer
	var EnDict = EnemyDicts[CurrentLayer]
	var ID = 0
	for n in get_children():
		if "Enemy" in n.name or "@Enemy@" in n.name:
			ID = ID + 1
			EnDict[ID] = {
				"EnemyName":n.EnemyName,
				"Health":n.Health,
				"Pos":n.position,
				"Layer":CurrentLayer,
			}
	if CurrentLayer == 1:
		AirE = EnDict
	elif CurrentLayer == 2:
		OverworldE = EnDict
	elif CurrentLayer == 3:
		Cave1E = EnDict
	elif CurrentLayer == 4:
		Cave2E = EnDict
	elif CurrentLayer == 5:
		Cave3E = EnDict
	SaveData["OverworldE"] = OverworldE
	SaveData["Cave1E"] = Cave1E
	SaveData["Cave2E"] = Cave2E
	SaveData["Cave3E"] = Cave3E
	SaveData["WorldClockTime"] = ClockTime
	var Files = File.new()
	var _SaveFile = Files.open_compressed(str("user://Worlds/",WorldName,"/gameData.dat"),File.WRITE,File.COMPRESSION_GZIP)
	Files.store_line(to_json(SaveData))
	Files.close()

func GoToTitle():
	get_tree().paused = false
	$CanvasLayer/MainMenu.hide()
	#var SaveKeys = {
		#1:[AirT,AirB,AirS,"AirT","AirB","AirS"],
		#2:[OverworldT,OverworldB,OverworldS,"OverworldT","OverworldB","OverworldS"],
		#3:[Cave1T,Cave1B,Cave1S,"Cave1T","Cave1B","Cave1S"],
	#}
	#var TerrainDict = SaveKeys[CurrentLayer][0]
	#var BGDict = SaveKeys[CurrentLayer][1]
	#var ScenDict = SaveKeys[CurrentLayer][2]
	#var SaveN1 = SaveKeys[CurrentLayer][3]
	#var SaveN2 = SaveKeys[CurrentLayer][4]
	#var SaveN3 = SaveKeys[CurrentLayer][5]
	#for x in range(1,150):
		#for z in range(1,150):
			#TerrainDict[str(x,"-",z)] = $Terrain.get_cell(x,z)
			#if $Background.get_cell(x,z) != -1:
				#BGDict[str(x,"-",z)] = $Background.get_cell(x,z)
			#ScenDict[str(x,"-",z)] = $Scenery.get_cell(x,z)
	#SaveData[SaveN1] = TerrainDict
	#SaveData[SaveN2] = BGDict
	#SaveData[SaveN3] = ScenDict
	SaveGame()
	queue_free()
	get_tree().change_scene("res://Menu.tscn")	

func CreateGravestone(playerPos): # Used for when the player -dies, it stores their items in a gravestone.
	var playerX = playerPos.x
	var playerY = playerPos.y
	if $Background.get_cell(playerX,playerY) == 0 and not get_node("Player").Inventory.empty():
		$Terrain.set_cell(playerX,playerY,1)
		$Background.set_cell(playerX,playerY,1)
		$Scenery.set_cell(playerX,playerY,12)
		var eData = get_node("Player").Inventory
		UpdateTerrain("Scenery",playerX,playerY,eData)
	elif not get_node("Player").Inventory.empty():
		var eData = get_node("Player").Inventory
		$Scenery.set_cell(playerX,playerY,12)
		UpdateTerrain("Scenery",playerX,playerY,eData)
	get_node("Player").Inventory = {}
	$Terrain.update_bitmask_region(Vector2(0,0),Vector2(150,150))
	UpdateTerrain("Background",playerX,playerY)
	UpdateTerrain("Terrain",playerX,playerY)
	
	

func _on_ExitToMenu_pressed(): # Used to go back to the title screen (Death)
	GoToTitle()
	

func _on_MainMenuButton_pressed(): # Used to go back to the title screen (Main Menu)
	GoToTitle()


func _on_RespawnButton_pressed():
	var DeathMenu = get_node("CanvasLayer/DeathWindow2").hide()
	CurrentLayer = 2
	get_node("Player").Respawn()
	#emit_signal("LevelChange","Overworld",2)

var canSave = true
func _on_SaveGame_pressed():
	if canSave == true:
		canSave = false
		get_node("CanvasLayer/MainMenu/SPanel").visible = true
		SaveGame()
		canSave = true
		get_node("CanvasLayer/MainMenu/SPanel").visible = false

func _on_Continue_pressed():
	get_node("CanvasLayer/VictoryPopup").hide()
	get_tree().paused = false


func _on_DieB_pressed():
	get_node("CanvasLayer/MainMenu").hide()
	get_tree().paused = false
	$Player.Health = 0
	$Player.CheckIsDead()
