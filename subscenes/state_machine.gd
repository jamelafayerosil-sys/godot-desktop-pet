extends Node

@export var initialState: State
var currentState: State

func transitionTo(newState: State):
	if newState == currentState:
		return
	currentState.exit()
	currentState = newState
	currentState.enter()

func _ready() -> void:
	currentState = initialState
	currentState.enter()
	
func _physics_process(delta: float) -> void:
	var nextState = currentState.physicsUpdate(delta)
	if nextState != null:
		transitionTo(nextState)
		
func _process(delta: float) -> void:
	var nextState = currentState.update(delta)
	if nextState != null:
		transitionTo(nextState)
		
