extends KinematicBody2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.

export (int) var Health = 15
export (int) var Damage = 2
export (bool) var SunDamage = true # Exporting variables so they can be used in other scripts
export (int) var MoveSpeed = 22
export (int) var SpawnedLayer = 0
export (bool) var KB
export (Vector2) var velocity = Vector2.ZERO
export (String) var EnemyName = "Ninja"
var LastGoodPos = Vector2(0,0)
var isChasing = false
var attackCooldown = false
var Dead = false
var lDir = "front"
var atFrame = 0
var noScore = false

func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.

var player = null

var DamageValues = { # Damage based on the difficulty the player picked.
	1:2,
	2:2,
	3:3,
	4:3,
	5:4,
	6:5,
}

func AnimH(dir,toggle):
	lDir = dir
	if toggle == true:
		if dir == "left":
			$Sprite.flip_h = true
			$AnimPlayer.play("walk_side")
		if dir == "right":
			$AnimPlayer.play("walk_side")
			$Sprite.flip_h = false
		if dir == "front":
			$AnimPlayer.play("walk_front")
		if dir == "back":
			$AnimPlayer.play("walk_down")
	else:
		$AnimPlayer.stop()


func HandleDeath(): # Reduce enemy count when player defeats enemy.
	var Player = get_node("../Player")
	Dead =true
	$Death.emitting = true
	$Sprite.visible = false
	$CollisionShape2D.disabled = true
	if not noScore:
		Player.AddScore(35)
	var TilePos = get_node("../Terrain").world_to_map(global_position)
	Player.createItemDrop(48,TilePos,get_node("../Terrain"),true,null,true)
	yield(get_tree().create_timer(2),"timeout")
	queue_free()
	get_node("../").EnemyCount -= 1

var BurnCD = false
var rangedAT = false
var doingrangedAT = false

func _physics_process(delta):
	velocity = Vector2.ZERO
	if get_node("../").CurrentLayer != SpawnedLayer:
		queue_free()
	if Health < 1 and Dead == false:
		HandleDeath()
		Dead = true
	atFrame += 1
	#print(atFrame)
	if atFrame >= 200:
		atFrame = 0
		rangedAT = true
	if global_position[0] <= 14 and not Dead: # Remove the enemy if they went out of bounds. Not sure why this happens.
		Dead = true
		noScore = true
		HandleDeath()
	if position[0] <= 14 and not Dead:
		Dead = true
		noScore = true
		HandleDeath()
	if get_node("../").CurrentLayer == 2: # Zombies will not live within the day time.
		if get_node("../").Night == false:
			if BurnCD == false and Health > 0 and get_node("../").CurrentLayer == SpawnedLayer:
				BurnCD = true
				Health -= 1
				var PNode = get_node("../Player")
				PNode.DamageNumber("Player",1,position)
				yield(get_tree().create_timer(0.5),"timeout")
				BurnCD = false
				if Health < 1:
					HandleDeath()
	if player and player.get("Health") > 0 and Health >= 1 and not doingrangedAT: # Only chase if the player isn't dead
		velocity = position.direction_to(player.position) * MoveSpeed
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
		var distance = position.distance_to(player.position)
		var atRanges = {
			"front":11.5,
			"left":8,
			"right":8,
			"back":11.5,
			"none":0,
		}
		if distance <= 500 and rangedAT:
			rangedAT = false
			doingrangedAT = true
			$AnimPlayer.stop()
			$AnimPlayer.play("starspin")
			yield(get_tree().create_timer(1),"timeout")
			var Dirs = ["front","back","left","right"]
			for i in range(4):
				var Arrow = load("res://entities/NStar.tscn").instance()
				get_node("../").add_child(Arrow)
				Arrow.dir = Dirs[i-1]
				var posNodes = {
					"front":$ItemPosDown,
					"back":$ItemPosUp,
					"left":$ItemPosLeft,
					"right":$ItemPosRight
				}
				Arrow.global_position = posNodes[Dirs[i-1]].global_position
			doingrangedAT = false
		if distance < atRanges[lDir]: # Is the enemy close enough? If so attack
			if player.Health > 0 and attackCooldown == false:
				attackCooldown = true
				var realDMG = DamageValues[int(get_node("../").GameDiff)]
				player.TakeDamage(realDMG,"notPlayer",position)
				player.move_and_slide(velocity*delta)
				yield(get_tree().create_timer(0.5),"timeout")
				attackCooldown = false
	else:
		if not doingrangedAT:
			AnimH("none",false)
	if KB:
		KB = false
		velocity *= -15
	velocity = move_and_slide(velocity)

	

func _on_Area2D_body_entered(body):
	if body.name == "Player":
		player = body

func _on_Area2D_body_exited(body):
	if body.name == "Player":
		player = null
		AnimH("none",false)

func shootArrow(lastD):
	var spriteDirs = {
		"front":{
			"textureRegion":Rect2(),
			"flipV":false,
			"posN":$ItemPosDown,
		},
		"back":{
			"textureRegion":Rect2(),
			"flipV":true,
			"posN":$ItemPosDown,
		},
		"left":{
			"textureRegion":Rect2(),
			"flipV":true,
			"posN":$ItemPosDown,
		},
		"right":{
			"textureRegion":Rect2(),
			"flipV":true,
			"posN":$ItemPosDown,
		},
	}

func _on_ArrowArea_body_entered(body):
	pass # Replace with function body.
