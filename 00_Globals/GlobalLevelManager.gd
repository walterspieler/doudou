extends Node

var current_tilemap_bounds: Array[Vector2]

signal TilemapBoundsChanged( new_bounds: Array[Vector2])

func ChangeTilemapBounds(new_bounds: Array[Vector2]) -> void:
	current_tilemap_bounds = new_bounds
	TilemapBoundsChanged.emit(new_bounds)
