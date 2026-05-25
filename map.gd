class_name GameMap
extends Node2D

@export var map_name := "Map"
var player_character: PlayerCharacter

var register_detector_count := 0
var valid_detector_count := 0

var current_map_time := 0.0
var map_save_data: Dictionary
const KEY_BEST_TIME := "best_time"
const KEY_BEST_TRAVEL_DISTANCE := "best_travel_distance"

func _ready()-> void:
	for detector in $Detectors.get_children():
		register_detector_count += 1
		detector.validity_changed.connect(_on_detector_validity_changed)

	player_character = $Player as PlayerCharacter
	
	Main.map_loaded(self)
	HUD.show_map_info(self)
	HUD.show_map_detector_count(
		valid_detector_count, register_detector_count
	)

func _process(delta: float) -> void:
	current_map_time += delta
	HUD.show_map_time(current_map_time)
	
func useless() -> void:
	pass
	

func _on_detector_validity_changed(valid: bool) -> void:
	if valid:
		valid_detector_count += 1
		if valid_detector_count == register_detector_count:
			_update_best_scores()
			Main.load_next_map()
	else:
		valid_detector_count -= 1
		
	HUD.show_map_detector_count(
		valid_detector_count, register_detector_count
	)
		
func _update_best_scores() -> void:
	@warning_ignore("unused_variable")
	var new_time := floori(current_map_time)
	if(
		not has_best_time() or new_time < get_best_time() 
	):
		map_save_data[KEY_BEST_TIME] = new_time
		print("New Best Time: %ds" % new_time)
	else: 
		new_time = -1
		
	var new_travel_distance := floori(player_character.travel_distance)
	if(
		not has_best_travel_distance() or new_travel_distance < get_best_travel_distance()
	):
		map_save_data[KEY_BEST_TRAVEL_DISTANCE] = new_travel_distance
		print("New Best Travel Distance: %ds" % new_travel_distance)
	else: 
		new_travel_distance = -1	
		
	HUD.show_new_best_map_scores(new_time, new_travel_distance)

func get_best_time() -> int:
	return map_save_data[KEY_BEST_TIME]
	
func has_best_time() -> bool:
	return map_save_data.has(KEY_BEST_TIME)
	
func get_best_travel_distance() -> int:
	return map_save_data[KEY_BEST_TRAVEL_DISTANCE]
	
func has_best_travel_distance() -> bool:
	return map_save_data.has(KEY_BEST_TRAVEL_DISTANCE)
