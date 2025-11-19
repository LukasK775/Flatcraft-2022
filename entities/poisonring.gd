extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
var StartTimer = true
var PoisonCount = 0
var Damage = 0
func _PoisonRing():
	PoisonCount += 1
	Damage = clamp(Damage + PoisonCount,1,20)
	print(Damage, PoisonCount)
	for CurrentNode in get_node("../").get_children():
		if CurrentNode.get("position"):
			var NodeDistance = CurrentNode.position.distance_to(position)
			if "Player" in CurrentNode.name and NodeDistance <= 35.1:
				CurrentNode.TakeDamage(Damage,"notPlayer",CurrentNode.position)
			if "Enemy" in CurrentNode.name or "@Enemy@" in CurrentNode.name and NodeDistance <= 35.1:
				CurrentNode.Health -= Damage

func RemoveRing():
	queue_free()

func _ready():
	$ATime.connect("timeout",self,"_PoisonRing")
	$DecayTimer.connect("timeout",self,"RemoveRing")
	var RingCol = $AoeArea.modulate
	var tween = $Tween
	tween.interpolate_property($AoeArea, "modulate",
	Color(0.529,0.011,1,1), Color(0.529,0.011,1,0.5), 0.8,
	Tween.TRANS_LINEAR, Tween.EASE_IN_OUT)
	tween.start()
# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
	
