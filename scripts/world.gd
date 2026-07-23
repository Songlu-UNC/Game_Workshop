extends Node2D

const TILE_SIZE := 16
const MAP_WIDTH := 40
const MAP_HEIGHT := 22
const INTERACTION_DISTANCE := 30.0
const BATTLE_SCENE := "res://scenes/battle.tscn"

@onready var player: Player = $Player
@onready var guide: Node2D = $Guide
@onready var encounter: Node2D = $Encounter
@onready var interaction_prompt: Label = $HUD/InteractionPrompt
@onready var dialogue_panel: PanelContainer = $HUD/DialoguePanel


func _ready() -> void:
	dialogue_panel.hide()
	interaction_prompt.hide()
	queue_redraw()


func _process(_delta: float) -> void:
	player.can_move = not dialogue_panel.visible

	if dialogue_panel.visible:
		interaction_prompt.hide()
	elif _player_is_near_guide():
		interaction_prompt.text = "[SPACE] TALK"
		interaction_prompt.show()
	elif _player_is_near_encounter():
		interaction_prompt.text = "[SPACE] BATTLE"
		interaction_prompt.show()
	else:
		interaction_prompt.hide()


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("ui_accept"):
		return

	var input_was_handled := false

	if dialogue_panel.visible:
		dialogue_panel.hide()
		input_was_handled = true
	elif _player_is_near_guide():
		dialogue_panel.show()
		input_was_handled = true
	elif _player_is_near_encounter():
		player.can_move = false
		get_tree().change_scene_to_file(BATTLE_SCENE)
		input_was_handled = true

	if input_was_handled:
		get_viewport().set_input_as_handled()


func _player_is_near_guide() -> bool:
	return player.global_position.distance_to(guide.global_position) <= INTERACTION_DISTANCE


func _player_is_near_encounter() -> bool:
	return player.global_position.distance_to(encounter.global_position) <= INTERACTION_DISTANCE


func _draw() -> void:
	_draw_ground()
	_draw_path()
	_draw_boundaries()
	_draw_scenery()


func _draw_ground() -> void:
	for y in range(MAP_HEIGHT):
		for x in range(MAP_WIDTH):
			var color := Color("#527a5b") if (x + y) % 2 == 0 else Color("#4d7456")
			draw_rect(
				Rect2(x * TILE_SIZE, y * TILE_SIZE, TILE_SIZE, TILE_SIZE),
				color
			)


func _draw_path() -> void:
	for x in range(1, MAP_WIDTH - 1):
		var color := Color("#a9855a") if x % 2 == 0 else Color("#a17d54")
		draw_rect(Rect2(x * TILE_SIZE, 160, TILE_SIZE, 32), color)


func _draw_boundaries() -> void:
	var map_size := Vector2(MAP_WIDTH * TILE_SIZE, MAP_HEIGHT * TILE_SIZE)
	var edge_color := Color("#294c46")

	draw_rect(Rect2(0, 0, map_size.x, TILE_SIZE), edge_color)
	draw_rect(Rect2(0, map_size.y - TILE_SIZE, map_size.x, TILE_SIZE), edge_color)
	draw_rect(Rect2(0, 0, TILE_SIZE, map_size.y), edge_color)
	draw_rect(Rect2(map_size.x - TILE_SIZE, 0, TILE_SIZE, map_size.y), edge_color)


func _draw_scenery() -> void:
	var tree_positions := [
		Vector2(64, 64),
		Vector2(128, 96),
		Vector2(224, 64),
		Vector2(304, 96),
		Vector2(448, 64),
		Vector2(544, 96),
		Vector2(80, 272),
		Vector2(192, 304),
		Vector2(416, 288),
		Vector2(560, 272),
	]

	for tree_position in tree_positions:
		_draw_tree(tree_position)


func _draw_tree(tree_position: Vector2) -> void:
	draw_rect(Rect2(tree_position + Vector2(-3, 7), Vector2(6, 10)), Color("#5e4634"))
	draw_rect(Rect2(tree_position + Vector2(-10, -6), Vector2(20, 16)), Color("#245144"))
	draw_rect(Rect2(tree_position + Vector2(-7, -11), Vector2(14, 8)), Color("#2f6350"))
	draw_rect(Rect2(tree_position + Vector2(-3, -14), Vector2(7, 5)), Color("#3d7559"))
