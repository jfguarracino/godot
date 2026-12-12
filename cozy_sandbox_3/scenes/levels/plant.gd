extends StaticBody2D

@onready var player = get_tree().get_first_node_in_group('Player')

var plant_resource : Global.Resources
var soil_grid_cell: Vector2i
var age: float
var max_age: int
var grow_speed: float
const plant_data = {
	Global.Seeds.CORN: {
		'texture': preload("res://graphics/plants/corn.png"), 
		'grow speed': 1,
		'max age': 3,
		'resource': Global.Resources.CORN},
	Global.Seeds.TOMATO: {
		'texture': preload("res://graphics/plants/tomatoes.png"),
		'grow speed': 0.8,
		'max age': 3,
		'resource': Global.Resources.TOMATO},
	Global.Seeds.PUMPKIN: {
		'texture': preload("res://graphics/plants/pumpkin.png"),
		'grow speed': 0.4,
		'max age': 3,
		'resource': Global.Resources.PUMPKIN},
}


func setup(seed_enum: Global.Seeds, grid_coord: Vector2i):
	soil_grid_cell = grid_coord
	$Sprite2D.texture = plant_data[seed_enum]['texture']
	max_age = plant_data[seed_enum]['max age']
	grow_speed = plant_data[seed_enum]['grow speed']
	plant_resource = plant_data[seed_enum]['resource']


func grow(watered: bool):
	if watered:
		age = min(age + grow_speed, max_age)
		$Sprite2D.frame = int(age)


func _on_area_2d_body_entered(_body: Node2D) -> void:
	if age == max_age:
		player.get_resource(plant_resource)
		queue_free()
