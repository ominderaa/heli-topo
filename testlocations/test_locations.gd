extends Node2D

const NEAR_DISTANCE = 250
var waitForMouse = false
var cityIndex = 0;
var last_mouse_pos:Vector2

func _ready():
	setTarget(cityIndex)

func _unhandled_input(event):
	if event is InputEventMouseButton:
		if event.button_index == MouseButton.MOUSE_BUTTON_LEFT:
			if event.pressed:
				last_mouse_pos = get_global_mouse_position()
				print_debug("Moving target to %d, %d" % [last_mouse_pos.x, last_mouse_pos.y])
				$Target.set_target(last_mouse_pos)

func _physics_process(_delta: float) -> void:
	$CanvasLayer/Hud.updatePositionHeli($Target.position)
	
func setTarget(index):
	var target = Capitals.getItem(index)
	$CanvasLayer/Hud.showTarget(target.name, target.country)

func _on_hud_go_next() -> void:
	cityIndex = cityIndex + 1
	if cityIndex == Capitals.size():
		cityIndex = 0
	setTarget(cityIndex)

func _on_hud_go_prev() -> void:
	cityIndex = cityIndex - 1
	if cityIndex < 0:
		cityIndex = Capitals.size() - 1
	setTarget(cityIndex)


func _on_hud_do_save() -> void:
	Capitals.getItem(cityIndex).x = last_mouse_pos.x
	Capitals.getItem(cityIndex).y = last_mouse_pos.y
	Capitals.save()
