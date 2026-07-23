extends Node2D


func _ready() -> void:
	queue_redraw()


func _draw() -> void:
	# Placeholder NPC and quest marker.
	draw_rect(Rect2(-6, 7, 12, 3), Color("#263238"))
	draw_rect(Rect2(-5, 0, 10, 8), Color("#7a4f78"))
	draw_rect(Rect2(-4, -7, 8, 8), Color("#d89a72"))
	draw_rect(Rect2(-4, -8, 8, 3), Color("#d6c15d"))
	draw_rect(Rect2(-4, 8, 3, 3), Color("#44314c"))
	draw_rect(Rect2(1, 8, 3, 3), Color("#44314c"))
	draw_rect(Rect2(-1, -24, 2, 8), Color("#ffe169"))
	draw_rect(Rect2(-1, -13, 2, 2), Color("#ffe169"))
