extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
var StartTimer = true
var HealthGain = 2
func _HealRing():
	for CurrentNode in get_node("../").get_children():
		if CurrentNode.get("position"):
			var NodeDistance = CurrentNode.position.distance_to(position)
			if "Player" in CurrentNode.name and NodeDistance <= 35.1:
				CurrentNode.Health = clamp(CurrentNode.Health + HealthGain,1,10)
				CurrentNode.DamageNumber("Heal",HealthGain,CurrentNode.position)
				CurrentNode.emit_signal("HealthChanged")

func RemoveRing():
	queue_free()

func _ready():
	$ATime.connect("timeout",self,"_HealRing")
	$DecayTimer.connect("timeout",self,"RemoveRing")
	var RingCol = $AoeArea.modulate
	var tween = $Tween
	tween.interpolate_property($AoeArea, "modulate",
	Color(23/255,255/255,3/255,1), Color(23/255,255/255,3/255,0.5), 0.8,
	Tween.TRANS_LINEAR, Tween.EASE_IN_OUT)
	tween.start()
# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
	
