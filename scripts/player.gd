extends CharacterBody2D

var speed = 1.4
var vdir
var hdir
var health = 100

func _process(delta: float) -> void:
	hdir = Input.get_axis("up", "down")
	vdir = Input.get_axis("left", "right")

	position.x += vdir * speed
	position.y += hdir * speed



	if health <= 0:
		die()

func take_damage(damage):
	health -= damage
	print(health)

func die():
	get_tree().reload_current_scene()
	
