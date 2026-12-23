extends CharacterBody2D

##Movement
@export_group("Movement")
@export var aceleration := 50.0
@export var deaceleration := 100.0
@export var maxSpeed := 500.0

##Jump
@export_group("Jump")
@export var maxGravity := 500.0
@export var jumpForce := 500.0
@export var maxJump := 500.0
var timeInAir := 0.0
@export var coyoteTime := .2
var pressedJump := false
var jumpBuffer := 0.0

func _ready() -> void:
	timeInAir = coyoteTime

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		var down = velocity.y + get_gravity().y * delta
		if down >= maxGravity:
			down = maxGravity
		velocity.y = down
		
		if timeInAir > 0:
			timeInAir -= delta
	else:
		timeInAir = coyoteTime	
	
	if(Input.is_action_just_pressed("Jump") or pressedJump):
		if is_on_floor() or timeInAir > 0:
			pressedJump = false
			velocity.y = -jumpForce
			timeInAir = 0	
			jumpBuffer = 0
		else:
			pressedJump = true
	
	if(pressedJump):
		if jumpBuffer > 0.1:
			pressedJump = false
			jumpBuffer = 0
		else:
			jumpBuffer += delta
			
	
	var dir = Input.get_axis("Left", "Right")
	if dir:
		velocity.x = move_toward(velocity.x, dir * maxSpeed, aceleration)
	else:
		velocity.x = move_toward(velocity.x, 0, deaceleration)
	
	move_and_slide()
