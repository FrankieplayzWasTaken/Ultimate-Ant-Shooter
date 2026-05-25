class_name PlayerCharacter
extends InteractiveObject

@export_range(0, 1000) var speed :=100

var last_position: Vector2
var travel_distance := 0.0

func _ready() -> void:
	last_position = position

func _physics_process(delta: float) -> void:
	player_Input()
	if move_and_slide():
		resolve_collision()
	velocity = Vector2.ZERO
		
	travel_distance += last_position.distance_to(position)
	last_position = position
	
func _process(delta: float) -> void:
	HUD.show_travel_distance(travel_distance)
	
func player_Input() ->void:
	var vector := Input.get_vector("left", "right", "up", "down")
	velocity += vector * speed

func resolve_collision() -> void:
	for i in get_slide_collision_count():
		var collision := get_slide_collision(i)
		var body := collision.get_collider() as Box
		if body:
			body.apply_impact(velocity)

func displace(offset: Vector2) -> void:
	super(offset)
	last_position = position
