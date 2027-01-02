extends CharacterBody2D

@export var sprite: AnimatedSprite2D
@export var nametag: ColorRect
@export var squeak: AudioStreamPlayer2D
@export var pet: AudioStreamPlayer2D
const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const gravity = 980

var pickedUp = false
var petting = false
var yeeting = false
var spawning = false

var dragOffset = Vector2.ZERO
var previousAnimation

var currentMousePosition: float
var previousMousePosition: float
var mouseDisplacement: float

func spawnSelf():
	spawning = true
	sprite.visible = false
	await get_tree().create_timer(0.1).timeout
	sprite.visible = true
	sprite.play("spawning")
	await get_tree().create_timer(1).timeout
	spawning = false
	
func _ready() -> void:
	nametag.visible = false
	spawnSelf()

func _physics_process(delta: float) -> void:
	var prevVelocity = velocity
	if pickedUp:
		return

	if not is_on_floor():
		velocity.y += gravity * delta
	elif is_on_floor():
		sprite.rotation_degrees = 0

	move_and_slide()
	handle_animation()
	
	if yeeting and is_on_floor():
		spriteSquish()
		yeeting = false
	elif yeeting and is_on_wall():
		squeak.play()
		velocity.x = -prevVelocity.x
		
	if not get_viewport_rect().has_point(global_position):
		get_tree().reload_current_scene()
	
func _process(delta: float) -> void:
	var target_rotation = clamp(mouseDisplacement * 5.0, -50.0, 50.0)
	currentMousePosition = get_global_mouse_position().x
	if pickedUp:
		global_position = get_global_mouse_position() + dragOffset
		sprite.play("dragging")
		mouseDisplacement = currentMousePosition - previousMousePosition
		sprite.rotation_degrees = lerp(sprite.rotation_degrees, target_rotation, 10.0 * delta)
	previousMousePosition = currentMousePosition
	
	if yeeting:
		sprite.rotation_degrees += clamp(mouseDisplacement * 2.0, -5.0, 5.0)

func handle_animation():
	if petting:
		return
		
	if velocity.x > 0:
		sprite.flip_h = true
	elif velocity.x < 0:
		sprite.flip_h = false
		
	if yeeting:
		sprite.play("falling")
		
func pet_event():
	if petting:
		pet.play()
		sprite.play("petted")
		velocity.x = 0
		await get_tree().create_timer(3).timeout
		petting = false
	else:
		sprite.play(previousAnimation)
		
func applyInitialVelocity():
	velocity.x = mouseDisplacement * 15
	velocity.y = -300
	
func randomizePitch():
	squeak.pitch_scale = randf_range(0.8,1.5)
	pet.pitch_scale = randf_range(0.8,1.5)
	
func spriteSquish():
	randomizePitch()
	squeak.play()
	var tween = create_tween()
	tween.tween_property(sprite, "scale", Vector2(2.0, 0.6), 0.1)
	tween.tween_property(sprite, "scale", Vector2(0.6, 2.0), 0.1)
	tween.tween_property(sprite, "scale", Vector2(1.5, 1.5), 0.1)
	
func _on_button_button_down() -> void:
	pickedUp = true
	previousAnimation = sprite.animation
	dragOffset = global_position - get_global_mouse_position()
	previousMousePosition = get_global_mouse_position().x

func _on_button_button_up() -> void:
	pickedUp = false
	yeeting = true
	sprite.play(previousAnimation)
	applyInitialVelocity()

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
			if not petting:
				randomizePitch()
				petting = true
				pet_event()

func _on_button_mouse_entered() -> void:
	nametag.visible = true


func _on_button_mouse_exited() -> void:
	nametag.visible = false
