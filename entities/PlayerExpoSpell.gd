extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
var speed = 20
export var dir = "front"
var Hit = false
var Lifetime = 1000
export var Damage = 5
func _physics_process(delta):
	var VelVec2 = Vector2.ZERO
	if dir == "front":
		VelVec2 = Vector2(0,5)
	elif dir == "back":
		VelVec2 = Vector2(0,-5)
	elif dir == "left":
		VelVec2 = Vector2(-5,0)
	elif dir == "right":
		VelVec2 = Vector2(5,0)
	$Arrow.global_rotation += 0.2
	Lifetime = clamp(Lifetime - 1,0,1000)
	if Lifetime > 0:
		position += VelVec2 * speed * delta
	else:
		queue_free()

func _on_ArrowArea_body_entered(body):
	print(body.name)
	if "@Enemy@" in body.name or "Enemy" in body.name:
		body.Health -= Damage
		get_node("../Player").DamageNumber("Player",Damage,global_position)
		get_node("../Player/HitObj").play()
	if not "Player" in body.name:
		var poisRing = load("res://entities/spellexpplayer.tscn").instance()
		get_node("../").add_child(poisRing)
		poisRing.global_position = global_position
		poisRing._PoisonRing()
		queue_free()
