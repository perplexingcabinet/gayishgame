extends Node
class_name BoardManager

## Manages the game board state, piece movement, and positioning
## Handles board layout, space properties, and player piece locations

# Signals
signal piece_moved(player_index, from_position, to_position)
signal space_activated(space_index, player_index)

# Board configuration
var board_spaces: Array = []
var player_positions: Dictionary = {}  # player_index -> space_index


func _ready() -> void:
	initialize_board()


func initialize_board() -> void:
	"""Set up the game board with spaces"""
	board_spaces.clear()
	player_positions.clear()

	# TODO: Load board layout from configuration
	# For now, create a simple linear board as placeholder
	_create_default_board()


func _create_default_board() -> void:
	"""Create a default board layout"""
	# Create a simple path of spaces
	var space_count = 30  # Default board size
	for i in range(space_count):
		var space = {
			"index": i,
			"type": "normal",
			"connections": []
		}
		board_spaces.append(space)

	# Connect spaces in a linear path
	for i in range(space_count - 1):
		board_spaces[i].connections.append(i + 1)


func place_player(player_index: int, space_index: int) -> void:
	"""Place a player piece at a specific board space"""
	if space_index < 0 or space_index >= board_spaces.size():
		push_error("Invalid space index: " + str(space_index))
		return

	player_positions[player_index] = space_index


func move_player(player_index: int, spaces_to_move: int) -> void:
	"""Move a player piece by a number of spaces"""
	if not player_positions.has(player_index):
		push_error("Player not on board: " + str(player_index))
		return

	var current_position = player_positions[player_index]
	var new_position = current_position + spaces_to_move

	# Clamp to board bounds
	new_position = clamp(new_position, 0, board_spaces.size() - 1)

	if new_position != current_position:
		player_positions[player_index] = new_position
		piece_moved.emit(player_index, current_position, new_position)
		_activate_space(new_position, player_index)


func move_player_to(player_index: int, target_space: int) -> void:
	"""Move a player piece to a specific space"""
	if not player_positions.has(player_index):
		push_error("Player not on board: " + str(player_index))
		return

	if target_space < 0 or target_space >= board_spaces.size():
		push_error("Invalid target space: " + str(target_space))
		return

	var current_position = player_positions[player_index]
	player_positions[player_index] = target_space
	piece_moved.emit(player_index, current_position, target_space)
	_activate_space(target_space, player_index)


func _activate_space(space_index: int, player_index: int) -> void:
	"""Trigger any effects of landing on a space"""
	space_activated.emit(space_index, player_index)


func get_player_position(player_index: int) -> int:
	"""Get the current space index of a player"""
	return player_positions.get(player_index, -1)


func get_space_data(space_index: int) -> Dictionary:
	"""Get the data for a specific board space"""
	if space_index < 0 or space_index >= board_spaces.size():
		return {}
	return board_spaces[space_index]


func get_board_size() -> int:
	"""Get the total number of spaces on the board"""
	return board_spaces.size()


func get_players_at_space(space_index: int) -> Array:
	"""Get all player indices at a specific space"""
	var players_here = []
	for player_idx in player_positions:
		if player_positions[player_idx] == space_index:
			players_here.append(player_idx)
	return players_here
