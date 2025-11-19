extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
var StartTimer = true
var Damages = {
	1:2,
	2:4,
	3:6,
	4:8,
	5:10,
	6:12,
}
func _PoisonRing():
	for CurrentNode in get_node("../").get_children():
		if CurrentNode.get("position"):
			var NodeDistance = CurrentNode.position.distance_to(position)
			if "Player" in CurrentNode.name and NodeDistance <= 35.1:
				CurrentNode.TakeDamage(Damages[int(get_node("../").GameDiff)],"notPlayer",CurrentNode.position)

func RemoveRing():
	queue_free()

func _ready():
	$EXPSound.play()
	$AoeArea.get_node("CPUParticles2D").emitting = true
	$DecayTimer.connect("timeout",self,"RemoveRing")
	var RingCol = $AoeArea.modulate
	var tween = $Tween
	tween.interpolate_property($AoeArea, "modulate",
	Color(255/255,27/255,3/255,1), Color(255/255,27/255,3/255,0), 0.8,
	Tween.TRANS_LINEAR, Tween.EASE_IN_OUT)
	tween.start()
# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
	
