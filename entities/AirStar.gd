extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
var speed = 22
export var rot = 0
var Hit = false
var Lifetime = 1000
func _physics_process(delta):
	var VelVec2 = Vector2(cos(rot),sin(rot)) * 5
	$AirStar.global_rotation += 0.15
	Lifetime = clamp(Lifetime - 1,0,1000)
	if Lifetime > 0:
		position += VelVec2 * speed * delta
	else:
		queue_free()

var DamageValues = {
	1:2,
	2:3,
	3:4,
	4:5,
	5:6,
	6:7
}

func _on_ArrowArea_body_entered(body):
	if body.name == "Player":
		body.TakeDamage(DamageValues[int(get_node("../").GameDiff)],"notPlayer",position)
		queue_free()
