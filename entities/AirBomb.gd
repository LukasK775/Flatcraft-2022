extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.

var Damages = {
	1:3,
	2:4,
	3:4,
	4:5,
	5:6,
	6:7,
}

func _ready():
	var tween = $Tween
	tween.interpolate_property($ABomb, "modulate",
	Color(1,1,1,1), Color(0,1,1,1), 3,
	Tween.TRANS_LINEAR, Tween.EASE_IN_OUT)
	tween.start()
	yield(get_tree().create_timer(3),"timeout")
	$ABomb.visible = false
	$EXPSound.play()
	$EXP.emitting = true
	var PNode = get_node_or_null("../Player")
	if PNode:
		var PDistance = global_position.distance_to(PNode.global_position)
		if PDistance <= 30:
			PNode.TakeDamage(Damages[int(get_node("../").GameDiff)],"notPlayer",position)
	yield(get_tree().create_timer(3),"timeout")
	queue_free()


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
