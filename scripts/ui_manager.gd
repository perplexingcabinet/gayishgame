extends Node
class_name UIManager

## Manages UI updates and player interactions
## Coordinates between game state and visual representation

# Signals
signal button_pressed(button_name)
signal card_selected(card_index)

# UI element references (to be set when scenes are created)
var turn_indicator_label: Label
var score_display: Control
var hand_display: Control
var board_display: Control
var action_buttons: Control


func _ready() -> void:
	_connect_ui_elements()


func _connect_ui_elements() -> void:
	"""Find and connect to UI elements in the scene"""
	# These will be set up once UI scenes are created
	turn_indicator_label = get_node_or_null("%TurnIndicator")
	score_display = get_node_or_null("%ScoreDisplay")
	hand_display = get_node_or_null("%HandDisplay")
	board_display = get_node_or_null("%BoardDisplay")
	action_buttons = get_node_or_null("%ActionButtons")


func update_turn_indicator(player_index: int, player_name: String) -> void:
	"""Update the UI to show whose turn it is"""
	if turn_indicator_label:
		turn_indicator_label.text = player_name + "'s Turn"


func update_score_display(players: Array) -> void:
	"""Update the score display for all players"""
	if not score_display:
		return

	# TODO: Implement score display update logic
	pass


func update_hand_display(hand: Array) -> void:
	"""Update the visual representation of the player's hand"""
	if not hand_display:
		return

	# TODO: Implement hand display update logic
	# Clear existing cards and create new card UI elements
	pass


func update_board_display(player_positions: Dictionary) -> void:
	"""Update player piece positions on the board"""
	if not board_display:
		return

	# TODO: Implement board position update logic
	pass


func show_card_played_animation(card_data: Dictionary) -> void:
	"""Display animation for a card being played"""
	# TODO: Implement card play animation
	pass


func show_player_moved_animation(from_pos: int, to_pos: int) -> void:
	"""Display animation for a player piece moving"""
	# TODO: Implement movement animation
	pass


func show_notification(message: String, duration: float = 2.0) -> void:
	"""Display a temporary notification message"""
	# TODO: Implement notification toast/popup
	print("Notification: " + message)


func enable_action_buttons(enabled: bool) -> void:
	"""Enable or disable action buttons"""
	if action_buttons:
		for button in action_buttons.get_children():
			if button is Button:
				button.disabled = not enabled


func show_game_over_screen(winner_index: int, winner_name: String) -> void:
	"""Display the game over screen with winner information"""
	# TODO: Implement game over screen
	show_notification(winner_name + " wins!")


func show_main_menu() -> void:
	"""Show the main menu"""
	# TODO: Implement main menu display
	pass
