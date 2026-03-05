# scene_switcher.gd
extends Node

# Private variable
var _params = null

# Call this instead to be able to provide arguments to the next scene
func change_scene(next_scene, params=null):
	print_debug("Changing scene to %s" % next_scene )
	_params = params
	get_tree().change_scene_to_file(next_scene)

# In the newly opened scene, you can get the parameters by name
func get_param(paramname):
	if _params != null and _params.has(paramname):
		return _params[paramname]
	return null

func get_params():
	if _params != null:
		return _params
	return null
