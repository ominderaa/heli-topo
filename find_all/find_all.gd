extends Node2D

const NEAR_DISTANCE = 250

var TargetNumberOfCities
var NumberOfCitiesVisited = 0

var currentTargetIndex = 0
var totalDistance = 0

func _ready() -> void:
	var used_rect = $WorldMap.get_used_rect()
	var world_start = $WorldMap.map_to_local(used_rect.position)
	var world_end = $WorldMap.map_to_local(used_rect.size)
	$Helicopter/Camera2D.limit_left = world_start.x
	$Helicopter/Camera2D.limit_right = world_end.x * 2
	$Helicopter/Camera2D.limit_top = world_start.y
	$Helicopter/Camera2D.limit_bottom = world_end.y * 2
	$CanvasLayer/Hud.hideDirection()
	TargetNumberOfCities = SceneSwitcher.get_param("targetcount")

	$Helicopter.set_mapextent(world_start, world_end)
	$Helicopter.isArrived.connect(_on_Helicopter_arrived)
	$Helicopter.isStarted.connect(_on_Helicopter_started)
	$Helicopter.enableCollisions(true)
	Capitals.shuffle()
	currentTargetIndex = 0
	setTargetCity()
	Stopwatch.reset();
	Stopwatch.set_mode_up()
	$StartTimer.start()

func setTargetCity() -> void:
	var targetCity = Capitals.getItem(currentTargetIndex)
	var targetVector = Vector2(targetCity.x, targetCity.y) * $WorldMap.scale.x
	var distancevector = $Helicopter.position - targetVector
	var distancetotarget = sqrt( distancevector.x * distancevector.x + distancevector.y * distancevector.y )
	totalDistance += distancetotarget
	
	$CanvasLayer/Hud.showTarget(targetCity.name, targetCity.country)
	$TargetCity.position = targetVector

func setNextTargetCity() -> void:
	currentTargetIndex =  currentTargetIndex + 1
	if currentTargetIndex < Capitals.size():
		setTargetCity()
	else:
		gameOver()

func _on_update_timer_timeout()-> void:
	var distancevector = $Helicopter.position - $TargetCity.position
	var distancetotarget = sqrt( distancevector.x * distancevector.x + distancevector.y * distancevector.y )
	$TargetCity.set_helinear(distancetotarget < NEAR_DISTANCE)
	$CanvasLayer/Hud.setDirection($Helicopter.position, Vector2(Capitals.getItem(currentTargetIndex).x, Capitals.getItem(currentTargetIndex).y))
	if $Helicopter.get_flymode() == 0:
		$CanvasLayer/Hud.updateTime(Stopwatch.get_time())

func gameOver():
	Stopwatch.stop();
	$HelpTimer.stop()
	$Timer.stop()

	var elapsed = Stopwatch.get_time()
	var params = {
		"elapsed": elapsed,
		"distance": totalDistance,
		"points": NumberOfCitiesVisited * totalDistance / (elapsed/1000)
	}
	#SceneSwitcher.change_scene("res://FindAll/summary/FindAllSummary.tscn", params)


func _on_Helicopter_arrived()-> void:
	Stopwatch.stop()
	$HelpTimer.stop()
	$CanvasLayer/Hud.hideDirection();
	NumberOfCitiesVisited += 1
	$CanvasLayer/Hud.updateCitiesFound(NumberOfCitiesVisited)
	if NumberOfCitiesVisited >= TargetNumberOfCities:
		gameOver()
	else:
		setNextTargetCity();
		$StartTimer.start()

func _on_Helicopter_started()-> void:
	Stopwatch.start()

func _on_HelpTimer_timeout()-> void:
	$CanvasLayer/HUD.showDirection();

func _on_start_timer_timeout() -> void:
	$HelpTimer.start()
	$Helicopter.start()
