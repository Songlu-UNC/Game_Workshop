class_name Battle
extends Node2D

enum BattleState {
	PLAYER_TURN,
	ENEMY_TURN,
	WON,
	LOST,
}

const WORLD_SCENE := "res://scenes/world.tscn"

const PLAYER_MAX_HP := 12
const PLAYER_ATTACK := 6
const PLAYER_DEFENSE := 2
const ENEMY_MAX_HP := 16
const ENEMY_ATTACK := 5
const ENEMY_DEFENSE := 2

const MESSAGE_DELAY := 0.45
const HIT_FLASH_TIME := 0.12

var state := BattleState.PLAYER_TURN
var player_hp := PLAYER_MAX_HP
var enemy_hp := ENEMY_MAX_HP
var defending := false
var player_is_flashing := false
var enemy_is_flashing := false

@onready var player_health_bar: ProgressBar = $HUD/PlayerHealthBar
@onready var player_health_text: Label = $HUD/PlayerHealthText
@onready var enemy_health_bar: ProgressBar = $HUD/EnemyHealthBar
@onready var enemy_health_text: Label = $HUD/EnemyHealthText
@onready var message_label: Label = $HUD/MessagePanel/Margin/Message
@onready var action_panel: PanelContainer = $HUD/ActionPanel
@onready var attack_button: Button = $HUD/ActionPanel/Margin/Actions/AttackButton
@onready var defend_button: Button = $HUD/ActionPanel/Margin/Actions/DefendButton
@onready var result_panel: PanelContainer = $HUD/ResultPanel
@onready var result_title: Label = $HUD/ResultPanel/Margin/Content/Title
@onready var result_description: Label = $HUD/ResultPanel/Margin/Content/Description
@onready var result_button: Button = $HUD/ResultPanel/Margin/Content/ResultButton


func _ready() -> void:
	player_health_bar.max_value = PLAYER_MAX_HP
	enemy_health_bar.max_value = ENEMY_MAX_HP
	result_panel.hide()
	action_panel.show()
	_update_health_display()
	_start_player_turn()
	queue_redraw()


func _on_attack_pressed() -> void:
	if state != BattleState.PLAYER_TURN:
		return

	state = BattleState.ENEMY_TURN
	_set_actions_enabled(false)

	var damage := _calculate_damage(PLAYER_ATTACK, ENEMY_DEFENSE)
	enemy_hp = maxi(0, enemy_hp - damage)
	message_label.text = "You attack for %d damage!" % damage
	_update_health_display()
	await _flash_target(false)

	if enemy_hp == 0:
		await get_tree().create_timer(MESSAGE_DELAY).timeout
		_finish_battle(true)
		return

	await get_tree().create_timer(MESSAGE_DELAY).timeout
	await _take_enemy_turn()


func _on_defend_pressed() -> void:
	if state != BattleState.PLAYER_TURN:
		return

	state = BattleState.ENEMY_TURN
	defending = true
	_set_actions_enabled(false)
	message_label.text = "You raise your guard."
	queue_redraw()

	await get_tree().create_timer(MESSAGE_DELAY).timeout
	await _take_enemy_turn()


func _take_enemy_turn() -> void:
	message_label.text = "The Forest Slime lunges..."
	await get_tree().create_timer(MESSAGE_DELAY).timeout

	var damage := _calculate_damage(ENEMY_ATTACK, PLAYER_DEFENSE)
	var guarded_hit := defending

	if defending:
		damage = maxi(1, int(ceil(float(damage) / 2.0)))
		defending = false

	player_hp = maxi(0, player_hp - damage)
	_update_health_display()
	await _flash_target(true)

	if guarded_hit:
		message_label.text = "Your guard softens the hit to %d damage." % damage
	else:
		message_label.text = "The Forest Slime hits for %d damage!" % damage

	if player_hp == 0:
		await get_tree().create_timer(MESSAGE_DELAY).timeout
		_finish_battle(false)
		return

	await get_tree().create_timer(MESSAGE_DELAY).timeout
	_start_player_turn()


func _start_player_turn() -> void:
	state = BattleState.PLAYER_TURN
	message_label.text = "Your turn. Choose an action."
	_set_actions_enabled(true)
	attack_button.grab_focus()
	queue_redraw()


func _finish_battle(player_won: bool) -> void:
	_set_actions_enabled(false)
	action_panel.hide()
	result_panel.show()

	if player_won:
		state = BattleState.WON
		message_label.text = "The Forest Slime dissolves into dew."
		result_title.text = "VICTORY"
		result_description.text = "The eastern road is safe again."
		result_button.text = "RETURN TO WORLD"
	else:
		state = BattleState.LOST
		message_label.text = "Your strength gives out."
		result_title.text = "DEFEAT"
		result_description.text = "Rest, then try the encounter again."
		result_button.text = "RETRY BATTLE"

	result_button.grab_focus()
	queue_redraw()


func _on_result_pressed() -> void:
	if state == BattleState.WON:
		get_tree().change_scene_to_file(WORLD_SCENE)
	elif state == BattleState.LOST:
		get_tree().reload_current_scene()


func _calculate_damage(attack: int, defense: int) -> int:
	return maxi(1, attack - defense)


func _set_actions_enabled(enabled: bool) -> void:
	attack_button.disabled = not enabled
	defend_button.disabled = not enabled


func _update_health_display() -> void:
	player_health_bar.value = player_hp
	enemy_health_bar.value = enemy_hp
	player_health_text.text = "HP %d / %d" % [player_hp, PLAYER_MAX_HP]
	enemy_health_text.text = "HP %d / %d" % [enemy_hp, ENEMY_MAX_HP]
	queue_redraw()


func _flash_target(target_is_player: bool) -> void:
	if target_is_player:
		player_is_flashing = true
	else:
		enemy_is_flashing = true
	queue_redraw()

	await get_tree().create_timer(HIT_FLASH_TIME).timeout

	if target_is_player:
		player_is_flashing = false
	else:
		enemy_is_flashing = false
	queue_redraw()


func _draw() -> void:
	_draw_battlefield()

	if player_hp > 0:
		_draw_hero(Vector2(70, 76))
	if enemy_hp > 0:
		_draw_slime(Vector2(246, 76))
	if defending:
		_draw_guard(Vector2(91, 74))


func _draw_battlefield() -> void:
	draw_rect(Rect2(0, 0, 320, 100), Color("#6f9f9c"))
	draw_rect(Rect2(0, 64, 320, 36), Color("#527a5b"))
	draw_circle(Vector2(154, 40), 14, Color("#e9d487"))

	for x in range(0, 320, 32):
		draw_rect(Rect2(x, 52, 22, 14), Color("#2f6350"))
		draw_rect(Rect2(x + 5, 45, 12, 12), Color("#3d7559"))

	draw_rect(Rect2(0, 91, 320, 9), Color("#a9855a"))


func _draw_hero(hero_position: Vector2) -> void:
	var body_color := Color("#ffffff") if player_is_flashing else Color("#3f6f72")
	var skin_color := Color("#ffffff") if player_is_flashing else Color("#f2c38b")

	draw_rect(Rect2(hero_position + Vector2(-12, 17), Vector2(24, 5)), Color("#263238"))
	draw_rect(Rect2(hero_position + Vector2(-10, 0), Vector2(20, 17)), body_color)
	draw_rect(Rect2(hero_position + Vector2(-8, -15), Vector2(16, 16)), skin_color)
	draw_rect(Rect2(hero_position + Vector2(-8, -15), Vector2(16, 6)), Color("#573f2f"))
	draw_rect(Rect2(hero_position + Vector2(-9, 16), Vector2(7, 7)), Color("#2d3748"))
	draw_rect(Rect2(hero_position + Vector2(2, 16), Vector2(7, 7)), Color("#2d3748"))
	draw_rect(Rect2(hero_position + Vector2(9, 3), Vector2(15, 4)), Color("#d7dde0"))


func _draw_slime(slime_position: Vector2) -> void:
	var slime_color := Color("#ffffff") if enemy_is_flashing else Color("#76b852")
	var shadow_color := Color("#263238")

	draw_rect(Rect2(slime_position + Vector2(-18, 16), Vector2(36, 5)), shadow_color)
	draw_rect(Rect2(slime_position + Vector2(-17, 1), Vector2(34, 17)), slime_color)
	draw_rect(Rect2(slime_position + Vector2(-12, -6), Vector2(24, 10)), slime_color)
	draw_rect(Rect2(slime_position + Vector2(-7, 2), Vector2(4, 5)), Color("#24352c"))
	draw_rect(Rect2(slime_position + Vector2(4, 2), Vector2(4, 5)), Color("#24352c"))
	draw_rect(Rect2(slime_position + Vector2(-3, 11), Vector2(7, 2)), Color("#36553c"))


func _draw_guard(guard_position: Vector2) -> void:
	draw_rect(Rect2(guard_position + Vector2(-3, -14), Vector2(6, 28)), Color("#d7dde0"))
	draw_rect(Rect2(guard_position + Vector2(-9, -10), Vector2(18, 20)), Color("#8fb3bd"))
	draw_rect(Rect2(guard_position + Vector2(-5, -6), Vector2(10, 12)), Color("#456b78"))
