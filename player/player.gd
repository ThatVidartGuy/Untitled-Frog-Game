extends CharacterBody2D

@export_group("BodyParts")
@onready var legs: Sprite2D = $Sprite/Legs
@onready var body: Sprite2D = $Sprite/Body
@onready var mouth: Sprite2D = $Sprite/Mouth
@onready var eyes: Sprite2D = $Sprite/Eyes
@onready var pupils: Sprite2D = $Sprite/Pupils
@onready var arm: Sprite2D = $Sprite/Arm
@onready var tongue_pos: Node2D = $TonguePos
@onready var sprites: Node2D = $Sprite
var lastPos : Vector2
var disLastPos : float

@export_group("Tongue")
@export var tongue : Node2D
var hasTongue : bool = false
var tongueSticked : bool = false
var maxTongues : int = 1
@export var hookSpeed : float = 2500
@onready var slide_particle: CPUParticles2D = $SlideParticle


func _process(delta: float) -> void:
		disLastPos = global_position.distance_to(lastPos)
		setParts()
		
		if(is_on_wall()):
			slide_particle.position = get_wall_normal() * -20
			slide_particle.emitting = true
		else:
			slide_particle.emitting = false
		
		if hasTongue:
			if(Input.is_action_just_pressed("Click")):
				tongue.goBack = true
		
		if hasTongue: mouth.frame = 6
		else : mouth.frame =8
		
		if Input.is_action_just_pressed("Click"):
			shootTongue()

func shootTongue():
	if hasTongue:
		return

	hasTongue = true
	var dir = get_global_mouse_position() - global_position
	dir = dir.normalized()
	
	tongue.global_position = tongue_pos.global_position
	tongue.dir = dir
	tongue.player = self
	tongue.rotation = dir.angle()
	tongue.activate(true)
	
func _physics_process(delta: float) -> void:		
	if !is_on_floor() and (!tongueSticked or tongue.goBack):
		if not abs(velocity.y) >= 1000 and not disLastPos < .001:
			velocity += get_gravity() * delta
		
	
	if tongueSticked and !tongue.goBack:
		var dir: Vector2 = tongue.point - global_position
		dir = dir.normalized()
		
		lastPos = global_position
		var canMove : bool = true
		
		if abs(velocity.x) >= 100 or abs(velocity.y) >= 100:
			if disLastPos < .2:
				canMove = false
		
		if canMove:
			velocity += dir * hookSpeed * delta 
		
	elif is_on_floor():
		velocity = lerp(velocity, Vector2.ZERO, .1)
	
	setSpriteSize()
	move_and_slide()
	
func setParts():	
	eyes.global_position = lerp(eyes.global_position, global_position, 1)
	body.global_position = lerp(body.global_position, global_position, .7)
	mouth.global_position = lerp(mouth.global_position, global_position, .7)
	legs.global_position = lerp(legs.global_position, global_position, .4)
	
	var armPos = global_position
	armPos.y -= 6
	arm.global_position = lerp(arm.global_position, armPos, 1)
	setEye()
	
func setEye():
	var dir = get_global_mouse_position() - global_position
	dir = dir.normalized()
	pupils.global_position = global_position + dir * 2
func setSpriteSize():
	var vel = abs(velocity)
	var y = abs(velocity.y) > 1
	var x = abs(velocity.x) > 1
	
	print(velocity)
	
	if (x or y) and disLastPos > 2:
		if(vel.x > vel.y):
			var shouldScale =  1 + vel.x / 5000
			sprites.scale.x = lerp(sprites.scale.x, shouldScale, .2)
			
			sprites.scale.y = lerp(sprites.scale.y, 1.0, .5)
			resetParts()
		else:
			var shouldScale =  1 + vel.y / 5000
			sprites.scale.y = lerp(sprites.scale.y, shouldScale, .2)
			
			sprites.scale.x = lerp(sprites.scale.x, 1.0, .5)
			resetParts()
	else:
		sprites.scale = lerp(sprites.scale, Vector2.ONE, .5)
		resetParts()
	
func resetParts():
	eyes.global_position = global_position
	body.global_position = global_position
	mouth.global_position = global_position
	legs.global_position = global_position
