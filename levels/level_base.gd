class_name LevelBase
extends Node2D

# Базовый класс для уровней.
# Каждый уровень должен иметь следующие ноды:
# - Background (TileMapLayer) - фон
# - Ground (TileMapLayer) - земля
# - Bonuses (TileMapLayer) - бонусы

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_load_level()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _load_level() -> void:
	_load_coins()
	_load_player()


func _load_coins() -> void:
	var bonuses = %Bonuses.get_used_cells()
	for bonus in bonuses:
		var pos = %Bonuses.map_to_local(bonus)
		var data = %Bonuses.get_cell_tile_data(bonus)
		if data == null:
			continue

		if not data.get_custom_data("Coin"):
			continue
		var coin = load("res://scenes/coin.tscn").instantiate()
		coin.position = pos
		add_child(coin)

	%Bonuses.hide()


func _load_player() -> void:
	var bonuses = %Bonuses.get_used_cells()
	for bonus in bonuses:
		var pos = %Bonuses.map_to_local(bonus)
		var data = %Bonuses.get_cell_tile_data(bonus)
		if data == null:
			continue

		if not data.get_custom_data("PlayerStart"):
			continue
		var player = load("res://scenes/player.tscn").instantiate()
		player.position = pos
		add_child(player)
		break


func _posite_coin(coord: Vector2i) -> void:
	var pos = %Bonuses.map_to_local(coord)
	var coin = load("res://scenes/coin.tscn").instantiate()
	coin.position = pos
	add_child(coin)


func _posite_player(coord: Vector2i) -> void:
	var pos = %Bonuses.map_to_local(coord)
	var player = load("res://scenes/player.tscn").instantiate()
	player.position = pos
	add_child(player)
