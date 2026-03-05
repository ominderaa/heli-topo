extends Node

enum Mode { UP = 0, DOWN }

var elapsedtime

var startrun
var running = false
var mode = Mode.UP

func _ready():
	reset()
	
func is_running():
	return running


func set_mode_up():
	mode = Mode.UP

func set_mode_down():
	mode = Mode.DOWN


func reset():
	print_debug("Stopwatch reset")
	elapsedtime = 0
	running = false


func start():
	startrun = Time.get_ticks_msec()
	running = true
	print_debug("Stopwatch start at %d" % [elapsedtime])


func stop():
	if is_running():
		var runtime = Time.get_ticks_msec() - startrun
		if mode == Mode.UP:
			elapsedtime += runtime
		else:
			elapsedtime -= runtime
		startrun = 0
		running = false
	else:
		print_debug("Stopping a stopped stopwatch at %d" % [elapsedtime])
	print_debug("Stopwatch stopped at %d" % [elapsedtime])


func get_time():
	if mode == Mode.UP:
		if is_running():
			var runtime = Time.get_ticks_msec() - startrun
			return elapsedtime + runtime
		else:
			return elapsedtime
	else:
		if is_running():
			var runtime = Time.get_ticks_msec() - startrun
			var curvalue = elapsedtime - runtime
			if curvalue <= 0:
				curvalue = 0
				stop()
			return curvalue
		else:
			return elapsedtime


func set_time(time):
	elapsedtime = time
