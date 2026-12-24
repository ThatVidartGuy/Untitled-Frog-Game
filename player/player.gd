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

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta: float) -> void:		
	move(delta)
	
	if Input.is_action_just_pressed("Click"):
		var mousePos= get_local_mouse_position()
		tongue.clear_points()
		tongue.add_point(Vector2.ZERO)
		tongue.add_point(mousePos)
		
		var dir = (get_global_mouse_position() - global_position).normalized()
		claw.position = mousePos
		claw.rotation = dir.angle()
	
func move(delta: float):
	if(!is_on_floor()):
		velocity.y = gravity * delta
	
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
	
	move_and_slide()
