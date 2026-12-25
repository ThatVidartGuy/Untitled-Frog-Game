extends CharacterBody2D

@export_group("BodyParts")
@onready var legs: Sprite2D = $Sprite/Legs
@onready var body: Sprite2D = $Sprite/Body
@onready var mouth: Sprite2D = $Sprite/Mouth
@onready var eyes: Sprite2D = $Sprite/Eyes
@onready var pupils: Sprite2D = $Sprite/Pupils
@onready var arm: Sprite2D = $Sprite/Arm
@onready var tongue_pos: Node2D = $TonguePos

@export_group("Tongue")
const TONGUE = preload("uid://c2idyyxjuj575")
var tonguesOut : int = 0
var maxTongues : int = 1
var lastTongue : Node2D
@export var hookSpeed : float = 2500


func _process(delta: float) -> void:
		setParts()
		
		if lastTongue != null:
			if(Input.is_action_just_pressed("Click")):
				lastTongue.goBack = true
		
		if tonguesOut == 0: mouth.frame = 6
		else : mouth.frame =8
		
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
	tongue.global_position = tongue_pos.global_position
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
	setEye()

func setEye():
	var dir = get_global_mouse_position() - global_position
	dir = dir.normalized()
	pupils.offset = dir * 2
