extends MarginContainer

const NEAR_DISTANCE = 250

func _read():
	$HBoxContainer/TargetContainer/TargetCity.text = ""
	$HBoxContainer/TargetContainer/TargetCountry.text = ""
	$HBoxContainer/TimerContainer/TimePassed.text = ""
	
func showTarget(cityname, country):
	$HBoxContainer/TargetContainer/TargetCity.text = cityname
	$HBoxContainer/TargetContainer/TargetCountry.text = country
	
func updateTime(millisecs):
	var seconds = int(millisecs/1000.0)
	var milli = millisecs - seconds*1000
	var minutes = int(seconds/60.0)
	seconds = seconds - (minutes*60.0)

	var tenth = int(milli/100)
	if minutes > 0:
		$HBoxContainer/TimerContainer/TimePassed.text = "%d:%02d.%0d" % [minutes,seconds,tenth]
	else:
		$HBoxContainer/TimerContainer/TimePassed.text = "%d.%0d" % [seconds,tenth]
	
func updateCitiesFound(amount):
	$HBoxContainer/TimerContainer/CitiesFound.text = "%d" % [amount]

func updatePositionHeli(pos):
	var PosX = "heli X: %5.1f" % [pos.x]
	var PosY = "Y: %5.1f" % [pos.y]
	$VBoxContainer/HBoxContainerHeli/PositionLabelX.text = PosX
	$VBoxContainer/HBoxContainerHeli/PositionLabelY.text = PosY
