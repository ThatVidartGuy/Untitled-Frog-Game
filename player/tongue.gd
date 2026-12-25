extends Area2D

var dir : Vector2
var speed : float = 1500
var player : Node2D

@onready var tongue: Line2D = $Line2D
@onready var timer: Timer = $Timer

var point : Vector2
var stopped : bool = false
var goBack : bool = false

func _ready() -> void:
	timer.start()

func _physics_process(delta: float) -> void:
	
	if !stopped and !goBack:
		position += dir * speed * delta
	
	if goBack:
		position = position.move_toward(player.tongue_pos.global_position, speed * delta)
		var dis = position.distance_to(player.tongue_pos.global_position)
		if(dis < .1):
			player.tonguesOut -= 1
			player.lastTongue = null
			queue_free()
	
	tongue.set_point_position(0, to_local(player.tongue_pos.global_position))

func collision(col: Node2D):
	if stopped: return
	stopped = true
	point = position
	player.lastTongue = self

func destroy():
	if stopped: return
	goBack = true
