extends Node2D

var starting_y := 0.0
var animation_time := 0.0


func _ready() -> void:
	starting_y = position.y
	queue_redraw()


func _process(delta: float) -> void:
	animation_time += delta
	position.y = starting_y + round(sin(animation_time * 4.0))


func _draw() -> void:
	draw_rect(Rect2(-9, 6, 18, 3), Color("#263238"))
	draw_rect(Rect2(-8, -1, 16, 8), Color("#76b852"))
	draw_rect(Rect2(-5, -5, 10, 5), Color("#76b852"))
	draw_rect(Rect2(-4, 0, 2, 2), Color("#24352c"))
	draw_rect(Rect2(2, 0, 2, 2), Color("#24352c"))
	draw_rect(Rect2(-1, -18, 2, 7), Color("#d96b5f"))
	draw_rect(Rect2(-1, -8, 2, 2), Color("#d96b5f"))
