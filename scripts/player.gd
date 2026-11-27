class_name Player extends Area2D

signal hit

var screen_size: Vector2
@export var speed: int = 400
@onready var animated: AnimatedSprite2D = %AnimatedSprite2D
@onready var collision: CollisionShape2D = $CollisionShape2D

# Sistema de multiplicador de pontos
var _score_multiplier: int = 1
var _multiplier_timer: float = 0.0
var _original_modulate: Color = Color(1, 1, 1)

func _ready() -> void:
	add_to_group("player")
	hide()
	screen_size = get_viewport_rect().size
	_original_modulate = animated.modulate

func start(pos: Vector2) -> void:
	position = pos
	show()
	collision.disabled = false

func _process(delta) -> void:
	# input
	# Vector2 = [x=0, y=0]
	# Vector2.UP = [0,-1]
	# Vector2.RIGHT = [1,0]
	# Vector2.DOWN = [0,1]
	# Vector2.LEFT = [-1,0]
	var direction = Vector2.ZERO
	
	if Input.is_action_pressed("ui_right"):
		direction = Vector2.RIGHT	
	if Input.is_action_pressed("ui_left"):
		direction = Vector2.LEFT
	if Input.is_action_pressed("ui_up"):
		direction = Vector2.UP
	if Input.is_action_pressed("ui_down"):
		direction = Vector2.DOWN
		
	# logic
	if direction != Vector2.ZERO:
		position += direction * speed * delta
		position = position.clamp(Vector2.ZERO, screen_size)
		
	# resultado
	update_animations(direction)
	
	# Gerenciar timer do multiplicador
	if _multiplier_timer > 0.0:
		_multiplier_timer -= delta
		if _multiplier_timer <= 0.0:
			_score_multiplier = 1
			animated.modulate = _original_modulate

func update_animations(direction: Vector2) -> void:
	if direction.x != 0:
		animated.play("walk")
		animated.flip_h = direction.x < 0
		animated.flip_v = false
	elif direction.y != 0:
		animated.play("up")
		animated.flip_v = direction.y > 0
	else:
		animated.stop()

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		hide()
		collision.set_deferred("disabled", true)
		hit.emit()

# ===== SISTEMA DE MULTIPLICADOR =====
func apply_score_multiplier(multiplier: int, duration: float) -> void:
	_score_multiplier = multiplier
	_multiplier_timer = duration
	# Feedback visual: player fica dourado
	animated.modulate = Color(1.5, 1.5, 0.5)

func get_score_multiplier() -> int:
	return _score_multiplier
