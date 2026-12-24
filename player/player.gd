extends CharacterBody2D

@export_group("BodyParts")
@export var eyes : Node2D
@export var body : Node2D
@export var legs : Node2D
@export var mouth : Node2D
@export var arm : Node2D

@export_group("Tongue")
const TONGUE = preload("uid://c2idyyxjuj575")
var tonguesOut : int = 0
var maxTongues : int = 1
var lastTongue : Node2D
@export var hookSpeed : float = 2500


func _process(delta: float) -> void:
		setParts()
		
		if lastTongue != null:
			if(Input.is_action_just_pressed("RightClick") or Input.is_action_just_pressed("Click")):
				lastTongue.goBack = true
		
		if Input.is_action_just_pressed("Click"):
			shootTongue()

func shootTongue():
	if tonguesOut >= maxTongues:
		return

	tonguesOut += 1
	var dir = get_global_mouse_position() - global_position
	dir = dir.normalized()
	
	var tongue = TONGUE.instantiate()
	get_tree().current_scene.add_child(tongue)
	tongue.global_position = global_position
	tongue.dir = dir
	tongue.player = self
	tongue.rotation = dir.angle()

func _physics_process(delta: float) -> void:		
	if !is_on_floor() and (lastTongue == null or lastTongue.goBack):
		velocity += get_gravity() * delta
	
	if lastTongue != null and !lastTongue.goBack:
		var dir: Vector2 = lastTongue.point - global_position
		dir = dir.normalized()
		velocity += dir * hookSpeed * delta	
	elif is_on_floor():
		velocity = Vector2.ZERO
	
	move_and_slide()

func setParts():
	eyes.position = lerp(eyes.position, position, 1)
	body.position = lerp(body.position, position, .7)
	mouth.position = lerp(mouth.position, position, .7)
	legs.position = lerp(legs.position, position, .4)
	var armPos = position
	armPos.y -= 6
	arm.position = lerp(arm.position, armPos, 1)
