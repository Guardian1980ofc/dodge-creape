class_name EnemySpecial extends RigidBody2D

@onready var animated: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	animated.modulate = Color(1.0, 0.4, 0.4)
	animated.scale = Vector2(1.5, 1.5)

	var animation_names = animated.sprite_frames.get_animation_names()
	animated.play(animation_names[randi() % animation_names.size()])

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	print("Inimigo ESPECIAL destruído...")
	queue_free()
	
	
