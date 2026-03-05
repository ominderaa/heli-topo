extends CharacterBody2D

@export var speed = 600
var click_position = Vector2()
var target_position = Vector2()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	click_position = position
	pass # Replace with function body.

func _physics_process(_delta):
	if position.distance_to(click_position) > 5:
		target_position = (click_position - position).normalized()
		velocity = target_position * speed
		#position = click_position
		move_and_slide()

func set_target(newtarget: Vector2):
	click_position = newtarget
