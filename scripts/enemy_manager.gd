extends Node

const ENEMY_SCENE = preload("res://scenes/enemy.tscn")

func _ready() -> void:
	enemy_spawn(100, 100)
	enemy_spawn(200, 200)

func _process(delta: float) -> void:
	pass

func enemy_spawn(x, y) -> void:
	var enemy = ENEMY_SCENE.instantiate()
	enemy.position = Vector2(x, y)
	add_child(enemy)
