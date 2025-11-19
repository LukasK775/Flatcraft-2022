extends KinematicBody2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.

export (int) var Health = 400
export (int) var Damage = 2
export (bool) var SunDamage = true # Exporting variables so they can be used in other scripts
export (int) var MoveSpeed = 55
export (int) var SpawnedLayer = 0
export (bool) var KB = false
export (Vector2) var velocity = Vector2.ZERO
export (String) var EnemyName = "AirWizard"
var LastGoodPos = Vector2(0,0)
var isChasing = false
var attackCooldown = false
var Dead = false




# Called every frame. 'delta' is the elapsed time since the previous frame.

var player = null

var DamageValues = { # Damage based on the difficulty the player picked.
	1:3,
	2:4,
	3:5,
	4:7,
	5:8,
	6:10,
}

func AnimH(dir,toggle):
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
	get_node("../").AirWDefeat = true
	var SNode = get_node("../Scenery")
	var TilePos = SNode.world_to_map(global_position)
	SNode.set_cell(TilePos.x,TilePos.y,21+int(get_node("../").GameDiff))
	$EXPSound.play()
	$CollisionShape2D.disabled = true
	Player.AddScore(1000)
	yield(get_tree().create_timer(2),"timeout")
	queue_free()
	get_tree().paused = true
	get_node("../CanvasLayer/VictoryPopup").popup()
	get_node("../CanvasLayer/VictoryPopup/ScoreCount").bbcode_text = str("[center] SCORE:",get_node("../").Score," [/center]")

var BurnCD = false
var EnemyRNG = RandomNumberGenerator.new()
var ATC = 0
var SpecialAttack = false
var doingAttack = false
var ATIndex = -1
export var DiffHealths = {
	1:350,
	2:400,
	3:600,
	4:800,
	5:1200,
	6:2400
}
var maxHP = 350
func _ready():
	randomize()
	var Diff = int(get_node("../").GameDiff)
	var GM = int(get_node("../").GameGM)
	maxHP = DiffHealths[Diff]
	if GM == 3:
		maxHP *= 2
func _process(delta):
	var hpPerc = (Health/maxHP)*100
	$HPPercent.bbcode_text = str("[center]",int(round(hpPerc)),"%[/center]")
	$HPPercent.modulate = lerp(Color(1,0,0,1),Color(0,1,0,1),float(Health/maxHP))
func _physics_process(delta):
	velocity = Vector2.ZERO
	
	if get_node("../").CurrentLayer != SpawnedLayer:
		queue_free()
	if Health < 1 and Dead == false:
		HandleDeath()
		Dead = true
	ATC += 1
	if ATC > 10:
		ATC = 0
	if player and player.get("Health") < 1:
		queue_free()
	if player and player.get("Health") > 0 and Health >= 1 and doingAttack == false: # Only chase if the player isn't dead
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
		if distance < 11.5: # Is the enemy close enough? If so attack
			if player.Health > 0 and attackCooldown == false:
				attackCooldown = true
				player.TakeDamage(Damage,"notPlayer",position)
				player.move_and_slide(velocity*delta)
				yield(get_tree().create_timer(0.5),"timeout")
				attackCooldown = false
		if distance > 8 and distance < 105 and ATC == 10 and SpecialAttack == false: # Ranged attack
			var AttackChance = EnemyRNG.randi_range(1,10)
			ATIndex += 1
			if ATIndex > 9:
				ATIndex = 0
			if AttackChance == 10:
				doingAttack = true
				SpecialAttack = true
				$AnimPlayer.stop()
				$AnimPlayer.play("special_spinattack")
				yield(get_tree().create_timer(1),"timeout")
				var AttackPattern = [1,1,2,3,2,3,1,3,3,1]
				var AttackType = AttackPattern[ATIndex]
				if AttackType == 1: # Star Burst
					for it in range(3):
						for i in range(8):
							var newStar = load("res://entities/AirStar.tscn").instance()
							get_node("../").add_child(newStar)
							newStar.global_position = global_position
							newStar.rot = 0 + (45*i) + 15*(it-1)
							yield(get_tree().create_timer(0.01,false),"timeout")
						yield(get_tree().create_timer(0.1,false),"timeout")
				if AttackType == 2: # Bomb Summon
					for it in range(3):
						var newBomb = load("res://entities/AirBomb.tscn").instance()
						get_node("../").add_child(newBomb)
						newBomb.global_position = player.global_position
						yield(get_tree().create_timer(0.5,false),"timeout")
				if AttackType == 3: # Mine Scatter
					for it in range(8):
						var newBomb = load("res://entities/AirMine.tscn").instance()
						get_node("../").add_child(newBomb)
						newBomb.global_position = global_position + Vector2(EnemyRNG.randi_range(-50,50), EnemyRNG.randi_range(-50,50))
						yield(get_tree().create_timer(0.05,false),"timeout")
				yield(get_tree().create_timer(1),"timeout")
				$AnimPlayer.stop()
				doingAttack = false
				SpecialAttack = false
	else:
		if not SpecialAttack:
			AnimH("none",false)
	if KB:
		velocity = velocity * -3
		yield(get_tree().create_timer(0.2),"timeout")
		KB = false
	velocity = move_and_slide(velocity)

	

func _on_Area2D_body_entered(body):
	if body.name == "Player":
		player = body

func _on_Area2D_body_exited(body):
	if body.name == "Player":
		player = null
		AnimH("none",false)
