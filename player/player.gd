extends CharacterBody2D

var speed := 25000.0
@export var eyes : Node2D
@export var body : Node2D
@export var legs : Node2D
@export var mouth : Node2D
@export var arm : Node2D

func _physics_process(delta: float) -> void:	
	
	var x = Input.get_axis("Left", "Right")
	var y = Input.get_axis("Up", "Down")
	var dir = Vector2(x, y)
	velocity = dir * speed * delta
	
	eyes.position = lerp(eyes.position, position, 1)
	body.position = lerp(body.position, position, .7)
	mouth.position = lerp(mouth.position, position, .7)
	legs.position = lerp(legs.position, position, .4)
	arm.position = lerp(arm.position, position, 1)
	
	move_and_slide()
