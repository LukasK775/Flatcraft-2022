extends KinematicBody2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
var rng = RandomNumberGenerator.new()
signal HealthChanged
signal StamChanged
signal TileUpdated
signal LevelChange
signal StatusDisplay
var Items = {
	1:{
		"name":"WOOD",
		"TextureRegion":Rect2(Vector2(189,1),Vector2(6,6)),
		"dropCountMi":1,
		"dropCountMa":3,
		"canuse":false,
	},
	2:{
		"name":"STONE",
		"TextureRegion":Rect2(Vector2(197,2),Vector2(6,5)),
		"dropCountMi":1,
		"dropCountMa":3,
		"canuse":false,
	},
	3:{
		"name":"COAL",
		"TextureRegion":Rect2(Vector2(210,2),Vector2(4,5)),
		"dropCountMi":1,
		"dropCountMa":2,
		"canuse":false,
	},
	4:{
		"name":"WORKBENCH",
		"TextureRegion":Rect2(Vector2(287,12),Vector2(14,10)),
		"UseType":"CarryBlock",
		"Recipe":{ #ItemID - ItemAmnt
			1:10,
		},
		"canuse":true,
		"carryint":4,
		"tileID":2,
	},
	5:{
		"name":"WOOD PICKAXE",
		"TextureRegion":Rect2(Vector2(189,24),Vector2(8,8)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			1:6,
		},
		"canuse":true,
		"DamageBonus":2,
		"PunchMulti":1.25,
		"ToolScene":"res://items/WoodPickaxe.tscn"
	},
	6:{
		"name":"WOOD AXE",
		"TextureRegion":Rect2(Vector2(189,9),Vector2(9,6)),
		"UseType":"Tool",
		"canuse":true,
		"Recipe":{ #ItemID - ItemAmnt
			1:6,
		},
		"DamageBonus":3,
		"PunchMulti":2,
		"ToolScene":"res://items/WoodAxe.tscn"
	},
	7:{
		"name":"STONE PICKAXE",
		"TextureRegion":Rect2(Vector2(199,24),Vector2(8,8)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			1:3,
			2:6,
		},
		"canuse":true,
		"DamageBonus":3,
		"PunchMulti":1.5,
		"ToolScene":"res://items/StonePickaxe.tscn"
	},
	8:{
		"name":"STONE AXE",
		"TextureRegion":Rect2(Vector2(199,9),Vector2(9,6)),
		"UseType":"Tool",
		"canuse":true,
		"Recipe":{ #ItemID - ItemAmnt
			1:3,
			2:6,
		},
		"DamageBonus":5,
		"PunchMulti":2,
		"ToolScene":"res://items/StoneAxe.tscn"
	},
	9:{
		"name":"IRON ORE",
		"TextureRegion":Rect2(Vector2(215,2),Vector2(4,5)),
		"dropCountMi":2,
		"dropCountMa":5,
		"canuse":false,
	},
	10:{
		"name":"FURNACE",
		"TextureRegion":Rect2(Vector2(317,10),Vector2(16,12)),
		"UseType":"CarryBlock",
		"Recipe":{ #ItemID - ItemAmnt
			2:15,
		},
		"canuse":true,
		"carryint":10,
		"tileID":6,
	},
	11:{
		"name":"IRON BAR",
		"TextureRegion":Rect2(Vector2(210,16),Vector2(8,7)),
		"canuse":false,
		"Recipe":{ #ItemID - ItemAmnt
			9:5,
			3:2,
		},
	},
	12:{
		"name":"TORCH",
		"TextureRegion":Rect2(Vector2(209,36),Vector2(6,6)),
		"UseType":"Tool",
		"canuse":true,
		"Recipe":{ #ItemID - ItemAmnt
			1:1,
			3:1,
		},
		"CraftAmnt":2,
		"tileID":7,
		"hasLight":true,
		"ToolScene":"res://items/Torch.tscn"
	},
	13:{
		"name":"WOOD SWORD",
		"TextureRegion":Rect2(Vector2(189,44),Vector2(8,8)),
		"UseType":"Tool",
		"canuse":true,
		"Recipe":{ #ItemID - ItemAmnt
			1:6,
		},
		"DamageBonus":2,
		"PunchMulti":1.5,
		"ToolScene":"res://items/WoodSword.tscn"
	},
	14:{
		"name":"STONE SWORD",
		"TextureRegion":Rect2(Vector2(198,44),Vector2(8,8)),
		"UseType":"Tool",
		"canuse":true,
		"Recipe":{ #ItemID - ItemAmnt
			1:3,
			2:6,
		},
		"DamageBonus":4,
		"PunchMulti":1.5,
		"ToolScene":"res://items/StoneSword.tscn"
	},
	15:{
		"name":"APPLE",
		"TextureRegion":Rect2(Vector2(287,23),Vector2(8,9)),
		"dropCountMi":1,
		"dropCountMa":2,
		"canuse":true,
		"UseType":"Tool",
		"consumable":true,
		"health":2,
		"ToolScene":"res://items/Apple.tscn"
	},
	16:{
		"name":"ACORN",
		"TextureRegion":Rect2(Vector2(296,23),Vector2(8,9)),
		"dropCountMi":1,
		"dropCountMa":3,
		"canuse":true,
		"UseType":"Tool",
		"compatibleTile":0,
		"compatibleTileSet":"Terrain",
		"tileID":8,
		"ToolScene":"res://items/Acorn.tscn"
	},
	17:{
		"name":"WOOD DOOR",
		"TextureRegion":Rect2(Vector2(429,6	),Vector2(16,16)),
		"UseType":"CarryBlock",
		"Recipe":{ #ItemID - ItemAmnt
			1:10,
		},
		"canuse":true,
		"carryint":17,
		"tileID":9,
	},
	18:{
		"name":"ANVIL",
		"TextureRegion":Rect2(Vector2(350,11),Vector2(13,11)),
		"UseType":"CarryBlock",
		"Recipe":{ #ItemID - ItemAmnt
			11:5,
		},
		"canuse":true,
		"carryint":18,
		"tileID":11,
	},
	19:{
		"name":"WOOD SHOVEL",
		"TextureRegion":Rect2(Vector2(188,62),Vector2(8,8)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			1:6,
		},
		"canuse":true,
		"ShovelBehaviour":true,
		"DamageBonus":2,
		"PunchMulti":1.25,
		"ToolScene":"res://items/WoodShovel.tscn"
	},
	20:{
		"name":"DIRT",
		"TextureRegion":Rect2(Vector2(206,71),Vector2(6,5)),
		"dropCountMi":1,
		"dropCountMa":1,
		"canuse":true,
		"UseType":"Tool",
		"compatibleTile":3,
		"compatibleTileSet":"Background",
		"bgTile":1,
		"ToolScene":"res://items/Dirt.tscn"
	},
	21:{
		"name":"SAND",
		"TextureRegion":Rect2(Vector2(215,71),Vector2(6,5)),
		"dropCountMi":1,
		"dropCountMa":1,
		"canuse":true,
		"UseType":"Tool",
		"compatibleTile":1,
		"compatibleTileSet":"Background",
		"tTile":1,
		"ToolScene":"res://items/Sand.tscn"
	},
	22:{
		"name":"STONE SHOVEL",
		"TextureRegion":Rect2(Vector2(197,62),Vector2(8,8)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			1:3,
			2:6,
		},
		"canuse":true,
		"ShovelBehaviour":true,
		"DamageBonus":3,
		"PunchMulti":1.25,
		"ToolScene":"res://items/StoneShovel.tscn"
	},
	23:{
		"name":"IRON PICKAXE",
		"TextureRegion":Rect2(Vector2(209,24),Vector2(8,8)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			1:3,
			11:3,
		},
		"canuse":true,
		"DamageBonus":4,
		"PunchMulti":1.5,
		"ToolScene":"res://items/IronPickaxe.tscn"
	},
	24:{
		"name":"IRON AXE",
		"TextureRegion":Rect2(Vector2(209,9),Vector2(8,6)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			1:3,
			11:3,
		},
		"canuse":true,
		"DamageBonus":5,
		"PunchMulti":2,
		"ToolScene":"res://items/IronAxe.tscn"
	},
	25:{
		"name":"IRON SWORD",
		"TextureRegion":Rect2(Vector2(207,44),Vector2(8,8)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			1:3,
			11:3,
		},
		"canuse":true,
		"DamageBonus":6,
		"PunchMulti":1.5,
		"ToolScene":"res://items/IronSword.tscn"
	},
	26:{
		"name":"IRON SHOVEL",
		"TextureRegion":Rect2(Vector2(206,62),Vector2(8,8)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			1:3,
			11:3,
		},
		"canuse":true,
		"DamageBonus":4,
		"PunchMulti":1.25,
		"ToolScene":"res://items/IronShovel.tscn"
	},
	27:{
		"name":"CACTUS",
		"TextureRegion":Rect2(Vector2(224,71),Vector2(6,5)),
		"dropCountMi":1,
		"dropCountMa":2,
		"canuse":true,
		"UseType":"Tool",
		"compatibleTile":1,
		"compatibleTileSet":"Terrain",
		"tileID":14,
		"ToolScene":"res://items/Cactus.tscn"
	},
	28:{
		"name":"WOOD WALL",
		"TextureRegion":Rect2(Vector2(325,24),Vector2(8,8)),
		"dropCountMi":1,
		"dropCountMa":1,
		"Recipe":{ #ItemID - ItemAmnt
			1:5,
		},
		"canuse":true,
		"UseType":"Tool",
		"tileID":15,
		"ToolScene":"res://items/WWall.tscn"
	},
	29:{
		"name":"GLASS",
		"TextureRegion":Rect2(Vector2(334,24),Vector2(8,8)),
		"canuse":false,
		"Recipe":{ #ItemID - ItemAmnt
			21:1,
			3:1,
		},
	},
	30:{
		"name":"GOLD ORE",
		"TextureRegion":Rect2(Vector2(205,2),Vector2(4,5)),
		"dropCountMi":2,
		"dropCountMa":5,
		"canuse":false,
	},
	31:{
		"name":"GEMERALD",
		"TextureRegion":Rect2(Vector2(225,2),Vector2(4,5)),
		"dropCountMi":2,
		"dropCountMa":5,
		"canuse":false,
	},
	32:{
		"name":"AMETHYST",
		"TextureRegion":Rect2(Vector2(220,2),Vector2(4,5)),
		"dropCountMi":2,
		"dropCountMa":5,
		"canuse":false,
	},
	33:{
		"name":"GOLD BAR",
		"TextureRegion":Rect2(Vector2(220,16),Vector2(8,7)),
		"dropCountMi":1,
		"dropCountMa":1,
		"canuse":false,
		"Recipe":{ #ItemID - ItemAmnt
			30:5,
			3:2,
		},
	},
	34:{
		"name":"GOLD PICKAXE",
		"TextureRegion":Rect2(Vector2(219,24),Vector2(8,8)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			1:3,
			33:3,
		},
		"canuse":true,
		"DamageBonus":5,
		"PunchMulti":1.5,
		"ToolScene":"res://items/GoldPickaxe.tscn"
	},
	35:{
		"name":"GOLD AXE",
		"TextureRegion":Rect2(Vector2(219,9),Vector2(8,6)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			1:3,
			33:3,
		},
		"canuse":true,
		"DamageBonus":6,
		"PunchMulti":2,
		"ToolScene":"res://items/GoldAxe.tscn"
	},
	36:{
		"name":"GOLD SWORD",
		"TextureRegion":Rect2(Vector2(216,44),Vector2(8,8)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			1:3,
			33:3,
		},
		"canuse":true,
		"DamageBonus":8,
		"PunchMulti":1.5,
		"ToolScene":"res://items/GoldSword.tscn"
	},
	37:{
		"name":"GOLD SHOVEL",
		"TextureRegion":Rect2(Vector2(215,62),Vector2(8,8)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			1:3,
			33:3,
		},
		"canuse":true,
		"DamageBonus":5,
		"PunchMulti":1.25,
		"ToolScene":"res://items/GoldShovel.tscn"
	},
	38:{
		"name":"GEM PICKAXE",
		"TextureRegion":Rect2(Vector2(189,34),Vector2(8,8)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			1:3,
			31:30,
		},
		"canuse":true,
		"DamageBonus":6,
		"PunchMulti":1.5,
		"ToolScene":"res://items/GemPickaxe.tscn"
	},
	39:{
		"name":"GEM AXE",
		"TextureRegion":Rect2(Vector2(189,16),Vector2(8,6)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			1:3,
			31:30,
		},
		"canuse":true,
		"DamageBonus":7,
		"PunchMulti":2,
		"ToolScene":"res://items/GemAxe.tscn"
	},
	40:{
		"name":"GEM SWORD",
		"TextureRegion":Rect2(Vector2(188,53),Vector2(8,8)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			1:3,
			31:30,
		},
		"canuse":true,
		"DamageBonus":9,
		"PunchMulti":1.5,
		"ToolScene":"res://items/GemSword.tscn"
	},
	41:{
		"name":"GEM SHOVEL",
		"TextureRegion":Rect2(Vector2(188,71),Vector2(8,8)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			1:3,
			31:30,
		},
		"canuse":true,
		"DamageBonus":6,
		"PunchMulti":1.25,
		"ToolScene":"res://items/GemShovel.tscn"
	},
	42:{
		"name":"AME PICKAXE",
		"TextureRegion":Rect2(Vector2(199,34),Vector2(8,8)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			1:3,
			32:30,
		},
		"canuse":true,
		"DamageBonus":7,
		"PunchMulti":1.5,
		"ToolScene":"res://items/AmePickaxe.tscn"
	},
	43:{
		"name":"AME AXE",
		"TextureRegion":Rect2(Vector2(199,16),Vector2(8,6)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			1:3,
			32:30,
		},
		"canuse":true,
		"DamageBonus":8,
		"PunchMulti":2,
		"ToolScene":"res://items/AmeAxe.tscn"
	},
	44:{
		"name":"AME SWORD",
		"TextureRegion":Rect2(Vector2(197,53),Vector2(8,8)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			1:3,
			32:30,
		},
		"canuse":true,
		"DamageBonus":12,
		"PunchMulti":1.5,
		"ToolScene":"res://items/AmeSword.tscn"
	},
	45:{
		"name":"AME SHOVEL",
		"TextureRegion":Rect2(Vector2(197,71),Vector2(8,8)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			1:3,
			32:30,
		},
		"canuse":true,
		"DamageBonus":7,
		"PunchMulti":1.25,
		"ToolScene":"res://items/AmeShovel.tscn"
	},
	46:{
		"name":"SLIME",
		"TextureRegion":Rect2(Vector2(233,71),Vector2(6,5)),
		"UseType":"Tool",
		"canuse":false,
		"dropCountMi":1,
		"dropCountMa":5,
	},
	47:{
		"name":"WOOD FLOOR",
		"TextureRegion":Rect2(Vector2(343,24),Vector2(8,8)),
		"dropCountMi":1,
		"dropCountMa":1,
		"canuse":true,
		"Recipe":{ #ItemID - ItemAmnt
			1:5,
		},
		"UseType":"Tool",
		"compatibleTile":3,
		"compatibleTileSet":"Background",
		"bgTile":6,
		"ToolScene":"res://items/WoodFloor.tscn"
	},
	48:{
		"name":"STRING",
		"TextureRegion":Rect2(Vector2(216,80),Vector2(7,7)),
		"dropCountMi":1,
		"dropCountMa":1,
		"Recipe":{ #ItemID - ItemAmnt
			1:1,
			27:2,
		},
		"canuse":false,
	},
	49:{
		"name":"WOOD BOW",
		"TextureRegion":Rect2(Vector2(225,80),Vector2(8,8)),
		"dropCountMi":1,
		"dropCountMa":1,
		"canuse":true,
		"Recipe":{ #ItemID - ItemAmnt
			1:5,
			48:3,
		},
		"UseType":"Tool",
		"AmmoItem":50,
		"Consumption":1.0,
		"DamageBonus":1.0,
		"ProjectileBonus":0,
		"ToolScene":"res://items/WoodBow.tscn",
		"AmmoScene":"res://entities/PlayerArrow.tscn",
	},
	50:{
		"name":"ARROW",
		"TextureRegion":Rect2(Vector2(76,41),Vector2(6,3)),
		"dropCountMi":1,
		"Recipe":{ #ItemID - ItemAmnt
			1:2,
			2:1,
		},
		"dropCountMa":3,
		"canuse":false,
	},
	51:{
		"name":"IRON BOW",
		"TextureRegion":Rect2(Vector2(235,80),Vector2(8,8)),
		"dropCountMi":1,
		"dropCountMa":1,
		"canuse":true,
		"Recipe":{ #ItemID - ItemAmnt
			11:5,
			48:3,
		},
		"UseType":"Tool",
		"AmmoItem":50,
		"Consumption":1.0,
		"DamageBonus":2.0,
		"ProjectileBonus":2,
		"ToolScene":"res://items/IronBow.tscn",
		"AmmoScene":"res://entities/PlayerArrow.tscn",
	},
	52:{
		"name":"GOLD BOW",
		"TextureRegion":Rect2(Vector2(245,80),Vector2(8,8)),
		"dropCountMi":1,
		"dropCountMa":1,
		"canuse":true,
		"Recipe":{ #ItemID - ItemAmnt
			33:5,
			48:3,
		},
		"UseType":"Tool",
		"AmmoItem":50,
		"Consumption":1.0,
		"DamageBonus":4.0,
		"ProjectileBonus":4,
		"ToolScene":"res://items/GoldBow.tscn",
		"AmmoScene":"res://entities/PlayerArrow.tscn",
	},
	53:{
		"name":"GEM BOW",
		"TextureRegion":Rect2(Vector2(255,80),Vector2(8,8)),
		"dropCountMi":1,
		"dropCountMa":1,
		"canuse":true,
		"Recipe":{ #ItemID - ItemAmnt
			31:30,
			48:3,
		},
		"UseType":"Tool",
		"AmmoItem":50,
		"Consumption":1.0,
		"DamageBonus":5.0,
		"ProjectileBonus":6,
		"ToolScene":"res://items/GemBow.tscn",
		"AmmoScene":"res://entities/PlayerArrow.tscn",
	},
	54:{
		"name":"AME BOW",
		"TextureRegion":Rect2(Vector2(265,80),Vector2(8,8)),
		"dropCountMi":1,
		"dropCountMa":1,
		"canuse":true,
		"Recipe":{ #ItemID - ItemAmnt
			32:30,
			48:3,
		},
		"UseType":"Tool",
		"AmmoItem":50,
		"Consumption":1.0,
		"DamageBonus":6.0,
		"ProjectileBonus":8,
		"ToolScene":"res://items/AmeBow.tscn",
		"AmmoScene":"res://entities/PlayerArrow.tscn",
	},
	55:{
		"name":"BANDAGE",
		"TextureRegion":Rect2(Vector2(188,81),Vector2(7,6)),
		"dropCountMi":1,
		"dropCountMa":2,
		"canuse":true,
		"UseType":"Tool",
		"consumable":true,
		"Recipe":{ #ItemID - ItemAmnt
			46:2,
			48:5,
		},
		"health":5,
		"ToolScene":"res://items/Bandage.tscn"
	},
	56:{
		"name":"MEDKIT",
		"TextureRegion":Rect2(Vector2(198,80),Vector2(8,8)),
		"dropCountMi":1,
		"dropCountMa":2,
		"canuse":true,
		"UseType":"Tool",
		"consumable":true,
		"Recipe":{ #ItemID - ItemAmnt
			46:5,
			48:5,
		},
		"health":9,
		"ToolScene":"res://items/Medkit.tscn"
	},
	57:{
		"name":"IRON ARMOR",
		"TextureRegion":Rect2(Vector2(3,83),Vector2(8,6)),
		"dropCountMi":1,
		"dropCountMa":1,
		"canuse":true,
		"UseType":"Tool",
		"StatConsumable":true,
		"Recipe":{ #ItemID - ItemAmnt
			11:10,
		},
		"statChangeArmour":true,
		"statValue":1,
		"ToolScene":"res://items/IArm.tscn"
	},
	58:{
		"name":"GOLD ARMOR",
		"TextureRegion":Rect2(Vector2(3,92),Vector2(8,6)),
		"dropCountMi":1,
		"dropCountMa":1,
		"canuse":true,
		"UseType":"Tool",
		"StatConsumable":true,
		"Recipe":{ #ItemID - ItemAmnt
			33:10,
		},
		"statChangeArmour":true,
		"statValue":2,
		"ToolScene":"res://items/GArm.tscn"
	},
	59:{
		"name":"GEM ARMOR",
		"TextureRegion":Rect2(Vector2(3,101),Vector2(8,6)),
		"dropCountMi":1,
		"dropCountMa":1,
		"canuse":true,
		"UseType":"Tool",
		"StatConsumable":true,
		"Recipe":{ #ItemID - ItemAmnt
			31:60,
		},
		"statChangeArmour":true,
		"statValue":3,
		"ToolScene":"res://items/GeArm.tscn"
	},
	60:{
		"name":"AME ARMOR",
		"TextureRegion":Rect2(Vector2(3,110),Vector2(8,6)),
		"dropCountMi":1,
		"dropCountMa":1,
		"canuse":true,
		"UseType":"Tool",
		"StatConsumable":true,
		"Recipe":{ #ItemID - ItemAmnt
			32:60,
		},
		"statChangeArmour":true,
		"statValue":4,
		"ToolScene":"res://items/AmeArm.tscn"
	},
	61:{
		"name":"WOOL",
		"TextureRegion":Rect2(Vector2(242,70),Vector2(7,7)),
		"dropCountMi":1,
		"dropCountMa":1,
		"canuse":false,
		"Recipe":{ #ItemID - ItemAmnt
			48:3,
		},
	},
	62:{
		"name":"BED",
		"TextureRegion":Rect2(Vector2(461,6),Vector2(16,16)),
		"UseType":"CarryBlock",
		"Recipe":{ #ItemID - ItemAmnt
			1:8,
			61:3
		},
		"canuse":true,
		"carryint":62,
		"tileID":19,
	},
	63:{
		"name":"BOTTLE",
		"TextureRegion":Rect2(Vector2(188,91),Vector2(7,9)),
		"dropCountMi":1,
		"dropCountMa":1,
		"canuse":true,
		"Recipe":{ #ItemID - ItemAmnt
			29:2,
		},
		"UseType":"Tool",
		"consumable":true,
		"fillUpTileset":"Background",
		"fillUpItem":{
			0:64,
			4:65,
		},
		"ToolScene":"res://items/Bottle.tscn",
	},
	64:{
		"name":"WATER BOTTLE",
		"TextureRegion":Rect2(Vector2(196,91),Vector2(7,9)),
		"dropCountMi":1,
		"dropCountMa":1,
		"canuse":false,
	},
	65:{
		"name":"P. WATER BOTTLE",
		"TextureRegion":Rect2(Vector2(204,91),Vector2(7,9)),
		"dropCountMi":1,
		"dropCountMa":1,
		"canuse":false,
	},
	66:{
		"name":"HARDCORE ALTAR",
		"TextureRegion":Rect2(Vector2(509,6),Vector2(16,16)),
		"UseType":"CarryBlock",
		"Recipe":{ #ItemID - ItemAmnt
			32:35,
			31:25,
			33:5
		},
		"canuse":true,
		"carryint":66,
		"tileID":21,
	},
	67:{
		"name":"BREWING STAND",
		"TextureRegion":Rect2(Vector2(493,6),Vector2(16,16)),
		"UseType":"CarryBlock",
		"Recipe":{ #ItemID - ItemAmnt
			11:5,
			63:2,
		},
		"canuse":true,
		"carryint":67,
		"tileID":20,
	},
	68:{
		"name":"ENERGY POTION",
		"TextureRegion":Rect2(Vector2(212,91),Vector2(7,9)),
		"UseType":"Tool",
		"Recipe":{
			64:1,
			30:2,
			15:1,
		},
		"canuse":true,
		"consumable":true,
		"addEffect":"Energy",
		"effectDuration":60,
		"ToolScene":"res://items/EnergyPotion.tscn"
	},
	69:{
		"name":"REGEN POTION",
		"TextureRegion":Rect2(Vector2(220,91),Vector2(7,9)),
		"UseType":"Tool",
		"Recipe":{
			64:1,
			27:2,
			46:2,
		},
		"canuse":true,
		"consumable":true,
		"addEffect":"Regen",
		"effectDuration":10,
		"ToolScene":"res://items/RegenPotion.tscn"
	},
	70:{
		"name":"STRENGTH POTION",
		"TextureRegion":Rect2(Vector2(236,91),Vector2(7,9)),
		"UseType":"Tool",
		"Recipe":{
			64:1,
			3:3,
			27:2,
			46:2,
		},
		"canuse":true,
		"consumable":true,
		"addEffect":"Strength",
		"effectDuration":60,
		"ToolScene":"res://items/StrengthPotion.tscn"
	},
	71:{
		"name":"SPEED POTION",
		"TextureRegion":Rect2(Vector2(244,91),Vector2(7,9)),
		"UseType":"Tool",
		"Recipe":{
			64:1,
			3:2,
			27:2,
			15:2,
		},
		"canuse":true,
		"consumable":true,
		"addEffect":"Speed",
		"effectDuration":90,
		"ToolScene":"res://items/SpeedPotion.tscn"
	},
	72:{
		"name":"POISON SPELL",
		"TextureRegion":Rect2(Vector2(228,91),Vector2(7,9)),
		"UseType":"Tool",
		"Recipe":{
			65:1,
			3:3,
			75:2,
		},
		"canuse":true,
		"AmmoItem":72,
		"Consumption":1.0,
		"ProjectileBonus":0,
		"ToolScene":"res://items/PoisonSpell.tscn",
		"AmmoScene":"res://entities/PlayerPoisRing.tscn",
	},
	73:{
		"name":"BOMB SPELL",
		"TextureRegion":Rect2(Vector2(260,91),Vector2(7,9)),
		"UseType":"Tool",
		"Recipe":{
			65:1,
			3:5,
			75:5,
		},
		"canuse":true,
		"AmmoItem":73,
		"Consumption":1.0,
		"ProjectileBonus":0,
		"ToolScene":"res://items/ExplosionSpell.tscn",
		"AmmoScene":"res://entities/PlayerExpoSpell.tscn",
	},
	74:{
		"name":"HEALING SPELL",
		"TextureRegion":Rect2(Vector2(252,91),Vector2(7,9)),
		"UseType":"Tool",
		"Recipe":{
			64:1,
			75:1,
			46:4,
			27:2,
		},
		"canuse":true,
		"AmmoItem":74,
		"Consumption":1.0,
		"ProjectileBonus":0,
		"ToolScene":"res://items/HealRingSpell.tscn",
		"AmmoScene":"res://entities/PlayerHealRing.tscn",
	},
	75:{
		"name":"GUNPOWDER",
		"TextureRegion":Rect2(Vector2(252,71),Vector2(6,5)),
		"dropCountMi":1,
		"dropCountMa":3,
		"canuse":false,
	},
	76:{
		"name":"IRON MULTI BOW",
		"TextureRegion":Rect2(Vector2(285,79),Vector2(9,9)),
		"dropCountMi":1,
		"dropCountMa":1,
		"canuse":true,
		"Recipe":{ #ItemID - ItemAmnt
			11:10,
			48:3,
		},
		"UseType":"Tool",
		"AmmoItem":50,
		"Consumption":1.0,
		"DamageBonus":2.0,
		"ProjectileBonus":2,
		"ToolScene":"res://items/IronMultiBow.tscn",
		"AmmoScene":"res://entities/PlayerTripleArrow.tscn",
	},
	77:{
		"name":"GOLD MULTI BOW",
		"TextureRegion":Rect2(Vector2(295,79),Vector2(9,9)),
		"dropCountMi":1,
		"dropCountMa":1,
		"canuse":true,
		"Recipe":{ #ItemID - ItemAmnt
			33:10,
			48:3,
		},
		"UseType":"Tool",
		"AmmoItem":50,
		"Consumption":1.0,
		"DamageBonus":4.0,
		"ProjectileBonus":4,
		"ToolScene":"res://items/GoldMultiBow.tscn",
		"AmmoScene":"res://entities/PlayerTripleArrow.tscn",
	},
	78:{
		"name":"GEM MULTI BOW",
		"TextureRegion":Rect2(Vector2(305,79),Vector2(9,9)),
		"dropCountMi":1,
		"dropCountMa":1,
		"canuse":true,
		"Recipe":{ #ItemID - ItemAmnt
			31:10,
			48:3,
		},
		"UseType":"Tool",
		"AmmoItem":50,
		"Consumption":1.0,
		"DamageBonus":5.0,
		"ProjectileBonus":6,
		"ToolScene":"res://items/GemMultiBow.tscn",
		"AmmoScene":"res://entities/PlayerTripleArrow.tscn",
	},
	79:{
		"name":"AME MULTI BOW",
		"TextureRegion":Rect2(Vector2(315,79),Vector2(9,9)),
		"dropCountMi":1,
		"dropCountMa":1,
		"canuse":true,
		"Recipe":{ #ItemID - ItemAmnt
			32:10,
			48:3,
		},
		"UseType":"Tool",
		"AmmoItem":50,
		"Consumption":1.0,
		"DamageBonus":6.0,
		"ProjectileBonus":8,
		"ToolScene":"res://items/AmeMultiBow.tscn",
		"AmmoScene":"res://entities/PlayerTripleArrow.tscn",
	},
	80:{
		"name":"ONYX MULTI BOW",
		"TextureRegion":Rect2(Vector2(325,79),Vector2(9,9)),
		"dropCountMi":1,
		"dropCountMa":1,
		"canuse":true,
		"Recipe":{ #ItemID - ItemAmnt
			76:1,
			77:1,
			78:1,
			79:1
		},
		"UseType":"Tool",
		"AmmoItem":50,
		"Consumption":1.0,
		"DamageBonus":8.0,
		"ProjectileBonus":12,
		"ToolScene":"res://items/OnyxMultiBow.tscn",
		"AmmoScene":"res://entities/PlayerTripleArrow.tscn",
	},
	81:{
		"name":"IRON LONGSWORD",
		"TextureRegion":Rect2(Vector2(278,89),Vector2(11,11)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			25:1,
			11:5,
		},
		"canuse":true,
		"DamageBonus":12,
		"PunchMulti":1.5,
		"ToolScene":"res://items/IronLongSword.tscn"
	},
	82:{
		"name":"GOLD LONGSWORD",
		"TextureRegion":Rect2(Vector2(290,89),Vector2(11,11)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			36:1,
			33:5,
		},
		"canuse":true,
		"DamageBonus":18,
		"PunchMulti":1.5,
		"ToolScene":"res://items/GoldLongSword.tscn"
	},
	83:{
		"name":"GEM LONGSWORD",
		"TextureRegion":Rect2(Vector2(302,89),Vector2(11,11)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			40:1,
			31:30,
		},
		"canuse":true,
		"DamageBonus":24,
		"PunchMulti":1.5,
		"ToolScene":"res://items/GemLongSword.tscn"
	},
	84:{
		"name":"AME LONGSWORD",
		"TextureRegion":Rect2(Vector2(314,89),Vector2(11,11)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			44:1,
			32:30,
		},
		"canuse":true,
		"DamageBonus":30,
		"PunchMulti":1.5,
		"ToolScene":"res://items/AmeLongSword.tscn"
	},
	85:{
		"name":"ONYX LONGSWORD",
		"TextureRegion":Rect2(Vector2(326,89),Vector2(11,11)),
		"UseType":"Tool",
		"Recipe":{ #ItemID - ItemAmnt
			81:1,
			82:1,
			83:1,
			84:1,
		},
		"canuse":true,
		"DamageBonus":38,
		"PunchMulti":1.5,
		"ToolScene":"res://items/OnyxLongSword.tscn"
	},
	86:{
		"name":"INFINIBOMB",
		"TextureRegion":Rect2(Vector2(67,57),Vector2(6,8)),
		"dropCountMi":1,
		"dropCountMa":1,
		"canuse":true,
		"Recipe":{ #ItemID - ItemAmnt
			75:10,
			11:10,
			48:3,
			21:5,
		},
		"UseType":"Tool",
		"AmmoItem":86,
		"Consumption":0,
		"DamageBonus":5.0,
		"ProjectileBonus":4,
		"ToolScene":"res://items/InfiniBomb.tscn",
		"AmmoScene":"res://entities/PlayerBomb.tscn",
	},
	87:{
		"name":"SUPER MEDKIT",
		"TextureRegion":Rect2(Vector2(336,80),Vector2(8,8)),
		"dropCountMi":1,
		"dropCountMa":1,
		"canuse":true,
		"UseType":"Tool",
		"consumable":true,
		"Recipe":{ #ItemID - ItemAmnt
			56:2,
		},
		"health":9,
		"addEffect":"Regen",
		"effectDuration":10,
		"ToolScene":"res://items/Medkit.tscn"
	},
	88:{
		"name":"WOOD WIZARD STATUE",
		"TextureRegion":Rect2(Vector2(445,24),Vector2(16,16)),
		"UseType":"CarryBlock",
		"canuse":true,
		"carryint":88,
		"tileID":22,
	},
	89:{
		"name":"STONE WIZARD STATUE",
		"TextureRegion":Rect2(Vector2(461,24),Vector2(16,16)),
		"UseType":"CarryBlock",
		"canuse":true,
		"carryint":89,
		"tileID":23,
	},
	90:{
		"name":"IRON WIZARD STATUE",
		"TextureRegion":Rect2(Vector2(477,24),Vector2(16,16)),
		"UseType":"CarryBlock",
		"canuse":true,
		"carryint":90,
		"tileID":24,
	},
	91:{
		"name":"GOLD WIZARD STATUE",
		"TextureRegion":Rect2(Vector2(493,24),Vector2(16,16)),
		"UseType":"CarryBlock",
		"canuse":true,
		"carryint":91,
		"tileID":25,
	},
	92:{
		"name":"GEM WIZARD STATUE",
		"TextureRegion":Rect2(Vector2(509,24),Vector2(16,16)),
		"UseType":"CarryBlock",
		"canuse":true,
		"carryint":92,
		"tileID":26,
	},
	93:{
		"name":"AME WIZARD STATUE",
		"TextureRegion":Rect2(Vector2(525,24),Vector2(16,16)),
		"UseType":"CarryBlock",
		"canuse":true,
		"carryint":93,
		"tileID":27,
	},
}

var craftItems = {
	1:[4,12],
	2:[5,6,13,19,7,8,14,22,10,17,18,28,47,48,49,50,55,56,61,62,63],
	3:[29,11,33],
	4:[23,24,25,26,34,35,36,37,38,39,40,41,42,43,44,45,51,52,53,54,57,58,59,60,67],
	5:[76,77,78,79,80,81,82,83,84,85,86,87],
	6:[68,69,70,71,72,73,74]
}

var InteractionTiles = {
	9:{
		"newTile":10,
	},
	10:{
		"newTile":9,
	},
	12:{
		"DropAllItems":true,
	},
	19:{
		"playerSleep":true
	}
}

export (PackedScene) var CarryBlock
export (bool) var isCarrying
export (bool) var Dead
export (bool) var HasTravelled = false
export (int) var Health
export (int) var Stamina
export (int) var CarryInt
export (PackedScene) var ItemCarrying
export (int) var CarryItem
export (Dictionary) var Inventory
export (int) var ArmorType = 0

var velocity = Vector2()
var ml = false
var lastDirection = "front"
var mr = false
var mu = false
var md = false
var canRecharge = true
var StamCharging = false
var attack = false
var invOpen = false
var inWater = false
var quickDrain = false
var isSleeping = false
var PlayerEffects = {}
var SpeedSM = 1

onready var itemDrop = preload("res://ItemDrop.tscn")
onready var WAxe = preload("res://items/WoodAxe.tscn")
onready var DMGMod = preload("res://DamageHandle.gd")
func swimmingHandle(): # Handles Swimming
	if canRecharge: # Disable the players recharging ability
		canRecharge = false
		while inWater:
			var sTime = 0.9 # Draining times
			if quickDrain:
				sTime = 0.5
			if get_tree().paused == false:
				# Did the player run out of stamina?
				if Stamina == 0 and Dead == false and Health > 0: 
					TakeDamage(1,"notPlayer",global_position) # Take 1 hitpoint
				
				if Stamina > 0:
					Stamina -= 1 # Lose 1 Stamina
					emit_signal("StamChanged") # Display this change
			yield(get_tree().create_timer(sTime),"timeout") # Give a small timeout
		canRecharge = true
		stamCharge() # Let them charge again after they leave.

func _ready():
	emit_signal("HealthChanged")
	emit_signal("StatusDisplay")
	ArmorType = int(ArmorType)
	if ArmorType != 0:
		$ArmorSP.visible = true
		$ArmorAnim.play(str(ArmorType,"front"))
	if int(get_node("../").GameGM) == 3:
		craftItems[4].append(66)
	if Stamina < 10:
		stamCharge()

func stamCharge():
	if StamCharging == false:
		StamCharging = true
		while Stamina < 10:
			yield(get_tree().create_timer(0.2),"timeout")
			if attack == false and inWater == false and Dead == false and get_tree().paused == false:
				Stamina+= 1
				emit_signal("StamChanged")	
		if Stamina > 10:
			Stamina = 10
		StamCharging = false
onready var dmgS = preload("res://effects/DamageNumber.tscn")

func Respawn():
	get_tree().paused = false
	get_node("../").Score = 0
	emit_signal("LevelChange","Overworld",2)
	Health = 10
	Stamina = 10
	ArmorType = 0
	Dead = false
	$Sprite.visible = true
	$ArmorSP.visible = false
	emit_signal("HealthChanged")
	emit_signal("StamChanged")
	CarryItem = 0
	get_node("../CanvasLayer/ToolUse").visible = false
	CarryInt = 0
	isCarrying = false
	ItemCarrying = null
	CarryBlock = null
	AnimH("front",true)
	yield(get_tree().create_timer(0.01),"timeout")
	AnimH("front",false)
	invOpen = false
	global_position =  get_node("../").strToVector2(get_node("../").SpawnPoint)
onready var DWin = get_node("../CanvasLayer/DeathWindow2")
func CheckIsDead():
	if Health < 1: # Death
		Health = 0
		Dead = true
		var SNode = get_node("../Scenery")
		get_node("../").CreateGravestone(SNode.world_to_map(global_position))
		$DeathSound.play()
		$Sprite.visible = false
		$Death.emitting = true
		ArmorType = 0
		$ArmorSP.visible = false
		CarryInt = 0
		yield(get_tree().create_timer(2),"timeout")
		DWin.show()
		var newScore = str("[center]SCORE: ",get_node("../").Score,"[/center]")
		if int(get_node("../").GameGM == 3):
			DWin.get_node("RespawnButton").visible = false
		DWin.get_node("ScoreCount").bbcode_text = newScore
		get_tree().paused = true

func TakeDamage(dmg,_type,_pos):
	if Health >= 1 and not isSleeping: # Make sure the player can't take damage from nothing
		dmg = int(dmg)
		if int(get_node("../").GameGM) == 3: # Hardcore Damage boost.
			dmg = int(round(dmg* 1.75))
		var Reduction = ArmorType * 0.2 # Armour Damage Reduction
		dmg = dmg - (dmg*Reduction) # Change damage
		var isTakenDMG = true
		if dmg < 1: # If the reduced damage is lower than 1, they have a chance to block damage.
			var chanceDmg = clamp(dmg*10,1,100000)
			var dodgeChance = rng.randi_range(1,chanceDmg) # Do an RNG call. If they land 1 they block the attack.
			if dodgeChance == 1:
				isTakenDMG = false
		dmg = int(round(dmg))
		if dmg < 1:
			isTakenDMG = false
		if isTakenDMG:
			Health -= dmg
			CheckIsDead()
			$Hurt.play()
			emit_signal("HealthChanged")
			DamageNumber("notPlayer",dmg,global_position)
		else:
			DamageNumber("Block","0",global_position)
	

func DamageNumber(type,dmg,pos):
	randomize()
	rng.seed = randi()
	var newDMG = dmgS.instance()
	var MainNode = get_node("..")
	MainNode.add_child(newDMG)
	var DText = newDMG.get_node("DMGNumber")
	if type == "Player":
		DText.modulate = Color(1,0,0,1)
	elif type == "Heal":
		DText.modulate = Color(0,1,0,1)
	elif type == "Block":
		DText.modulate = Color(0,0.5,1,1)
	else:
		DText.modulate = Color(0.63,0.09,0.29,1)
	DText.bbcode_text = (str("[center]",dmg,"[center]"))
	var tween = newDMG.get_node("Tween")
	tween.interpolate_property(newDMG, "global_position",
	pos, pos+Vector2(rng.randi_range(-2,2),10), 0.5,
	Tween.TRANS_BOUNCE, Tween.EASE_IN_OUT)
	tween.start()
	yield(get_tree().create_timer(1),"timeout")
	newDMG.queue_free()
	
func DoInteractions():
	var TilePos = Vector2()
	var SNode = get_node("../Scenery")
	var TNode = get_node("../Terrain")
	var BNode = get_node("../Terrain")
	var ChestUserInventory = get_node("../CanvasLayer/ChestInventory")
	var ChestBlockInventory = get_node("../CanvasLayer/ChestDeposit")
	var TileInteract = false
	var CTilePos = SNode.world_to_map(global_position)
	var PositionDict = {
		"front":Vector2(0,1),
		"back":Vector2(0,-1),
		"left":Vector2(-1,0),
		"right":Vector2(1,0)
	}
	TilePos = CTilePos + PositionDict[lastDirection]
	if InteractionTiles.has(SNode.get_cell(TilePos.x,TilePos.y)): # If there is a special interaction with objects, list them here
		if InteractionTiles[SNode.get_cell(TilePos.x,TilePos.y)].has("newTile"): # newTile means that the tile will be replaced with the defined in the newTile key
			SNode.set_cell(TilePos.x,TilePos.y,InteractionTiles[SNode.get_cell(TilePos.x,TilePos.y)]["newTile"])
		if InteractionTiles[SNode.get_cell(TilePos.x,TilePos.y)].has("DropAllItems"): # Is the items key present?
			SNode.set_cell(TilePos.x,TilePos.y,-1) # Remove the tile.
			var SpecialDicts = { # Used to find the special data from each layer.
				1:get_node("../").AirSpecial,
				2:get_node("../").OverworldSpecial,
				3:get_node("../").Cave1Special,
				4:get_node("../").Cave2Special,
				5:get_node("../").Cave3Special,
			}
			var DataSP = SpecialDicts[get_node("../").CurrentLayer] # Grab the correct dictionary
			var TilesData = DataSP[str(TilePos.x,"-",TilePos.y)] # Get the list of items lost.
			for i in TilesData.keys():
				createItemDrop(int(i),TilePos,SNode,false,TilesData[i],null) # Recreate these items as drops.
			DataSP.erase(str(TilePos.x,"-",TilePos.y)) # Remove the tile information on removal.
			emit_signal("TileUpdated","Scenery",TilePos.x,TilePos.y) # Remember the change
			#ChestUserInventory.popup()
			#ChestBlockInventory.popup()
			#DisplayInventoryElements("../CanvasLayer/ChestInventory/ScrollContainer/VBoxContainer/","ChestUserInventory",OverworldSP[str(TilePos.x,"-",TilePos.y)])
			#get_tree().paused = true
			
			#DisplayInventoryElements("../CanvasLayer/ChestDeposit/ScrollContainer/VBoxContainer/","ChestBlockInventory",OverworldSP[str(TilePos.x,"-",TilePos.y)])
		if InteractionTiles[SNode.get_cell(TilePos.x,TilePos.y)].has("playerSleep"): # Key present?
			if not isSleeping and not Dead and get_node("../").Night: # Check for this
				isSleeping = true
				$ArmorSP.visible = false
				$Sprite.visible = false
				while get_node("../").Night:
					Engine.time_scale = 10
					velocity = Vector2.ZERO
					yield(get_tree().create_timer(.1), "timeout")
				Engine.time_scale = 1
				isSleeping = false
				if ArmorType != 0:
					$ArmorSP.visible = true
				$Sprite.visible = true
	if ItemCarrying != null:
		if ItemCarrying.instance().get_node("ToolSprite").get("ToolType") == "Shovel":	
			if TNode.get_cell(TilePos.x,TilePos.y) != 2 and SNode.get_cell(TilePos.x,TilePos.y) == -1:
				if TNode.get_cell(TilePos.x,TilePos.y) != -1 and TileInteract == false:
					if TNode.get_cell(TilePos.x,TilePos.y) == 0:
						TileInteract = true
						TNode.set_cell(TilePos.x,TilePos.y,-1)
						BNode.set_cell(TilePos.x,TilePos.y,3)
						createItemDrop(20,TilePos,SNode,true,null,true)
						emit_signal("TileUpdated","Terrain",TilePos.x,TilePos.y)
						emit_signal("TileUpdated","Background",TilePos.x,TilePos.y)
					if TNode.get_cell(TilePos.x,TilePos.y) == 1:
						TileInteract = true
						TNode.set_cell(TilePos.x,TilePos.y,-1)
						createItemDrop(21,TilePos,SNode,true,null,true)
						emit_signal("TileUpdated","Terrain",TilePos.x,TilePos.y)
						emit_signal("TileUpdated","Background",TilePos.x,TilePos.y)
				if BNode.get_cell(TilePos.x,TilePos.y) == 1 and TileInteract == false:
					TileInteract = true
					BNode.set_cell(TilePos.x,TilePos.y,3)
					createItemDrop(20,TilePos,SNode,true,null,true)
					emit_signal("TileUpdated","Background",TilePos.x,TilePos.y)
		
func DoShovelDig():
	var TilePos = Vector2()
	var SNode = get_node("../Scenery")
	var TNode = get_node("../Terrain")
	var BNode = get_node("../Background")
	var TileInteract = false
	var CTilePos = SNode.world_to_map(global_position)
	var digPosition = {
		"front":Vector2(0,1),
		"back":Vector2(0,-1),
		"left":Vector2(-1,0),
		"right":Vector2(1,0)
	}
	TilePos = CTilePos + digPosition[lastDirection]
	if ItemCarrying != null:
		if ItemCarrying.instance().get_node("ToolSprite").get("Type") == "Shovel":	
			if TNode.get_cell(TilePos.x,TilePos.y) != 2 and SNode.get_cell(TilePos.x,TilePos.y) == -1:
				if TNode.get_cell(TilePos.x,TilePos.y) != -1 and TileInteract == false:
					if TNode.get_cell(TilePos.x,TilePos.y) == 0:
						TileInteract = true
						TNode.set_cell(TilePos.x,TilePos.y,-1)
						BNode.set_cell(TilePos.x,TilePos.y,1)
						#createItemDrop(20,TilePos,SNode,true,null,true)
						emit_signal("TileUpdated","Terrain",TilePos.x,TilePos.y)
						emit_signal("TileUpdated","Background",TilePos.x,TilePos.y)
						TNode.update_bitmask_region(Vector2(0,0),Vector2(150,150))
					if TNode.get_cell(TilePos.x,TilePos.y) == 1:
						TileInteract = true
						TNode.set_cell(TilePos.x,TilePos.y,-1)
						createItemDrop(21,TilePos,SNode,true,null,true)
						emit_signal("TileUpdated","Terrain",TilePos.x,TilePos.y)
						emit_signal("TileUpdated","Background",TilePos.x,TilePos.y)
						TNode.update_bitmask_region(Vector2(0,0),Vector2(150,150))
				if BNode.get_cell(TilePos.x,TilePos.y) == 1 and TNode.get_cell(TilePos.x,TilePos.y) == -1 and TileInteract == false:
					TileInteract = true
					BNode.set_cell(TilePos.x,TilePos.y,3)
					createItemDrop(20,TilePos,SNode,true,null,true)
					emit_signal("TileUpdated","Background",TilePos.x,TilePos.y)
				if BNode.get_cell(TilePos.x,TilePos.y) == 6 and TNode.get_cell(TilePos.x,TilePos.y) == -1 and TileInteract == false:
					TileInteract = true
					BNode.set_cell(TilePos.x,TilePos.y,3)
					createItemDrop(47,TilePos,SNode,true,null,true)
					emit_signal("TileUpdated","Background",TilePos.x,TilePos.y)

func calcDamage(tileC,NodeName,SNode):
	randomize()
	rng.seed = randi()
	if NodeName == "Scenery":
		if SNode.get_cell(tileC.x,tileC.y) == 1: # Tree
			if ItemCarrying == null:
				var DMG = rng.randi_range(1,3)
				var centerPos = SNode.map_to_world(Vector2(tileC.x,tileC.y)) + Vector2(8,8)
				DamageNumber("Player",DMG,centerPos)
				return DMG
			if ItemCarrying != null:
				var ItemInst = ItemCarrying.instance()
				var ToolSprite = ItemInst.get_node("ToolSprite")
				if ToolSprite.Type == "Axe":
					var DMG = rng.randi_range(4*ToolSprite.ToolTier,6*ToolSprite.ToolTier)
					var centerPos = SNode.map_to_world(Vector2(tileC.x,tileC.y)) + Vector2(8,8)
					DamageNumber("Player",DMG,centerPos)
					return DMG
				else:
					var DMG = rng.randi_range(1,3)
					var centerPos = SNode.map_to_world(Vector2(tileC.x,tileC.y)) + Vector2(8,8)
					DamageNumber("Player",DMG,centerPos)
					return DMG
		if SNode.get_cell(tileC.x,tileC.y) == -1: # Nothing
			return 0
		if SNode.get_cell(tileC.x,tileC.y) == 5: # Iron
			if ItemCarrying == null:
				var DMG = 0
				var centerPos = SNode.map_to_world(Vector2(tileC.x,tileC.y)) + Vector2(8,8)
				DamageNumber("Player",DMG,centerPos)
				return DMG
			if ItemCarrying != null:
				var ItemInst = ItemCarrying.instance()
				var ToolSprite = ItemInst.get_node("ToolSprite")
				var centerPos = SNode.map_to_world(Vector2(tileC.x,tileC.y)) + Vector2(8,8)
				if ToolSprite.Type == "Pickaxe" and ToolSprite.ToolTier > 1:
					var DMG = rng.randi_range(2*ToolSprite.ToolTier,4*ToolSprite.ToolTier)
					DamageNumber("Player",DMG,centerPos)
					return DMG
				else:
					var DMG = 0
					DamageNumber("Player",DMG,centerPos)
					return DMG
		if SNode.get_cell(tileC.x,tileC.y) == 16: # Gold
			if ItemCarrying == null:
				var DMG = 0 # Carrying nothing = no damage to tile.
				var centerPos = SNode.map_to_world(Vector2(tileC.x,tileC.y)) + Vector2(8,8)
				DamageNumber("Player",DMG,centerPos) # Shown at the centre of the tile.
				return DMG
			if ItemCarrying != null: # Carrying something
				var ItemInst = ItemCarrying.instance()
				var ToolSprite = ItemInst.get_node("ToolSprite")
				var centerPos = SNode.map_to_world(Vector2(tileC.x,tileC.y)) + Vector2(8,8)
				if ToolSprite.Type == "Pickaxe" and ToolSprite.ToolTier > 2: # Correct Tool and Tier
					var DMG = rng.randi_range(2*ToolSprite.ToolTier,4*ToolSprite.ToolTier)
					DamageNumber("Player",DMG,centerPos)
					return DMG
				else:
					var DMG = 0 # Incorrect Tool or wrong tier.
					DamageNumber("Player",DMG,centerPos)
					return DMG
		if SNode.get_cell(tileC.x,tileC.y) == 17: # Amethyst
			if ItemCarrying == null:
				var DMG = 0
				var centerPos = SNode.map_to_world(Vector2(tileC.x,tileC.y)) + Vector2(8,8)
				DamageNumber("Player",DMG,centerPos)
				return DMG
			if ItemCarrying != null:
				var ItemInst = ItemCarrying.instance()
				var ToolSprite = ItemInst.get_node("ToolSprite")
				var centerPos = SNode.map_to_world(Vector2(tileC.x,tileC.y)) + Vector2(8,8)
				if ToolSprite.Type == "Pickaxe" and ToolSprite.ToolTier > 4:
					var DMG = rng.randi_range(2*ToolSprite.ToolTier,4*ToolSprite.ToolTier)
					DamageNumber("Player",DMG,centerPos)
					return DMG
				else:
					var DMG = 0
					DamageNumber("Player",DMG,centerPos)
					return DMG
		if SNode.get_cell(tileC.x,tileC.y) == 18: # Gemer
			if ItemCarrying == null:
				var DMG = 0
				var centerPos = SNode.map_to_world(Vector2(tileC.x,tileC.y)) + Vector2(8,8)
				DamageNumber("Player",DMG,centerPos)
				return DMG
			if ItemCarrying != null:
				var ItemInst = ItemCarrying.instance()
				var ToolSprite = ItemInst.get_node("ToolSprite")
				var centerPos = SNode.map_to_world(Vector2(tileC.x,tileC.y)) + Vector2(8,8)
				if ToolSprite.Type == "Pickaxe" and ToolSprite.ToolTier > 3:
					var DMG = rng.randi_range(2*ToolSprite.ToolTier,4*ToolSprite.ToolTier)
					DamageNumber("Player",DMG,centerPos)
					return DMG
				else:
					var DMG = 0
					DamageNumber("Player",DMG,centerPos)
					return DMG
		if SNode.get_cell(tileC.x,tileC.y) == 13: # Cactus
			if ItemCarrying == null:
				var DMG = rng.randi_range(1,3)
				var centerPos = SNode.map_to_world(Vector2(tileC.x,tileC.y)) + Vector2(8,8)
				DamageNumber("Player",DMG,centerPos)
				var hurtChance = rng.randi_range(1,4)
				if hurtChance == 1:
					TakeDamage(1,"notPlayer",position)
				return DMG
			if ItemCarrying != null:
				var ItemInst = ItemCarrying.instance()
				var ToolSprite = ItemInst.get_node("ToolSprite")
				if ToolSprite.Type == "Axe":
					var DMG = rng.randi_range(4*ToolSprite.ToolTier,6*ToolSprite.ToolTier)
					var centerPos = SNode.map_to_world(Vector2(tileC.x,tileC.y)) + Vector2(8,8)
					DamageNumber("Player",DMG,centerPos)
					return DMG
				else:
					var DMG = rng.randi_range(1,3)
					var centerPos = SNode.map_to_world(Vector2(tileC.x,tileC.y)) + Vector2(8,8)
					DamageNumber("Player",DMG,centerPos)
					return DMG
	if NodeName == "Terrain":
		if SNode.get_cell(tileC.x,tileC.y) == 2: # Rock
			if ItemCarrying == null: # Is the player holding nothing?
				var DMG = 1 # Do only 1 damage.
				var centerPos = SNode.map_to_world(Vector2(tileC.x,tileC.y)) + Vector2(8,8)
				DamageNumber("Player",DMG,centerPos) # Show a damage indicator where the player hit the tile.
				return DMG
			if ItemCarrying != null: # The player is holding something
				var ItemInst = ItemCarrying.instance()
				var ToolSprite = ItemInst.get_node("ToolSprite") # Get the tool file.
				var centerPos = SNode.map_to_world(Vector2(tileC.x,tileC.y)) + Vector2(8,8)
				if ToolSprite.Type == "Pickaxe": # If the item is a pickaxe, then determine special damage.
					var DMG = rng.randi_range(4*ToolSprite.ToolTier,7*ToolSprite.ToolTier)
					DamageNumber("Player",DMG,centerPos) # Show the damage
					return DMG
				else:
					var DMG = 1 # The wrong tool was used, so it will default to 1.
					DamageNumber("Player",DMG,centerPos)
					return DMG # Show the damage
		if SNode.get_cell(tileC.x,tileC.y) == 3: # Air Rock
			if ItemCarrying == null:
				var DMG = 0
				var centerPos = SNode.map_to_world(Vector2(tileC.x,tileC.y)) + Vector2(8,8)
				DamageNumber("Player",DMG,centerPos)
				return DMG
			if ItemCarrying != null:
				var ItemInst = ItemCarrying.instance()
				var ToolSprite = ItemInst.get_node("ToolSprite")
				var centerPos = SNode.map_to_world(Vector2(tileC.x,tileC.y)) + Vector2(8,8)
				if ToolSprite.Type == "Pickaxe" and ToolSprite.ToolTier > 5:
					var DMG = rng.randi_range(4*ToolSprite.ToolTier,7*ToolSprite.ToolTier)
					DamageNumber("Player",DMG,centerPos)
					return DMG
				else:
					var DMG = 0
					DamageNumber("Player",DMG,centerPos)
					return DMG

func createItemDrop(itemID,collidePos,SNode,randomAmnt,actualAmnt,tweenPos): # Used for dropping items.
	var Drop = itemDrop.instance()
	Drop.ItemID = itemID
	var ItemIcon = Drop.get_node("Stick") # Load a sprite which we'll use for drops.
	ItemIcon.region_rect = Items[itemID]["TextureRegion"] # Change the texture to look like the item.
	var MainNode = get_node("..") # The root node, where everything is kept.
	MainNode.add_child(Drop) # Add it to the root node so its in the world space.
	if randomAmnt: # Is the drop random? If so, randomize rng and determine the drop amount.
		var minD = Items[itemID]["dropCountMi"]
		var maxD = Items[itemID]["dropCountMa"]
		randomize()
		Drop.Amount = rng.randi_range(minD,maxD) 
	if actualAmnt != null: # If the drop isn't random, used the fixed value.
		Drop.Amount = actualAmnt
	Drop.global_position = SNode.map_to_world(Vector2(collidePos.x,collidePos.y)) + Vector2(8,8) # Spawn drop in world space.
	if tweenPos: # Does the drop tween?
		#var tween = Drop.get_node("Tween")
		#randomize() # Randomise RNG to get different results
		#var pos = Drop.global_position
		#tween.interpolate_property(Drop, "global_position", # We're modifying the drops position
		#pos, pos+Vector2(rng.randi_range(-4,4),rng.randi_range(-4,4)), 0.5,
		#Tween.TRANS_BOUNCE, Tween.EASE_IN_OUT)
		#tween.start() # Play the tweening animation
		Drop.DoesAnim = true
		var newDPos = Drop.global_position + Vector2(rng.randf_range(-8.5,8.5),rng.randf_range(2,6.5))
		var sDPos = newDPos + Vector2(rng.randf_range(-3,3),rng.randf_range(1,3))
		Drop.initPos = Drop.global_position
		Drop.chosenPos = newDPos
		Drop.secondChosenPos = sDPos

var ArmorAnimDict = { # Used for armors based on their directions:
	"front":{
		"animName":"front",
		"flipH":false,
	},
	"back":{
		"animName":"back",
		"flipH":false,
	},
	"left":{
		"animName":"side",
		"flipH":true,
	},
	"right":{
		"animName":"side",
		"flipH":false,
	},
}	
func AnimH(anim,toggle):
	if toggle == true:
		if isCarrying:
			$BlockHold.visible = true
		else:
			$BlockHold.visible = false
		if anim == "front":
			if not inWater and not isCarrying:
				$AnimPlayer.play("walk_front")
			if inWater and not isCarrying:
				$AnimPlayer.play("swim_front")
			if isCarrying and not inWater:
				$AnimPlayer.play("walk_carry_front")
				$BlockHold.global_position = $ItemCarry.global_position
			if isCarrying and inWater:
				$AnimPlayer.play("swim_carry_front")
				$BlockHold.global_position = $ItemCarrySwim.global_position
			lastDirection = "front"
		if anim == "back":
			if not inWater and not isCarrying:
				$AnimPlayer.play("walk_down")
			if inWater and not isCarrying:
				$AnimPlayer.play("swim_down")
			if isCarrying and not inWater:
				$AnimPlayer.play("walk_carry_down")
				$BlockHold.global_position = $ItemCarry.global_position
			if isCarrying and inWater:
				$AnimPlayer.play("swim_carry_down")
				$BlockHold.global_position = $ItemCarrySwim.global_position
			lastDirection = "back"
		if anim == "left":
			$Sprite.flip_h = true
			if not inWater and not isCarrying:
				$AnimPlayer.play("walk_side")
			if inWater and not isCarrying:
				$AnimPlayer.play("swim_side")
			if isCarrying and not inWater:
				$AnimPlayer.play("walk_carry_side")
				$BlockHold.global_position = $ItemCarry.global_position
			if isCarrying and inWater:
				$AnimPlayer.play("swim_carry_side")
				$BlockHold.global_position = $ItemCarrySwim.global_position
			lastDirection = "left"
		if anim == "right":
			$Sprite.flip_h = false
			if not inWater and not isCarrying:
				$AnimPlayer.play("walk_side")
			if inWater and not isCarrying:
				$AnimPlayer.play("swim_side")
			if isCarrying and not inWater:
				$AnimPlayer.play("walk_carry_side")
				$BlockHold.global_position = $ItemCarry.global_position
			if isCarrying and inWater:
				$AnimPlayer.play("swim_carry_side")
				$BlockHold.global_position = $ItemCarrySwim.global_position
			lastDirection = "right"
		
		if ArmorType != 0 and not isSleeping and not Dead:
			var AName = ArmorAnimDict[anim]["animName"]
			$ArmorAnim.play(str(ArmorType,AName))
			$ArmorSP.visible = true
			$ArmorSP.flip_h = ArmorAnimDict[anim]["flipH"]
			if inWater:
				$ArmorSP.offset = Vector2(0,1)
			else:
				$ArmorSP.offset = Vector2(0,0)
	else:
		$AnimPlayer.stop()
	

var TravelDict = {
	1:"Air",
	2:"Overworld",
	3:"Cave1",
	4:"Cave2",
	5:"Cave3"
}

func ReturnSceneryDict():
	var CLayer = get_node("../").CurrentLayer
	if CLayer == 1:
		return get_node("../").AirScenH
	if CLayer == 2:
		return get_node("../").OverworldScenH
	if CLayer == 3:
		return get_node("../").Cave1ScenH
	if CLayer == 4:
		return get_node("../").Cave2ScenH
	if CLayer == 5:
		return get_node("../").Cave3ScenH

func ReturnBlockDict():
	var CLayer = get_node("../").CurrentLayer
	if CLayer == 1:
		return get_node("../").AirBlockH
	if CLayer == 2:
		return get_node("../").OverworldBlockH
	if CLayer == 3:
		return get_node("../").Cave1BlockH
	if CLayer == 4:
		return get_node("../").Cave2BlockH
	if CLayer == 5:
		return get_node("../").Cave3BlockH

func DisplayInventoryElements(Pathway,UIType,DataOverride = {}):
	var DataToUse = Inventory
	if not DataOverride.empty():
		DataToUse = DataOverride
	if DataOverride.empty() and UIType == "ChestBlockInventory":
		DataToUse = {}
	if not DataOverride.empty() and UIType == "ChestUserInventory":
		DataToUse = Inventory
	for i in DataToUse.keys():
		var Id = int(i)
		var ItemB = get_node(str(Pathway,"EItem"))
		var newItem = ItemB.duplicate()
		newItem.visible = true
		newItem.show_on_top = true
		newItem.visible = true
		var VB = get_node(Pathway)
		VB.add_child(newItem)
		newItem.name = "NewItem"
		newItem.margin_bottom = 50
		newItem.text = str(Items[Id]["name"]," x",DataToUse[i])
		var AT = AtlasTexture.new()
		newItem.get_node("TextureRect").texture = AT
		AT.atlas = load("res://resources/sprites/fc_entities.png")
		if UIType == "Inventory":
			newItem.get_node("TextureRect").texture.region = Items[i]["TextureRegion"]
			newItem.get_node("DButton").connect("pressed",self,"DropButtonPressed",[i,newItem])
			newItem.get_node("Use").connect("pressed",self,"UseButtonPressed",[i])
			if not Items[i]["canuse"]:
				newItem.get_node("Use").visible = false
		if UIType == "ChestBlockInventory":
			newItem.get_node("Take1").connect("pressed",self,"TakeBPressed",[[1,Id,DataToUse,i]])
			newItem.get_node("TakeAll").connect("pressed",self,"TakeBPressed",[[DataToUse[i],Id,DataToUse,i]])
		if UIType == "ChestUserInventory":
			newItem.get_node("Store1").connect("pressed",self,"StoreBPressed",[[1,Id,DataToUse,i]])
			newItem.get_node("StoreAll").connect("pressed",self,"StoreBPressed",[[DataToUse[i],Id,DataToUse,i]])
var DMGCD = false



func AddScore(baseScore):
	var Difficulty = get_node("../").GameDiff
	var ScoreMultis = {
		1:0.25,
		2:0.5,
		3:1,
		4:1.5,
		5:2.25,
		6:3,
	}
	var newScore = clamp(round(baseScore * ScoreMultis[int(Difficulty)]),0,INF)
	get_node("../").Score += newScore
	
func EffectDecrement(): # Used for decreasing time duration of effects
	if not get_tree().paused == true and not PlayerEffects.empty():
		for EffectName in PlayerEffects.keys():
			var EffectValue = int(PlayerEffects[EffectName])
			EffectValue -= 1
			PlayerEffects[EffectName] = EffectValue
			if PlayerEffects[EffectName] < 1:
				PlayerEffects.erase(EffectName)
			if EffectName == "Regen":
				Health = clamp(Health+1,1,10)
				DamageNumber("Heal",1,position)
	emit_signal("StatusDisplay")

func velCheck():
	var XMag = velocity.x
	var YMag = velocity.y
	if XMag < 0:
		XMag = XMag * -1
	if YMag < 0:
		YMag = YMag * -1
	if YMag > XMag: # Animation calculations based on velocity
		if velocity.y > 0: 
			AnimH("front",true)
		else:
			AnimH("back",true)
	else:
		if velocity.x > 0:
			AnimH("right",true)
		else:
			AnimH("left",true)

func control(delta):
	velocity = Vector2.ZERO
	velocity.x = Input.get_axis("arrow_left", "arrow_right")
	velocity.y = Input.get_axis("arrow_up", "arrow_down")
	if not inWater:
		velocity *= (45*SpeedSM)
	else:
		velocity *= (35*SpeedSM)
	var BGN = get_node("../Background")
	var SN = get_node("../Scenery")
	var currentPos = BGN.world_to_map(global_position)
	if PlayerEffects.has("Speed"):
		SpeedSM = 1.75
	else:
		SpeedSM = 1
	#If the player is in a water or poison water tile, set inWater to true
	if BGN.get_cell(currentPos.x,currentPos.y) == 0 or BGN.get_cell(currentPos.x,currentPos.y) == 4:
		inWater = true
		# If they are in a poison water tile ,set quickDrain to true, otherwise set it to false.
		if BGN.get_cell(currentPos.x,currentPos.y) == 4:
			quickDrain = true
		else:
			quickDrain = false
		swimmingHandle()
	else:
		inWater = false
		quickDrain = false
	if SN.get_cell(currentPos.x,currentPos.y) == 3 and HasTravelled == false:
		emit_signal("LevelChange",TravelDict[get_node("../").CurrentLayer+1],get_node("../").CurrentLayer+1)
		HasTravelled = true
	if SN.get_cell(currentPos.x,currentPos.y) == 4 and HasTravelled == false:
		emit_signal("LevelChange",TravelDict[get_node("../").CurrentLayer-1],get_node("../").CurrentLayer-1)
		HasTravelled = true	
	if SN.get_cell(currentPos.x,currentPos.y) != 3 and SN.get_cell(currentPos.x,currentPos.y) != 4 and HasTravelled == true:
		HasTravelled = false
	
	if Input.is_action_pressed("arrow_up"):
#		if not inWater:
#			velocity.y = -45 * SpeedSM
#		else:
#			velocity.y = -35 * SpeedSM
		mu = true
		velCheck()
		#AnimH("back",true)
	if Input.is_action_pressed("arrow_down"):
#		if not inWater:
#			velocity.y = 45 * SpeedSM
#		else:
#			velocity.y = 35 * SpeedSM
		md = true
		velCheck()
		#AnimH("front",true)
	if Input.is_action_pressed("arrow_left"):
#		if not inWater:
#			velocity.x = -45 * SpeedSM
#		else:
#			velocity.x = -35 * SpeedSM
		ml = true
		velCheck()
		#AnimH("left",true)
	if Input.is_action_pressed("arrow_right"):
#		if not inWater:
#			velocity.x = 45 * SpeedSM
#		else:
#			velocity.x = 35 * SpeedSM
		mr = true
		velCheck()
		#AnimH("right",true)
	if Input.is_action_just_released('arrow_up'):
		mu = false
		AnimH("down",false)
	if Input.is_action_just_released('arrow_down'):
		md = false
		AnimH("front",false)
	if Input.is_action_just_released('arrow_left'):
		ml = false
		AnimH("left",false)
	if Input.is_action_just_released('arrow_right'):
		mr = false
		AnimH("right",false)
	
	if Input.is_action_pressed("pickup") and inWater == false and not CarryBlock and not isCarrying: # Used for picking up and removing tiles
		var RemovableTiles = { # Tiles such as torches that can be picked up or removed.
			7:true,
			8:true,
			2:true,
			6:true,
			9:true,
			10:true,
			11:true,
			15:true,
			14:true,
			19:true,
			21:true,
			22:true,
			23:true,
			24:true,
			25:true,
			26:true,
			27:true,
		}
		var cellToDrops = { # Scenery Cell ID -> Inventory Item ID
			7:12,
			8:16,
			2:4,
			6:10,
			9:17,
			10:17,
			11:18,
			14:27,
			15:28,
			19:62,
			21:66,
			22:88,
			23:89,
			24:90,
			25:91,
			26:92,
			27:93
		}
		var PickupOffsets = {
			"front":Vector2(0,1),
			"back":Vector2(0,-1),
			"left":Vector2(-1,0),
			"right":Vector2(1,0)
		}
		var CPos = get_node("../Terrain").world_to_map(global_position)
		var newPos = Vector2()
		newPos = get_node("../Terrain").map_to_world(CPos + PickupOffsets[lastDirection])
		CPos = newPos
		newPos = get_node("../Terrain").world_to_map(newPos)
		var SNode = get_node("../Scenery")
		var SCell = SNode.get_cell(newPos.x,newPos.y)
		if SCell != -1 and cellToDrops.has(SCell):
			var cellsItemID = cellToDrops[SCell]
			if RemovableTiles.has(SCell):
				createItemDrop(cellsItemID,newPos,SNode,false,1,null)
				SNode.set_cell(newPos.x,newPos.y,-1)
				emit_signal("TileUpdated","Scenery",newPos.x,newPos.y)
	if Input.is_action_pressed('attack') and inWater == false and not isSleeping: # Was the attack key pressed while not in water?
		if attack == false and not isCarrying: # Make sure the player isn't carrying.
			var stamNeeded = 1 # Stamina usage.
			if ItemCarrying == null:
				stamNeeded = 1
			else:
				var ItemSprite = ItemCarrying.instance().get_node("ToolSprite") # Show what the player is using
				if ItemSprite.get("EnergyUse") != null:
					stamNeeded = ItemSprite.EnergyUse
				else:
					stamNeeded = 1
			if Stamina >= stamNeeded: # Does the player have enough stamina?
				Stamina -= stamNeeded
				emit_signal("StamChanged")
				stamCharge() # Recharge stamina.
				attack = true
				var CastingDirections = { # Offsets and sprites based on what the player does.
					"front":{
						"offset":Vector2(0,16),
						"effectNode":"FrontSlash",
						"posNode":"ItemPosDown"
					},
					"back":{
						"offset":Vector2(0,-17),
						"effectNode":"BackSlash",
						"posNode":"ItemPosUp"
					},
					"left":{
						"offset":Vector2(-17,0),
						"effectNode":"SideSlash2",
						"posNode":"ItemPosLeft"
					},
					"right":{
						"offset":Vector2(16,0),
						"effectNode":"SideSlash1",
						"posNode":"ItemPosRight"
					},
				}
				var castPos = CastingDirections[lastDirection]["offset"]
				var SlashEffect = get_node(CastingDirections[lastDirection]["effectNode"])
				var PosNode = get_node(CastingDirections[lastDirection]["posNode"])
				$Caster.cast_to = castPos
				$Caster.enabled = true
				SlashEffect.visible = true
				var itemSprite
				if ItemCarrying != null:
					itemSprite = ItemCarrying.instance()
					add_child(itemSprite)
					itemSprite.global_position = PosNode.global_position
				yield(get_tree().create_timer(.175), "timeout")
				SlashEffect.visible = false
				if itemSprite != null:
					itemSprite.queue_free()
				if $Caster.is_colliding(): # Did the raycast get anything?
					if $Caster.get_collider().get("name") == "Scenery":
						var ScenH = ReturnSceneryDict() # Get the scenery health for the layer the player is in
						var SNode = get_node("../Scenery")
						var collidePos = SNode.world_to_map($Caster.get_collision_point())
						if lastDirection == "left" and not ScenH.has(str(collidePos.x,"-",collidePos.y)):
							collidePos.x -= 1
						if lastDirection == "back" and not ScenH.has(str(collidePos.x,"-",collidePos.y)):
							collidePos.y -= 1
						if ScenH.has(str(collidePos.x,"-",collidePos.y)): # Does the scenery health dictionary have a tile?
							var damage = calcDamage(collidePos,"Scenery",SNode)
							if ScenH.has(str(collidePos.x,"-",collidePos.y)):
								ScenH[str(collidePos.x,"-",collidePos.y)] -= damage
								$HitObj.play()
								if ScenH[str(collidePos.x,"-",collidePos.y)] < 1:
									if SNode.get_cell(collidePos.x,collidePos.y) == 1:
										createItemDrop(1,collidePos,SNode,true,null,true)
										AddScore(1)
										randomize()
										rng.seed = randi()
										var AcornChance = rng.randi_range(1,8)
										randomize()
										rng.seed = randi()
										var AppleChance = rng.randi_range(1,7)
										if AcornChance >= 6:
											createItemDrop(16,collidePos,SNode,true,null,true)
										if AppleChance <= 2:
											createItemDrop(15,collidePos,SNode,true,null,true)
									if SNode.get_cell(collidePos.x,collidePos.y) == 13: # Cactus
										createItemDrop(27,collidePos,SNode,true,null,true)
									if SNode.get_cell(collidePos.x,collidePos.y) == 5: # Iron ore drop
										AddScore(10)
										createItemDrop(9,collidePos,SNode,true,null,true)
									if SNode.get_cell(collidePos.x,collidePos.y) == 16: # Gold ore drop
										createItemDrop(30,collidePos,SNode,true,null,true)
										AddScore(20)
									if SNode.get_cell(collidePos.x,collidePos.y) == 17: # Amethyst drop
										createItemDrop(32,collidePos,SNode,true,null,true)
										AddScore(50)
									if SNode.get_cell(collidePos.x,collidePos.y) == 18: # Gemer drop
										AddScore(100)
										createItemDrop(31,collidePos,SNode,true,null,true)
									ScenH.erase(str(collidePos.x,"-",collidePos.y))
									SNode.set_cell(collidePos.x,collidePos.y,-1)
									emit_signal("TileUpdated","Scenery",collidePos.x,collidePos.y)
					if $Caster.get_collider().get("name") == "Terrain": # Did the caster get a tree?
						var BloH = ReturnBlockDict()
						var TNode = get_node("../Terrain")
						var collidePos = TNode.world_to_map($Caster.get_collision_point())
						if lastDirection == "left":
							collidePos.x -= 1
						if lastDirection == "back":
							collidePos.y -= 1
						if BloH.has(str(collidePos.x,"-",collidePos.y)) and BloH[str(collidePos.x,"-",collidePos.y)] != null:
							var damage = calcDamage(collidePos,"Terrain",TNode)
							BloH[str(collidePos.x,"-",collidePos.y)] -= damage
							$HitObj.play()
							if BloH[str(collidePos.x,"-",collidePos.y)] < 1:
								if TNode.get_cell(collidePos.x,collidePos.y) == 2:
									createItemDrop(2,collidePos,TNode,true,null,true)
									createItemDrop(3,collidePos,TNode,true,null,true)
								BloH.erase(str(collidePos.x,"-",collidePos.y))
								TNode.set_cell(collidePos.x,collidePos.y,-1)
								emit_signal("TileUpdated","Terrain",collidePos.x,collidePos.y)
								TNode.update_bitmask_region(collidePos,collidePos)
					if "Enemy" in $Caster.get_collider().get("name"):
						var Enem = $Caster.get_collider()
						var DamageToDeal = 1
						var punchFactor = 350
						if CarryItem != 0:
							if Items[CarryItem].has("DamageBonus"):
								DamageToDeal += Items[CarryItem]["DamageBonus"]
							if Items[CarryItem].has("PunchMulti"):
								punchFactor = 350 * Items[CarryItem]["PunchMulti"]
						if PlayerEffects.has("Strength"):
							DamageToDeal = int(round(DamageToDeal*1.5))
						if Enem.Health >= 1:
							Enem.Health -= DamageToDeal
							DamageNumber("Player",DamageToDeal,global_position)
							var pDir = position.direction_to(Enem.position) * punchFactor
							$HitObj.play()
							#Enem.velocity = pDir *delta
							Enem.KB = true
							if Enem.Health < 1:
								Enem.HandleDeath()
				$Caster.enabled = false
				DoInteractions()
				var newPos = Vector2()
				var CPos = get_node("../Terrain").world_to_map(global_position)
				var posOffsets = {
					"front":Vector2(0,1),
					"back":Vector2(0,-1),
					"left":Vector2(-1,0),
					"right":Vector2(1,0)
				}
				newPos = get_node("../Terrain").map_to_world(CPos + posOffsets[lastDirection])
				CPos = newPos
				newPos = get_node("../Terrain").world_to_map(newPos)
				if Items.has(CarryItem):
					if Items[CarryItem].has("tileID") or Items[CarryItem].has("tTile") or Items[CarryItem].has("bgTile"):
						
						var canPlace = false
						
						if get_node("../Terrain").get_cell(newPos.x,newPos.y) != 2 and get_node("../Scenery").get_cell(newPos.x,newPos.y) == -1 and get_node("../Background").get_cell(newPos.x,newPos.y) != 0:
							if Items[CarryItem].has("compatibleTileSet"):
								if get_node(str("../",Items[CarryItem]["compatibleTileSet"])).get_cell(newPos.x,newPos.y) == Items[CarryItem]["compatibleTile"]:
									canPlace = true
								else:
									canPlace = false
							else:
								canPlace = true
						if canPlace:
							Inventory[CarryItem] -= 1
							if Items[CarryItem].has("tileID"):
								get_node("../Scenery").set_cell(newPos.x,newPos.y,Items[CarryItem]["tileID"])
								emit_signal("TileUpdated","Scenery",newPos.x,newPos.y)
							if Items[CarryItem].has("tTile"):
								get_node("../Terrain").set_cell(newPos.x,newPos.y,Items[CarryItem]["tTile"])
								emit_signal("TileUpdated","Terrain",newPos.x,newPos.y)
							if Items[CarryItem].has("bgTile"):
								get_node("../Background").set_cell(newPos.x,newPos.y,Items[CarryItem]["bgTile"])
								emit_signal("TileUpdated","Background",newPos.x,newPos.y)
							get_node("../Terrain").update_bitmask_region(Vector2(0,0),Vector2(150,150))
							#if Items[CarryItem].has("hasLight"):
								#var newLight = $Light2D.duplicate()
								#var LightNodes = get_node("../LightSources")
								#LightNodes.add_child(newLight)
								#newLight.global_position = CPos + Vector2(8,8)
							if Inventory[CarryItem] < 1:
								Inventory.erase(CarryItem)
								CarryItem = 0
								get_node("../CanvasLayer/ToolUse").visible = false
								ItemCarrying = null
					if CarryItem != 0 and "SHOVEL" in Items[CarryItem]["name"]:
						DoShovelDig()
					if CarryItem != 0 and Items[CarryItem].has("AmmoItem"): # Ranged Item
						var AmmoI = Items[CarryItem]["AmmoItem"]
						var Consumption = 1
						if Items[CarryItem].has("Consumption"):
							Consumption = Items[CarryItem]["Consumption"]
						if Inventory.has(AmmoI): # Does the player have the Ammo required
							if Inventory[AmmoI] - int(Consumption) >= 0: # Can the player fire this weapon with the ammo
								Inventory[AmmoI] -= int(Consumption)
								if Inventory[AmmoI] < 1:
									Inventory.erase(AmmoI)
								var Shot = load(Items[CarryItem]["AmmoScene"]).instance()
								get_node("../").add_child(Shot)
								if Items[CarryItem].has("ProjectileBonus"): # Does the tool give damage bonuses to the projectiles?
									Shot.Damage += Items[CarryItem]["ProjectileBonus"]
								Shot.dir = lastDirection
								Shot.global_position = global_position
					if CarryItem != 0 and Items[CarryItem].has("consumable"): # Healing/Consumable items
						var shouldConsume = false
						if CarryItem != 0 and Items[CarryItem].has("health") and Health < 10:
							shouldConsume = true
							Health = clamp(Health + Items[CarryItem]["health"],0,10)
							DamageNumber("Heal",Items[CarryItem]["health"],global_position) # Create green text to indicate healing
							emit_signal("HealthChanged") # Update players health when they heal
						if CarryItem != 0 and Items[CarryItem].has("fillUpItem"): # Bottles
							var UsedTileSet = get_node(str("../",Items[CarryItem]["fillUpTileset"]))
							if Items[CarryItem]["fillUpItem"].has(UsedTileSet.get_cell(newPos.x,newPos.y)):
								var newItem = Items[CarryItem]["fillUpItem"][UsedTileSet.get_cell(newPos.x,newPos.y)]
								shouldConsume = true
								if Inventory.has(newItem):
									Inventory[newItem] += 1
								else:
									Inventory[newItem] = 1
						if CarryItem != 0 and Items[CarryItem].has("addEffect"):  # Potions
							var EffectToAdd = Items[CarryItem]["addEffect"]
							if PlayerEffects.has(EffectToAdd):
								PlayerEffects[EffectToAdd] += Items[CarryItem]["effectDuration"]
							else:
								PlayerEffects[EffectToAdd] = Items[CarryItem]["effectDuration"]
							shouldConsume = true
							emit_signal("StatusDisplay")
						if shouldConsume:
							Inventory[CarryItem] -= 1 # Remove item after use
							if Inventory[CarryItem] < 1:
								Inventory.erase(CarryItem) # Remove item from inventory entirely if they don't have any left.
								CarryItem = 0
								get_node("../CanvasLayer/ToolUse").visible = false
								ItemCarrying = null
					if CarryItem != 0 and Items[CarryItem].has("StatConsumable"): # Armor
						if Items[CarryItem].has("statChangeArmour"): # Check for stat armour change key
							ArmorType = Items[CarryItem]["statValue"] # Set Armor Value
							$ArmorSP.visible = true # Show the armor to the player.
							$ArmorAnim.play(str(ArmorType,ArmorAnimDict[lastDirection]["animName"])) # Set the animation so it faces the correct direction
							$ArmorSP.flip_h = ArmorAnimDict[lastDirection]["flipH"] # Flip it if needed
						Inventory[CarryItem] -= 1 # Remove item after use
						if Inventory[CarryItem] < 1:
							Inventory.erase(CarryItem) # Remove item from inventory entirely if they don't have any left.
							CarryItem = 0 # Player is no longer carrying item.
							get_node("../CanvasLayer/ToolUse").visible = false # Hide text
							ItemCarrying = null
				attack = false
		if not attack and isCarrying and CarryInt != 0: # Check if the player is carrying something.
			var CPos = get_node("../Terrain").world_to_map(global_position)
			var newPos = Vector2()
			var carryOffset = { # Directinoal offsets used for checking tiles based on players direction
				"front":Vector2(0,1),
				"back":Vector2(0,-1),
				"left":Vector2(-1,0),
				"right":Vector2(1,0)
			}
			newPos = get_node("../Terrain").map_to_world(CPos + carryOffset[lastDirection])
			newPos = get_node("../Terrain").world_to_map(newPos)
			# Below checks if this is a free tile
			if get_node("../Scenery").get_cell(newPos.x,newPos.y) == -1 and get_node("../Background").get_cell(newPos.x,newPos.y) != 0 and get_node("../Terrain").get_cell(newPos.x,newPos.y) != 2:
				isCarrying = false
				get_node("../Scenery").set_cell(newPos.x,newPos.y,Items[CarryInt]["tileID"]) # Set the new cell.
				emit_signal("TileUpdated","Scenery",newPos.x,newPos.y) # Remember the tile change!
				$BlockHold.visible = false # Hide the block carrying sprite
				Inventory[CarryInt] -= 1
				if Inventory[CarryInt] < 1:
					Inventory.erase(CarryInt)
				CarryInt = 0 # Player should no longer be carrying anything.
	if Input.is_action_pressed("menu") and invOpen == false and get_tree().paused == false:
		invOpen = true
		var MenuN = get_node("../CanvasLayer/MainMenu")
		MenuN.popup()
		get_tree().paused = true
	if Input.is_action_pressed("inventory") and invOpen == false and not isSleeping:
		CarryItem = 0
		get_node("../CanvasLayer/ToolUse").visible = false
		CarryInt = 0
		isCarrying = false
		ItemCarrying = null
		CarryBlock = null
		AnimH("none",false)
		invOpen = true
		var InvN = get_node("../CanvasLayer/Inv")
		InvN.popup()
		DisplayInventoryElements("../CanvasLayer/Inv/ScrollContainer/VBoxContainer/","Inventory")
		get_tree().paused = true
	if Input.is_action_pressed("crafting") and invOpen == false and not isSleeping:
		CarryItem = 0
		get_node("../CanvasLayer/ToolUse").visible = false
		CarryInt = 0
		isCarrying = false
		ItemCarrying = null
		CarryBlock = null
		AnimH("none",false)
		var TilePos = Vector2()
		var SNode = get_node("../Scenery")
		var CTilePos = SNode.world_to_map(global_position)
		var CTOffset = {
			"front":Vector2(0,1),
			"back":Vector2(0,-1),
			"left":Vector2(-1,0),
			"right":Vector2(1,0)
		}
		TilePos = CTilePos + CTOffset[lastDirection]
			
		#A dictionary used for crafting. It gets the TileID and checks what kind of crafting options the player can use.
		#If there is no special crafting tile it defaults to -1.
		
		var CellToCraft = {
			-1:1,
			1:1,
			2:2,
			6:3,
			11:4,
			21:5,
			20:6
		}
		var StationID = 1
		
		if CellToCraft.has(SNode.get_cell(TilePos.x,TilePos.y)):
			StationID = CellToCraft[SNode.get_cell(TilePos.x,TilePos.y)]
			
		# Open standard crafting menu.
		invOpen = true
		get_node("../CanvasLayer/Crafting").popup()
		get_tree().paused = true
		var CraftList
		if craftItems.has(StationID):
			CraftList = craftItems[StationID]
		else:
			CraftList = craftItems[1]
		for i in CraftList:
			var ItemB = get_node("../CanvasLayer/Crafting/ScrollContainer/VBoxContainer/EItem")
			var newItem = ItemB.duplicate()
			newItem.visible = true
			newItem.show_on_top = true
			newItem.visible = true
			var VB = get_node("../CanvasLayer/Crafting/ScrollContainer/VBoxContainer/")
			VB.add_child(newItem)
			newItem.name = "NewItem"
			newItem.margin_bottom = 50
			newItem.text = str(Items[i]["name"])
			var AT = AtlasTexture.new()
			newItem.get_node("TextureRect").texture = AT
			AT.atlas = load("res://resources/sprites/fc_entities.png")
			newItem.get_node("TextureRect").texture.region = Items[i]["TextureRegion"]
			newItem.get_node("DButton").ItemID = i
			newItem.get_node("DButton").connect("mouse_entered",self,"_on_DButton_mouse_entered",[newItem.get_node("DButton")])
			newItem.get_node("DButton").connect("pressed",self,"_on_DButton_mouse_pressed",[newItem.get_node("DButton")])

# Called every frame. 'delta' is the elapsed time since the previous frame.
var TickBool = false
func _process(delta):
	if get_tree().paused == false:
		control(delta)
	if not PlayerEffects.empty() and TickBool == false:
		TickBool = true
		yield(get_tree().create_timer(1,false),"timeout") # Give a small timeout
		EffectDecrement()
		TickBool = false
	if isSleeping:
		velocity = Vector2.ZERO
	if not Dead and get_tree().paused == false and not isSleeping:
		move_and_slide(velocity)

func searchForItem(itemId):
	if Inventory.has(itemId):
		return [true, Inventory[itemId]]
	else:
		return [false, 0]
		
func _on_MainMenu_popup_hide():
	get_tree().paused = false
	invOpen = false

func WipeInventoryElements(Pathway):
	var VB = get_node(Pathway)
	for c in VB.get_children():
		if "NewItem" in c.name:
			c.queue_free()

func _on_Inv_popup_hide():
	invOpen = false
	get_tree().paused = false
	WipeInventoryElements("../CanvasLayer/Inv/ScrollContainer/VBoxContainer/")
	WipeInventoryElements("../CanvasLayer/Crafting/ScrollContainer/VBoxContainer/")
	#var VB = get_node("../CanvasLayer/Inv/ScrollContainer/VBoxContainer/")
	#for c in VB.get_children():
		#if "NewItem" in c.name:
		#	c.queue_free()
	#var CB = get_node("../CanvasLayer/Crafting/ScrollContainer/VBoxContainer/")
	#for c in CB.get_children():
		#if "NewItem" in c.name:
		#	c.queue_free()
			

func TakeBPressed(Info):
	var Amount = Info[0]
	var ItemID = Info[1]
	var StorageDict = Info[2]
	var ItemIter= Info[3]
	var stIID = str(Info[1])
	var numberOfItems = int(StorageDict[stIID])
	if numberOfItems - Amount < 0:
		Amount = numberOfItems
	var newVal = numberOfItems - Amount
	StorageDict[stIID] = newVal
	if int(StorageDict[stIID])  < 1:
		StorageDict.erase(stIID)
	if Inventory.has(ItemID):
		Inventory[ItemID] += Amount
	else:
		Inventory[ItemID] = Amount
	WipeInventoryElements("../CanvasLayer/ChestDeposit/ScrollContainer/VBoxContainer/")	
	DisplayInventoryElements("../CanvasLayer/ChestDeposit/ScrollContainer/VBoxContainer/","ChestBlockInventory",StorageDict)
	WipeInventoryElements("../CanvasLayer/ChestInventory/ScrollContainer/VBoxContainer/")
	DisplayInventoryElements("../CanvasLayer/ChestInventory/ScrollContainer/VBoxContainer/","ChestUserInventory",StorageDict)

func StoreBPressed(Info):
	var Amount = Info[0]
	var ItemID = Info[1]
	var StorageDict = Info[2]
	var ItemIter= Info[3]
	var stIID = str(Info[1])
	var numberOfItems = int(StorageDict[stIID])
	if numberOfItems - Amount < 0:
		Amount = numberOfItems
	var newVal = numberOfItems - Amount
	Inventory[ItemID] = newVal
	if Inventory[ItemID]  < 1:
		Inventory.erase(stIID)
	if StorageDict.has(ItemID):
		StorageDict[ItemID] += Amount
	else:
		StorageDict[ItemID] = Amount
	WipeInventoryElements("../CanvasLayer/ChestDeposit/ScrollContainer/VBoxContainer/")	
	DisplayInventoryElements("../CanvasLayer/ChestDeposit/ScrollContainer/VBoxContainer/","ChestBlockInventory",StorageDict)
	WipeInventoryElements("../CanvasLayer/ChestInventory/ScrollContainer/VBoxContainer/")
	DisplayInventoryElements("../CanvasLayer/ChestInventory/ScrollContainer/VBoxContainer/","ChestUserInventory",StorageDict)
	
# Fires when the player hovers their mouse over to the craft button.
func _on_DButton_mouse_entered(button):
	var iID = button.ItemID
	var CraftingUI = get_node("../CanvasLayer/Crafting")
	var HPanel = CraftingUI.get_node("HavePanel")
	var RPanel = CraftingUI.get_node("RecipePanel")
	var ItemRecipe = Items[iID]["Recipe"]
	var ItemStr = ""
	var Array1 = searchForItem(iID)
	for key in ItemRecipe.keys():
		var Array2 = searchForItem(key)
		ItemStr = ItemStr + str(Items[key]["name"],"x ",ItemRecipe[key]," | ",Array2[1],"\n")
	var RecText = RPanel.get_node("RecipeText")
	RecText.text = ItemStr
	var HText = HPanel.get_node("Label1")
	HText.text = str("HAVE x",Array1[1])

# Fires when the player presses the craft button.
func _on_DButton_mouse_pressed(button):
	var iID = button.ItemID # Get the real Item ID
	#Get crafting UI nodes
	var CraftingUI = get_node("../CanvasLayer/Crafting")
	var HPanel = CraftingUI.get_node("HavePanel")
	var RPanel = CraftingUI.get_node("RecipePanel")
	var ItemRecipe = Items[iID]["Recipe"] # Get the recipe dictionary
	var currentHave = 0
	var currentNeeded = len(ItemRecipe)
	# Compare if the player has the right items.
	for key in ItemRecipe.keys():
		if Inventory.has(key) and Inventory[key] >= ItemRecipe[key]:
			currentHave += 1 # The player has the correct amount for this resource.
	# Does the player have all the ingredients?
	if currentHave == currentNeeded:
		for key in ItemRecipe.keys():
			Inventory[key] -= ItemRecipe[key] # Remove the items.
			# Remove it from their inventory. if they no longer own the item.
			if Inventory[key] < 1:
				Inventory.erase(key)
		var AddAmnt = 1
		if Items[iID].has("CraftAmnt"): # Exception if you can get multiple of the same item once.
			AddAmnt = Items[iID]["CraftAmnt"]
		if Inventory.has(iID): 
			Inventory[iID] += AddAmnt # Increase the value to the dictionary.
		else:
			Inventory[iID] = AddAmnt # Create a new entry to the dictionary.
		$GUIButton.play() # Play a sound to indicate the crafting was successful.
	var ItemStr = ""
	var Array1 = searchForItem(iID) # Redisplaying craft resources.
	for key in ItemRecipe.keys():
		var Array2 = searchForItem(key)
		# Update how many resources they have
		ItemStr = ItemStr + str(Items[key]["name"],"x ",ItemRecipe[key]," | ",Array2[1],"\n")
	var RecText = RPanel.get_node("RecipeText")
	RecText.text = ItemStr
	var HText = HPanel.get_node("Label1")
	HText.text = str("HAVE x",Array1[1]) # Refresh how much they own now.
	
# Determines if the player can drop this item.
func ValidateDrop(itemID):
	var cDrop = false
	if Items[itemID].has("UseType"): # Is this usable?
		# Make sure the player can't drop something they're using.
		if Items[itemID]["UseType"] == "CarryBlock" and CarryInt != Items[itemID]["carryint"]: 
			cDrop = true
		# Same thing here, don't let them drop it if they're using this.
		if Items[itemID]["UseType"] == "Tool":
			if ItemCarrying != null:
				if CarryItem != itemID:
					cDrop =  true
				else:
					cDrop = false
			else:
				cDrop = true
	else: # Drop the item if it can be used.
		cDrop = true
	return cDrop
	
func DropButtonPressed(itemID,object):
	var currentAmnt = Inventory[itemID]
	if ValidateDrop(itemID):
		Inventory.erase(itemID)
		var CPos = get_node("../Terrain").world_to_map(global_position)
		var newPos = Vector2()
		var DropOffset = {
			"front":Vector2(0,1),
			"back":Vector2(0,-1),
			"left":Vector2(-1,0),
			"right":Vector2(1,0)
		}
		newPos = get_node("../Terrain").map_to_world(CPos + DropOffset[lastDirection])
		newPos = get_node("../Terrain").world_to_map(newPos)
		createItemDrop(itemID,newPos,get_node("../Scenery"),false,currentAmnt,false)
		object.queue_free()

# Fires when the USE button in the inventory is pressed.
func UseButtonPressed(itemID):
	AnimH(lastDirection,true)
	AnimH(lastDirection,false)
	if Items[itemID]["UseType"] == "CarryBlock":
		isCarrying = true
		CarryInt = Items[itemID]["carryint"]
		$BlockHold.texture.region = Items[itemID]["TextureRegion"]
		$BlockHold.visible = true
		get_node("../CanvasLayer/ToolUse").visible = true
		get_node("../CanvasLayer/ToolUse").text = str("USING: ",Items[itemID]["name"])
	if Items[itemID]["UseType"] == "Tool":
		var CarryPath = load(Items[itemID]["ToolScene"])
		ItemCarrying = CarryPath
		CarryItem = itemID
		get_node("../CanvasLayer/ToolUse").visible = true
		get_node("../CanvasLayer/ToolUse").text = str("USING: ",Items[itemID]["name"])


func _on_Node2D_updatePlayerUI():
	emit_signal("HealthChanged")
	emit_signal("StamChanged")
	CheckIsDead()
	


func _on_MainMenuButton_pressed():
	pass # Replace with function body.


func _on_ChestDeposit_popup_hide():
	get_node("../CanvasLayer/ChestInventory").hide()
	get_tree().paused = false
	invOpen = false
	WipeInventoryElements("../CanvasLayer/ChestDeposit/ScrollContainer/VBoxContainer/")


func _on_ChestInventory_popup_hide():
	get_node("../CanvasLayer/ChestDeposit").hide()
	get_tree().paused = false
	invOpen = false
	WipeInventoryElements("../CanvasLayer/ChestInventory/ScrollContainer/VBoxContainer/")
