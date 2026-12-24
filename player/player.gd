extends CharacterBody2D

@export_group("BodyParts")
@export var eyes : Node2D
@export var body : Node2D
@export var legs : Node2D
@export var mouth : Node2D
@export var arm : Node2D

@export_group("Tongue")
@export var tongue : Line2D
@export var claw : Node2D
@export var ray : RayCast2D

var clickedPos : Vector2
var posToGo : Vector2
var dirClick : Vector2
var clicked : bool

func _physics_process(delta: float) -> void:		
	move(delta)
	
	tongue.position = mouth.position
	
	if position.distance_to(posToGo) > 80 and clicked:
		position = lerp(position, posToGo, .1)
	else:
		ray.target_position = Vector2.ZERO
		posToGo = Vector2.ZERO
		clicked = false
	
	if Input.is_action_just_pressed("Click"):
		clickedPos = get_global_mouse_position()
		
		clicked = true
		var dir = clickedPos - position
		dirClick = dir.normalized()
	else:
		if ray.is_colliding():
			clickedPos = ray.get_collision_point()
			posToGo = clickedPos
	
	if clicked: ray.target_position = to_local(clickedPos)
	
	move_and_slide()

func move(delta: float):
	if(!is_on_floor()):
		velocity = get_gravity() * delta
	
	eyes.position = lerp(eyes.position, position, 1)
	body.position = lerp(body.position, position, .7)
	mouth.position = lerp(mouth.position, position, .7)
	legs.position = lerp(legs.position, position, .4)
	
	var armPos = position
	armPos.y -= 6
	arm.position = lerp(arm.position, armPos, 1)
	var rot : float = 0
	if velocity.x != 0: rot = velocity.normalized().x * 70
	if velocity.y != 0: rot /= 2
	arm.rotation_degrees = lerp(arm.rotation_degrees, rot, .2)
