extends CharacterBody2D

@onready var playersprite = $PlayerSprite
@onready var attackbox = $AttackArea/AttackBox
@onready var attackarea = $AttackArea

var speed = 100
var vdir
var hdir
var health = 100
var last_dir = 1
var right_x_pos = 42
var left_x_pos = -9


func _process(delta: float) -> void:
	vdir = Input.get_axis("up", "down")
	hdir = Input.get_axis("left", "right")

	if hdir != 0:
		last_dir = hdir
		playersprite.flip_h = hdir < 0
		velocity.x = hdir * speed

	else:
		velocity.x = move_toward(velocity.x, 0, 10)
		playersprite.flip_h = last_dir < 0

	if vdir != 0:
		last_dir = vdir
		velocity.y = vdir * speed
	else:
		velocity.y = move_toward(velocity.y, 0, 10)

	if last_dir > 0:
		attackbox.position.x = right_x_pos
	else:
		attackbox.position.x = left_x_pos

	if health <= 0:
		die()
	
	for body in attackarea.get_overlapping_bodies():
		if body.is_in_group("Enemy"):
			if Input.is_action_just_pressed("attack"):
				body.take_damage(10)
			print("test")

	move_and_slide()


func take_damage(damage):
	health -= damage
	print(health)


func die():
	get_tree().reload_current_scene()
	
