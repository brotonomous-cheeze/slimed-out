extends CharacterBody2D

var speed = 10
var playerDir = Vector2.ZERO
var player
var health = 1
var defense

@onready var attacktimer = $attacktimer


func _ready() -> void:
	print("enemy spawned" + str(position))
	player = get_tree().get_first_node_in_group("player")
	

func _physics_process(delta: float) -> void:

	
	velocity = getPlayerDir() * speed
	move_and_slide()

	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var collider = collision.get_collider()

		if collider.is_in_group("player") and attacktimer.is_stopped():
			attacktimer.start()

		if health <= 0:
			die()
			

func getPlayerDir() -> Vector2:

	if player.position.x > position.x:
		playerDir.x = 1
	elif player.position.x < position.x:
		playerDir.x = -1
	
	if player.position.y > position.y:
		playerDir.y = 1
	elif player.position.y < position.y:
		playerDir.y = -1

	if player.position.x == position.x:
		playerDir.x = 0
		
	if player.position.y == position.y:
		playerDir.y = 0

	return playerDir


func _on_attacktimer_timeout() -> void:
	attack()


func attack():
	player.take_damage(10)


func take_damage(damage):
	health -= damage
	print(health)

func die():
	queue_free()





# trying to fix ts will genuinely make me want to commit war crimes in the people's republic of china
