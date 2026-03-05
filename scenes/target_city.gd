extends Node2D

@export var is_helinear = false
var mod_value = 1
var mod_dist = -0.02

func set_helinear(near):
	is_helinear = near

func _process(_delta):
	if is_helinear:
		# Halve opacity every uneven frame counts
		$City.modulate.a = mod_value
		mod_value += mod_dist
		if(mod_value <= 0 or mod_value >= 1):
			mod_dist = -1 * mod_dist
	else:
		$City.modulate.a = 1.0
