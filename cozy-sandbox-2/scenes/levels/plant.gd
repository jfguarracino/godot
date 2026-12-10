extends StaticBody2D

var soil_grid_cell : Vector2i
var age : float
var max_age : int
var grow_speed : float

const  plant_data = {
	Global.Seeds.CORN : {
		'texture' : preload("res://graphics/plants/corn.png"),
		'grow speed' : 0.6,
		'max age' : 3},
	Global.Seeds.TOMATO : {
		'texture' : preload("res://graphics/plants/tomatoes.png"),
		'grow speed' : 0.8,
		'max age' : 3},
	Global.Seeds.PUMPKIN : {
		'texture' : preload("res://graphics/plants/pumpkin.png"),
		'grow speed' : 0.4,
		'max age' : 3}
}


func setup(seed_enum : Global.Seeds, grid_coord : Vector2i):
	soil_grid_cell = grid_coord
	$Sprite.texture = plant_data[seed_enum]['texture']
	max_age = plant_data[seed_enum]['max age']
	grow_speed = plant_data[seed_enum]['grow speed']

func grow(watered : bool):
	if watered:
		age = min(age + grow_speed, max_age)
		$Sprite.frame = int(age)


func _on_area_2d_body_entered(_body: Node2D) -> void:
	if age == max_age:
		queue_free()
