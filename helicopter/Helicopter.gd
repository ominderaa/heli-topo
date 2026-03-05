extends CharacterBody2D

signal isArrived
signal isStarted
signal isLanded

const MINSPEED = 100

enum Mode { FLYING = 0, LANDING, LANDED, STARTING}
var FlyMode = Mode.LANDED

var targetCityPosition

# var velocity = Vector2()
var world_topleft = Vector2()
var world_bottomright = Vector2()
var rotorspeed = 0
var audio_volume = 0

func _ready():
	$Rotors.play("default")
	$Rotors.set_speed_scale(rotorspeed)
	$Audio.volume_db = -80
	#$Audio.play()
	FlyMode = Mode.LANDED
	
func set_mapextent(tl, br):
	world_topleft = tl
	world_bottomright = br

func get_flymode():
	return FlyMode

func _physics_process(delta):
	if FlyMode == Mode.FLYING:
		var vel = get_global_mouse_position() - global_position
		var mousepos = get_viewport().get_mouse_position()
		look_at(mousepos)
		
		if vel.length() > 50:
			vel = vel.normalized() * MINSPEED
		velocity = vel
		move_and_slide()
		
		var collision = move_and_collide(velocity * delta)
		if collision:
			land(collision.position, delta)
			
		position.x = clamp(position.x , world_topleft.x, world_bottomright.x)
		position.y = clamp(position.y , world_topleft.y, world_bottomright.y)

	elif FlyMode == Mode.LANDING:
		position = position.move_toward(targetCityPosition, MINSPEED)

		if audio_volume > -80:
			audio_volume -= 1
			$Audio.volume_db = audio_volume
		
		rotorspeed -= 0.01
		if rotorspeed > 0:
			$Rotors.set_speed_scale(rotorspeed)
		else:
			landed()

	elif FlyMode == Mode.STARTING:
		if audio_volume < 0:
			audio_volume += 1
			$Audio.volume_db = audio_volume

		rotorspeed += 0.01
		if rotorspeed < 1:
			$Rotors.set_speed_scale(rotorspeed)
		else:
			FlyMode = Mode.FLYING
			emit_signal("isStarted")


func start():
	rotorspeed = 0
	audio_volume = -60
	$Audio.volume_db = audio_volume
	FlyMode = Mode.STARTING

func land(cityposition, _delta):
	FlyMode = Mode.LANDING
	emit_signal("isArrived")
	targetCityPosition = cityposition
	#var landingmove = position - targetCityPosition
	velocity  = position - targetCityPosition
	move_and_slide() # landingmove * delta)
	
func landed():
	position = targetCityPosition
	rotorspeed = 0
	audio_volume = -60
	$Audio.volume_db = audio_volume
	FlyMode = Mode.LANDED
	emit_signal("isLanded")

func enableCollisions(enabled):
	$CollisionShape2D.disabled = !enabled
