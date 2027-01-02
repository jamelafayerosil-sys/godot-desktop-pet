extends StaticBody2D

@onready var top: CollisionShape2D = $top
@onready var bottom: CollisionShape2D = $bottom
@onready var left: CollisionShape2D = $left
@onready var right: CollisionShape2D = $right

var thickness = 20

func _ready() -> void:
	updateBoundaries()

func updateBoundaries():
	var screen_size = get_viewport_rect().size
	var topShape = RectangleShape2D.new()
	var bottomShape = RectangleShape2D.new()
	var leftShape = RectangleShape2D.new()
	var rightShape = RectangleShape2D.new()
	
	#creates shapes
	topShape.size = Vector2(screen_size.x, thickness)
	bottomShape.size = Vector2(screen_size.x, thickness)
	leftShape.size = Vector2(thickness, screen_size.y)
	rightShape.size = Vector2(thickness, screen_size.y)
	
	#assigning shapes
	top.shape = topShape
	bottom.shape = bottomShape
	left.shape = leftShape
	right.shape = rightShape
	
	#positioning shapes
	top.position = Vector2(screen_size.x / 2.0, -thickness / 2.0)
	bottom.position = Vector2(screen_size.x / 2.0, screen_size.y - 40.0 + thickness / 2.0)
	left.position = Vector2(-thickness / 2.0, screen_size.y / 2.0)
	right.position = Vector2(screen_size.x + thickness / 2.0, screen_size.y / 2.0)
	
