extends State
class_name Idle

@export var wanderState: State
@export var sleepState: State
@export var desktopPet: CharacterBody2D
@export var sprite: AnimatedSprite2D
var idleTime: float
var stateIndex: int

func randomize_timer():
	idleTime = randf_range(5,10)

func randomize_nextState():
	stateIndex = randi_range(1,20)
	
func do_nextState():
	if stateIndex == 1:
		return sleepState
	else:
		return wanderState

func enter():
	randomize_timer()
	randomize_nextState()
	
func exit():
	pass
	
func update(delta):
	if idleTime > 0:
		idleTime -= delta
		return null
	elif idleTime <= 0:
		return do_nextState()
	
func physicsUpdate(_delta):
	if desktopPet.spawning:
		return
	if desktopPet.yeeting or desktopPet.petting:
		return
	sprite.play("idle")
	desktopPet.velocity.x = 0
