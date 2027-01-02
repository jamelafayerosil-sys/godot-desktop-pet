extends State
class_name Wander

@export var idleState: State
@export var sleepState: State
@export var desktopPet: CharacterBody2D
@export var sprite: AnimatedSprite2D
var wanderTime: float
var distance: float
var speed: float
var stateIndex: int

func randomize_timer():
	wanderTime = randf_range(3,5)
	distance = randf_range(-10,10)
	speed = randf_range(10,20)
	
func randomize_nextState():
	stateIndex = randi_range(1,20)
	
func do_nextState():
	if stateIndex == 1:
		return sleepState
	else:
		return idleState

func enter():
	randomize_timer()
	randomize_nextState()
	
func exit():
	pass
	
func update(delta):
	if wanderTime > 0:
		wanderTime -= delta
		return null
	elif wanderTime <= 0:
		return do_nextState()
	
func physicsUpdate(_delta):
	if desktopPet.yeeting:
		return
	if desktopPet.petting:
		desktopPet.velocity.x = 0
		return
	sprite.play("walking")
	desktopPet.velocity.x = distance * speed
