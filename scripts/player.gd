extends Node2D

@export var move_speed := 6.0

var grid: Grid
var current_cell: Vector2i
var target_cell: Vector2i
var moving := false

func setup(start_cell: Vector2i, grid_ref: Grid):
	grid = grid_ref
	current_cell = start_cell
	target_cell = start_cell
	position = grid.cell_to_world(current_cell)

func _process(delta):
	if not moving:
		return

	var target_pos = grid.cell_to_world(target_cell)
	position = position.lerp(target_pos, delta * move_speed)

	if position.distance_to(target_pos) < 2:
		position = target_pos
		current_cell = target_cell
		moving = false

func request_move(cell: Vector2i):
	if moving:
		return
	if not grid.is_inside(cell):
		return
	if grid.is_blocked(cell):
		return

	target_cell = cell
	moving = true
