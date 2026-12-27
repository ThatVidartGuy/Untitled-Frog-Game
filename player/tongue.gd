extends Area2D

var dir : Vector2
var speed : float = 1500
var player : Node2D

@onready var tongue: Line2D = $Line2D
@onready var timer: Timer = $Timer
@onready var hit_particle: CPUParticles2D = $HitParticle

var point : Vector2
var localPoint : Vector2
var stopped : bool = false
var goBack : bool = false
var objGrabbed : Node2D
var objDeffaultGravity : float
var bringSpeed : float = 1000

func _ready() -> void:
	activate(false)

func activate(state: bool):
	visible =  state
	timer.start()
	goBack = false
	stopped = false
	objGrabbed = null
	
	var processState
	
	if state: processState =  Node.PROCESS_MODE_INHERIT
	else: processState = Node.PROCESS_MODE_DISABLED
	
	process_mode = processState
	
	for node in get_children():
		node.process_mode = processState

func _physics_process(delta: float) -> void:
	if !stopped and !goBack:
		position += dir * speed * delta
	
	if goBack:
		if objGrabbed != null:
			objGrabbed.gravity_scale = objDeffaultGravity
			objGrabbed = null
		
		position = position.move_toward(player.tongue_pos.global_position, speed * delta * 1.4)
		var dis = position.distance_to(player.tongue_pos.global_position)
		if(dis < .1):
			player.hasTongue = false
			player.tongueSticked = false
			activate(false)
	elif objGrabbed != null:
		var dir : Vector2 = player.global_position - objGrabbed.global_position
		dir = dir.normalized()
		objGrabbed.linear_velocity += dir * (bringSpeed / objGrabbed.mass) * delta
		position = objGrabbed.to_global(localPoint)
	
	tongue.set_point_position(0, to_local(player.tongue_pos.global_position))

func collision(col: Node2D):
	if stopped: return
	stopped = true
	hit_particle.emitting = true
	
	if col.is_in_group("Grabable"):
		objGrabbed = col
		objDeffaultGravity = objGrabbed.gravity_scale
		objGrabbed.gravity_scale = objDeffaultGravity / 3
		localPoint = col.to_local(position)
		
		var dir : Vector2 = player.global_position - objGrabbed.global_position
		dir = dir.normalized()
		objGrabbed.linear_velocity -= dir * (500 / objGrabbed.mass)
	else:
		point = position
		player.tongueSticked = true

func destroy():
	if stopped: return
	goBack = true
