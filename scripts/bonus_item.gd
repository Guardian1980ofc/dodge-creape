class_name BonusItem extends Area2D

@export var score_multiplier: int = 2
@export var boost_duration: float = 10.0

func _ready() -> void:
	add_to_group("item")
	
	# Posição aleatória na tela
	var screen_size = get_viewport_rect().size
	position = Vector2(
		randf_range(60, screen_size.x - 60),
		randf_range(60, screen_size.y - 60)
	)
	
	# Conecta o sinal de detecção
	area_entered.connect(_on_area_entered)

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("player"):
		if area.has_method("apply_score_multiplier"):
			area.apply_score_multiplier(score_multiplier, boost_duration)
		queue_free()
