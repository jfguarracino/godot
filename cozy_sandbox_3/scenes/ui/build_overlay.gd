extends Node2D

var current_grid_coord : Vector2i

@export var start_grid_offset : Vector2i = Vector2i(2, 1)


func reveal(pos : Vector2):
	show()
	current_grid_coord = Vector2i(int(pos.x / Global.TILE_SIZE),
		int(pos.y / Global.TILE_SIZE)) + start_grid_offset
	
	position = current_grid_coord * Global.TILE_SIZE
