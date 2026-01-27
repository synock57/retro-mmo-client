extends Node2D

@onready var entities = $Entities
@onready var camera = $Camera2D

var grid: Grid
var player_scene = preload("res://scenes/world/Player.tscn")
var player

func _ready():
	grid = Grid.new()
	add_child(grid)

	spawn_player(Vector2i(5, 5))

	camera.make_current()
	camera.position = player.position

func spawn_player(cell: Vector2i):
	player = player_scene.instantiate()
	entities.add_child(player)
	player.setup(cell, grid)

func _process(_delta):
	if player:
		camera.position = player.position

func _input(event):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var mouse_pos = get_global_mouse_position()
		var cell = grid.world_to_cell(mouse_pos)
		print("CLICK pos=", mouse_pos, " cell=", cell)
		player.request_move(cell)
