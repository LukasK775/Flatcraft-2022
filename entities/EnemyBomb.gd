extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
var speed = 15
export var dir = "front"
var Hit = false
var Lifetime = 1000
var grav = 0
func _physics_process(delta):
	var VelVec2 = Vector2.ZERO
	grav = clamp(grav+0.05,0,5)
	var gravVec = Vector2(0,grav)
	$Arrow.global_rotation += 0.15
	if dir == "front":
		VelVec2 = Vector2(0,5)
	elif dir == "back":
		VelVec2 = Vector2(0,-5)
	elif dir == "left":
		VelVec2 = Vector2(-5,0)
	elif dir == "right":
		VelVec2 = Vector2(5,0)
	Lifetime = clamp(Lifetime - 1,0,1000)
	if Lifetime > 0:
		position += (VelVec2 + gravVec) * speed * delta
	else:
		queue_free()

var DamageValues = {
	1:0,
	2:0,
	3:0,
	4:1,
	5:2,
	6:2
}

func _on_ArrowArea_body_entered(body):
	if body.name == "Player":
		body.TakeDamage(DamageValues[int(get_node("../").GameDiff)],"notPlayer",position)
	if not "@Enemy@" in body.name or not "Enemy" in body.name:
		var explo = load("res://entities/enemyexp.tscn").instance()
		get_node("../").add_child(explo)
		explo.position = position
		explo._PoisonRing()
		queue_free()
