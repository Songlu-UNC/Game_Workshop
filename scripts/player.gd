class_name Player
extends CharacterBody2D

@export var speed: float = 72.0

var can_move: bool = true

const MIN_POSITION := Vector2(12.0, 24.0)
const MAX_POSITION := Vector2(628.0, 340.0)


func _ready() -> void:
	queue_redraw()


func _physics_process(_delta: float) -> void:
	if not can_move:
		velocity = Vector2.ZERO
		return

	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var wasd_direction := Vector2(
		float(Input.is_key_pressed(KEY_D)) - float(Input.is_key_pressed(KEY_A)),
		float(Input.is_key_pressed(KEY_S)) - float(Input.is_key_pressed(KEY_W))
	)

	if wasd_direction != Vector2.ZERO:
		direction = wasd_direction.normalized()

	velocity = direction * speed
	move_and_slide()
	position = position.clamp(MIN_POSITION, MAX_POSITION)


func _draw() -> void:
	# A tiny placeholder hero drawn on the pixel grid.
	draw_rect(Rect2(-6, 7, 12, 3), Color("#263238"))
	draw_rect(Rect2(-5, 0, 10, 8), Color("#3f6f72"))
	draw_rect(Rect2(-4, -7, 8, 8), Color("#f2c38b"))
	draw_rect(Rect2(-4, -7, 8, 3), Color("#573f2f"))
	draw_rect(Rect2(-4, 8, 3, 3), Color("#2d3748"))
	draw_rect(Rect2(1, 8, 3, 3), Color("#2d3748"))
	draw_rect(Rect2(-2, -2, 1, 1), Color("#263238"))
	draw_rect(Rect2(2, -2, 1, 1), Color("#263238"))
