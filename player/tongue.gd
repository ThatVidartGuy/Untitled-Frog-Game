extends CharacterBody2D

var dir : Vector2
var speed : float = 60000
func _physics_process(delta: float) -> void:
	velocity = dir * speed * delta
	move_and_slide()
