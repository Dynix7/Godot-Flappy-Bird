extends CharacterBody2D

signal died

const START_SPEED = 250.0
const MAX_SPEED = 550.0
const SPEED_INCREASE_PER_SEC = 10.0 # how fast it ramps up

const GRAVITY = 1500.0
const FLAP_STRENGTH = -500.0

var speed = START_SPEED
var started = false
var alive = true

func _physics_process(delta: float) -> void:
	if not alive:
		return
	
	if Input.is_action_just_pressed("Jump"):
		velocity.y = FLAP_STRENGTH
		started = true
		
	if not started:
		return

	speed = minf(speed + SPEED_INCREASE_PER_SEC * delta, MAX_SPEED)

	velocity.x = speed
	velocity.y += GRAVITY * delta
	move_and_slide()
	
	$Sprite2D.rotation = clampf(velocity.y / 1000.0, -0.5, 0.8)
	
	if get_slide_collision_count() > 0:
		die()
	
func die() -> void:
	alive = false
	died.emit()
