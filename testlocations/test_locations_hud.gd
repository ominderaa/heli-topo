extends MarginContainer

signal goNext
signal goPrev
signal doSave()

const NEAR_DISTANCE = 250
var lastPosition

func _read():
	$HBoxContainer/TargetContainer/TargetCity.text = ""
	$HBoxContainer/TargetContainer/TargetCountry.text = ""
	$HBoxContainer/TimerContainer/TimePassed.text = ""
	
func showTarget(cityname, country):
	$HBoxContainer/TargetContainer/TargetCity.text = cityname
	$HBoxContainer/TargetContainer/TargetCountry.text = country

func updatePositionHeli(pos):
	lastPosition = pos
	var PosX = "X: %5.1f" % [pos.x]
	var PosY = "Y: %5.1f" % [pos.y]
	$HBoxContainer/PositionContainer/HeliX.text = PosX
	$HBoxContainer/PositionContainer/HeliY.text = PosY


func _on_btn_next_pressed() -> void:
	emit_signal("goNext")

func _on_btn_copy_pressed() -> void:
	var args = [$HBoxContainer/TargetContainer/TargetCity.text, $HBoxContainer/TargetContainer/TargetCountry.text, lastPosition.x, lastPosition.y]
	var cptext = "{ \"name\": \"%s\", \"country\": \"%s\", \"x\": %0.1f, \"y\": %0.1f }," % args
	DisplayServer.clipboard_set(cptext)
	emit_signal("doSave")

func _on_btn_prev_pressed() -> void:
	emit_signal("goPrev")
