extends State
class_name Sleeping

@export var idleState: State
@export var desktopPet: CharacterBody2D
@export var sprite: AnimatedSprite2D
var sleepTime: float

func randomize_timer():
	sleepTime = randf_range(10,30)

func enter():
	randomize_timer()
	
func exit():
	pass
	
func update(delta):
	if sleepTime > 0:
		sleepTime -= delta
		return null
	elif sleepTime <= 0:
		return idleState
	
func physicsUpdate(_delta):
	if desktopPet.yeeting or desktopPet.petting:
		return
	sprite.play("sleeping")
	desktopPet.velocity.x = 0
	
