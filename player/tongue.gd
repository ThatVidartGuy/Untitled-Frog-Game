extends Area2D

var dir : Vector2
var speed : float = 1500
var player : Node2D

@onready var tongue: Line2D = $Line2D
@onready var timer: Timer = $Timer

var point : Vector2
var stopped = false

func _ready() -> void:
	timer.start()

func _physics_process(delta: float) -> void:
	if !stopped: position += dir * speed * delta
	tongue.set_point_position(0, to_local(player.global_position))

func collision(col: Node2D):
	if stopped: return
	stopped = true
	point = position
	player.lastTongue = self

func destroy():
	if stopped: return
	player.tonguesOut -= 1
	queue_free()
