extends Node
class_name GameManager

## Central game state and flow control
## Manages game initialization, turn progression, and win conditions

# Signals
signal game_started
signal game_ended(winner)
signal turn_changed(player_index)

# Game state
enum GameState {
	MENU,
	SETUP,
	PLAYING,
	PAUSED,
	GAME_OVER
}

var current_state: GameState = GameState.MENU
var current_player_index: int = 0
var players: Array = []

# Manager references
var card_manager: CardManager
var board_manager: BoardManager
var ui_manager: UIManager


func _ready() -> void:
	_initialize_managers()


func _initialize_managers() -> void:
	# Get or create manager nodes
	card_manager = get_node_or_null("CardManager")
	board_manager = get_node_or_null("BoardManager")
	ui_manager = get_node_or_null("UIManager")


func start_game(player_count: int) -> void:
	"""Initialize and start a new game"""
	current_state = GameState.SETUP
	_setup_players(player_count)
	current_state = GameState.PLAYING
	game_started.emit()
	_start_turn()


func _setup_players(count: int) -> void:
	"""Create player instances"""
	players.clear()
	for i in range(count):
		var player = Player.new()
		player.player_index = i
		players.append(player)


func _start_turn() -> void:
	"""Begin a player's turn"""
	turn_changed.emit(current_player_index)


func end_turn() -> void:
	"""End current player's turn and advance to next player"""
	current_player_index = (current_player_index + 1) % players.size()
	_start_turn()


func end_game(winner_index: int) -> void:
	"""End the game and declare a winner"""
	current_state = GameState.GAME_OVER
	game_ended.emit(winner_index)


func get_current_player() -> Player:
	"""Get the currently active player"""
	if players.is_empty():
		return null
	return players[current_player_index]
