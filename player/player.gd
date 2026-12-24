extends CharacterBody2D

@export_group("BodyParts")
@export var eyes : Node2D
@export var body : Node2D
@export var legs : Node2D
@export var mouth : Node2D
@export var arm : Node2D

func _ready() -> void:
	add_to_group("player")

func _process(delta: float) -> void:
	setParts()

func _physics_process(delta: float) -> void:		
	if !is_on_floor():
		velocity += get_gravity() * delta
	
	move_and_slide()

func setParts():
	eyes.position = lerp(eyes.position, position, 1)
	body.position = lerp(body.position, position, .7)
	mouth.position = lerp(mouth.position, position, .7)
	legs.position = lerp(legs.position, position, .4)
	var armPos = position
	armPos.y -= 6
	arm.position = lerp(arm.position, armPos, 1)
