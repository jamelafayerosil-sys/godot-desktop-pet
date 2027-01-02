extends Node2D

@export var desktopPet: CharacterBody2D
@export var sprite: AnimatedSprite2D
@export var spritePolygon: Polygon2D

var previousPosition: Vector2

func _ready() -> void:
	# WINDOWS SCREEN HARD CODE
	DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_BORDERLESS, true)
	DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_ALWAYS_ON_TOP, true)
	DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_TRANSPARENT, true)
	
	var screen_size: Vector2i = DisplayServer.screen_get_size()
	DisplayServer.window_set_size(screen_size)
	get_window().content_scale_size = screen_size
	get_viewport().transparent_bg = true
	
	previousPosition = desktopPet.global_position
	

func update_polygon_position():
	var updatedArray: PackedVector2Array = []
	for point in spritePolygon.polygon:
		var global_point = spritePolygon.to_global(point)
		var window_point = get_viewport().get_canvas_transform() * global_point
		updatedArray.append(window_point)
	get_window().mouse_passthrough_polygon = updatedArray


func _process(_delta: float) -> void:
	if desktopPet.global_position != previousPosition:
		update_polygon_position()
		previousPosition = desktopPet.global_position


	
