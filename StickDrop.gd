extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"

var pickedUp = false
var DropC
export (int) var ItemID = 0
export (int) var Amount = 0
export (Vector2) var initPos = Vector2.ZERO
export (Vector2) var chosenPos = Vector2.ZERO
export (Vector2) var secondChosenPos = Vector2.ZERO
export (bool) var DoesAnim = false
# Called when the node enters the scene tree for the first time.


func _quadratic_bezier(p0: Vector2, p1: Vector2, p2: Vector2, t: float):
	var q0 = p0.linear_interpolate(p1, t)
	var q1 = p1.linear_interpolate(p2, t)
	var r = q0.linear_interpolate(q1, t)
	return r

var rHeight = Vector2.ZERO

func _ready():
	randomize()
	var rng = RandomNumberGenerator.new()
	rng.seed = randi()
	rHeight = rng.randf_range(-2,-1)
	DropC = rng.randi_range(2,5)
	yield(get_tree().create_timer(8,false),"timeout")
	if pickedUp == false:
		$Stick/Anim.play("disappear")
	yield(get_tree().create_timer(2.5,false),"timeout")
	if pickedUp == false:
		$Stick.queue_free()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
var CurvePath1 = 0
var CurvePath2 = 0
func _process(delta):
	if DoesAnim and CurvePath1 < 1:
		CurvePath1 = clamp(CurvePath1+delta*2,0,1)
		global_position = _quadratic_bezier(initPos,initPos+Vector2(0,rHeight),chosenPos,CurvePath1)
	if DoesAnim and not CurvePath1 < 1 and CurvePath2 < 1:
		CurvePath2 = clamp(CurvePath2+delta*2,0,1)
		global_position = _quadratic_bezier(chosenPos,chosenPos+Vector2(0,rHeight),secondChosenPos,CurvePath2)


func _on_Drop_body_entered(body):
	if body.name == "Player":
		if pickedUp == false:
			$Stick/Pickup.play()
			if body.Inventory.has(ItemID):
				body.Inventory[ItemID] += Amount
			else:
				body.Inventory[ItemID] = Amount
			pickedUp = true
		yield(get_tree().create_timer(0.2),"timeout")
		if get_node("Stick"):
			$Stick.queue_free()
		pass # Replace with function body.
