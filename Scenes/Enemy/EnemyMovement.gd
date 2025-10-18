extends State
class_name EnemyMovement

var direction : Vector2
var distance
var attack_range
var speed = GlobalEnemyStats.move_speed
@onready var wall_detect: RayCast2D = $WallDetect

func Enter():
	attack_range = enemy.stats.attack_range
	direction = enemy.global_position.direction_to(player.global_position)
	distance = enemy.global_position.distance_to(player.global_position)
	animator.play("walk")
	print(distance)
	if distance > attack_range or wall_detect.is_colliding():
		approach_player()
	else:
		disengage()

func Update(delta):
	wall_detect.target_position = player.global_position.direction_to(enemy.global_position) * 50
	#speed = enemy.stats.move_speed
	#direction = enemy.global_position.direction_to(player.global_position)
	#distance = enemy.global_position.distance_to(player.global_position)
	#direction += Vector2(randf_attack_range(-1, 1), randf_attack_range(-1, 1))
	
	#if distance > attack_range or GlobalEnemyStats.melee_damage > GlobalEnemyStats.ranged_damage:
		#approach_player()
		#await get_tree().create_timer(1).timeout
	
	enemy.velocity = direction * speed
	enemy.move_and_slide()

func approach_player():
	animator.play("walk")
	#direction = player.position - enemy.position
	direction = enemy.global_position.direction_to(player.global_position)
	distance = enemy.global_position.distance_to(player.global_position)
	await get_tree().create_timer(1).timeout
	if distance > attack_range: approach_player()
	else: state_transition.emit(self, %Attack)

func disengage():
	animator.play("walk")
	#direction = enemy.position - player.position
	direction = player.global_position.direction_to(enemy.global_position)
	await get_tree().create_timer(1).timeout
	state_transition.emit(self, %Idle)

func check_distance_to_player():
	if distance <= attack_range:
		state_transition.emit(self, %Attack)
		#disengage()
		#await get_tree().create_timer(1).timeout

func Exit():
	enemy.velocity.lerp(Vector2.ZERO, 1)
	#animator.play("idle")
