extends Node
class_name Grid

@export var cell_size: int = 64
@export var width: int = 20
@export var height: int = 15

var blocked := {}

func world_to_cell(pos: Vector2) -> Vector2i:
	return Vector2i(
		int(pos.x / cell_size),
		int(pos.y / cell_size)
	)

func cell_to_world(cell: Vector2i) -> Vector2:
	return Vector2(
		cell.x * cell_size + cell_size / 2,
		cell.y * cell_size + cell_size / 2
	)

func is_inside(cell: Vector2i) -> bool:
	return cell.x >= 0 and cell.y >= 0 and cell.x < width and cell.y < height

func is_blocked(cell: Vector2i) -> bool:
	return blocked.has(cell)

func set_blocked(cell: Vector2i, value: bool):
	if value:
		blocked[cell] = true
	else:
		blocked.erase(cell)
