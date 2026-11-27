class_name Bomb extends Area2D

func _ready() -> void:
	add_to_group("bomb")
	
	var screen_size = get_viewport_rect().size
	position = Vector2(
		randf_range(60, screen_size.x - 60),
		randf_range(60, screen_size.y - 60)
	)
	
	area_entered.connect(_on_area_entered)

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("player"):
		explode()
		queue_free()

func explode() -> void:
	print("[Bomb] EXPLODINDO! Matando todos os inimigos...")
	var enemies = get_tree().get_nodes_in_group("enemy")
	for enemy in enemies:
		enemy.queue_free()
	print("[Bomb] ", enemies.size(), " inimigos eliminados")
