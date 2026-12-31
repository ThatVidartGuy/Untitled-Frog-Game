extends Camera2D

@onready var player: CharacterBody2D = $"../Player"

var topPos : float
var bottomPos : float
var differenceHeight: float
var shouldHeight : float

var posOffsetPower = (.1 * Vector2(1, -0.5625))

func _ready() -> void:
	differenceHeight = ProjectSettings.get_setting("display/window/size/viewport_height")
	#differenceHeight *= .9
	topPos = 0
	bottomPos = differenceHeight
	
func _process(delta: float) -> void:
	if player.position.y < topPos: #arriba
		shouldHeight -= differenceHeight
		topPos -= differenceHeight
		bottomPos -= differenceHeight
	if player.position.y > bottomPos: #arriba
		shouldHeight += differenceHeight
		bottomPos += differenceHeight
		topPos += differenceHeight
	
func _physics_process(delta: float) -> void:
	offset.y = lerp(offset.y, shouldHeight, .5)
