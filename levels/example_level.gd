extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_load_level()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _load_level() -> void:
	var bonuses = %Bonuses.get_used_cells()
	for bonus in bonuses:
		var data = %Bonuses.get_cell_tile_data(bonus)
		if (data == null):
			continue

		if (data.get_custom_data("Coin")):
			_posite_coin(bonus)

		if (data.get_custom_data("PlayerStart")):
			_posite_player(bonus)

	%Bonuses.hide()
	pass

func _load_coins() -> void:
	var bonuses = %Bonuses.get_used_cells()
	for bonus in bonuses:
		var pos = %Bonuses.map_to_local(bonus)
		var data = %Bonuses.get_cell_tile_data(bonus)
		if (data == null):
			continue

		if (!data.get_custom_data("Coin")):
			continue
		var coin = load("res://scenes/coin.tscn").instantiate()
		coin.position = pos
		add_child(coin)

	%Bonuses.hide()
	pass

func _load_player() -> void:

	pass

func _posite_coin(coord: Vector2i) -> void:
	var pos = %Bonuses.map_to_local(coord)
	var coin = load("res://scenes/coin.tscn").instantiate()
	coin.position = pos
	add_child(coin)
	pass
func _posite_player(coord: Vector2i) -> void:
	var pos = %Bonuses.map_to_local(coord)
	var player = load("res://scenes/player.tscn").instantiate()
	player.position = pos
	add_child(player)
	pass