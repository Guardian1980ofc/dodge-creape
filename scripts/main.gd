class_name Main extends Node2D

@export var enemy_scene: PackedScene
@export var enemy_special_scene: PackedScene
@export var bonus_item_scene: PackedScene
@export var bomb_scene: PackedScene

@onready var path_follow: PathFollow2D = $Path2D/PathFollow2D
@onready var enemy_timer: Timer = $EnemyTimer
@onready var enemy_special_timer: Timer = $EnemySpecialTimer
@onready var bonus_timer: Timer = $BonusTimer
@onready var bomb_timer: Timer = $BombTimer
@onready var player: Player = $Player
@onready var score_timer: Timer = $ScoreTimer

var score: int = 0

func _ready() -> void:
	if enemy_scene == null:
		enemy_scene = load("res://scenes/enemy.tscn")
	if enemy_special_scene == null:
		enemy_special_scene = load("res://scenes/enemy_special.tscn")
	if bonus_item_scene == null:
		bonus_item_scene = load("res://scenes/bonus_item.tscn")
	if bomb_scene == null:
		bomb_scene = load("res://scenes/bomb.tscn")
	start_game()

func start_game() -> void:
	score = 0
	enemy_timer.start()
	enemy_special_timer.start()
	bonus_timer.start()
	bomb_timer.start()
	score_timer.start()
	player.start(Vector2(240, 450))

func game_over() -> void:
	print("Game Over - Score: ", score)
	enemy_timer.stop()
	enemy_special_timer.stop()
	bonus_timer.stop()
	bomb_timer.stop()
	score_timer.stop()

func _on_timer_timeout() -> void:
	print("[Main] Spawning inimigo normal")
	var enemy = enemy_scene.instantiate()
	path_follow.progress_ratio = randf()
	enemy.position = path_follow.position
	enemy.rotation = path_follow.rotation + PI / 2
	var velocity = Vector2(100, 0)
	enemy.linear_velocity = velocity.rotated(enemy.rotation)
	add_child(enemy)

func _on_enemy_special_timer_timeout() -> void:
	print("[Main] Spawning inimigo ESPECIAL")
	var enemy = enemy_special_scene.instantiate()
	path_follow.progress_ratio = randf()
	enemy.position = path_follow.position
	enemy.rotation = path_follow.rotation + PI / 2
	var velocity = Vector2(220, 0)
	enemy.linear_velocity = velocity.rotated(enemy.rotation)
	add_child(enemy)

func _on_bonus_timer_timeout() -> void:
	print("[Main] Spawning bônus")
	var item = bonus_item_scene.instantiate()
	add_child(item)

func _on_bomb_timer_timeout() -> void:
	print("[Main] Spawning bomba")               # ← NOVO
	var bomb = bomb_scene.instantiate()          # ← NOVO
	add_child(bomb)                              # ← NOVO

func _on_player_hit() -> void:
	game_over()

func _on_score_timer_timeout() -> void:
	score += 1 * player.get_score_multiplier()
	print("Score: ", score)
