extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	$Timer.connect("timeout",self,"Explode") 
	$Timer2.connect("timeout",self,"DelMine") 
	var tween = $Tween
	tween.interpolate_property($AirMine, "modulate",
	Color(1,1,1,1), Color(0,1,1,1), 3,
	Tween.TRANS_LINEAR, Tween.EASE_IN_OUT)
	tween.start()
	$Timer.start(3)

# Called every frame. 'delta' is the elapsed time since the previous frame.

var Damages = {
	1:4,
	2:5,
	3:6,
	4:7,
	5:8,
	6:9,
}

export var Hit = false

func DelMine():
	queue_free()

func Explode():
	if not Hit:
		Hit = true
		$AirMine.visible = false
		$EXPSound.play()
		$EXP.emitting = true
		var PNode = get_node_or_null("../Player")
		if PNode:
			var PDistance = global_position.distance_to(PNode.global_position)
			print(PDistance)
			if PDistance <= 30:
				PNode.TakeDamage(Damages[int(get_node("../").GameDiff)],"notPlayer",position)
		$Timer2.start(3)
	
#func _physics_process(delta):
	#pass
	

func _on_MineArea_body_entered(body):
	if body.name == "Player":
		Explode()
