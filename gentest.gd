extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	var noise = OpenSimplexNoise.new() # Noise used for terrain generation
	var rng = RandomNumberGenerator.new() # RNG used for determining world randomness.
	for x in range(1,150):
				for z in range(1,150):
					var factor = noise.get_noise_2d(x*2,z*2)
					if factor <= 0.03:
						var OreChance = rng.randi_range(1,50)
						$Background.set_cell(x,z,2)
						if OreChance <= 2:
							$Scenery.set_cell(x,z,17)
						if OreChance >= 48:
							$Scenery.set_cell(x,z,18)
					if factor >= 0.03:
						$Background.set_cell(x,z,2)
						$Terrain.set_cell(x,z,2)
					if factor >= 0.14:
						$Background.set_cell(x,z,4)
						$Terrain.set_cell(x,z,-1)
						$Scenery.set_cell(x,z,-1)


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
