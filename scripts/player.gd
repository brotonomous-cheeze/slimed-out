extends CharacterBody2D

var speed = 100
var vdir
var hdir
var health = 100
var last_dir

func _process(delta: float) -> void:
	vdir = Input.get_axis("up", "down")
	hdir = Input.get_axis("left", "right")

	print(hdir, vdir)

	if hdir != 0:
		last_dir = hdir
		#playersprite.flip_h = hdir < 0
		velocity.x = hdir * speed

	else:
		velocity.x = move_toward(velocity.x, 0, 10)
		#playersprite.flip_h = last_dir < 0

	if vdir != 0:
		last_dir = vdir
		velocity.y = vdir * speed
	else:
		velocity.y = move_toward(velocity.y, 0, 10)

	if health <= 0:
		die()

	move_and_slide()

func take_damage(damage):
	health -= damage
	print(health)

func die():
	get_tree().reload_current_scene()
	
