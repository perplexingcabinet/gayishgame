extends RefCounted
class_name Player

## Represents a player in the game
## Manages player data, hand of cards, and player-specific actions

# Signals
signal hand_changed
signal score_changed(new_score)

# Player properties
var player_index: int = 0
var player_name: String = ""
var player_color: Color = Color.WHITE
var score: int = 0

# Player hand
var hand: Array = []  # Array of card data dictionaries
var max_hand_size: int = 5


func _init() -> void:
	player_name = "Player " + str(player_index + 1)


func set_player_name(new_name: String) -> void:
	"""Set the player's display name"""
	player_name = new_name


func set_player_color(new_color: Color) -> void:
	"""Set the player's color for their game piece"""
	player_color = new_color


func add_card_to_hand(card_data: Dictionary) -> bool:
	"""Add a card to the player's hand"""
	if hand.size() >= max_hand_size:
		push_warning("Hand is full for player " + str(player_index))
		return false

	hand.append(card_data)
	hand_changed.emit()
	return true


func remove_card_from_hand(card_index: int) -> Dictionary:
	"""Remove a card from hand by index and return it"""
	if card_index < 0 or card_index >= hand.size():
		push_error("Invalid card index: " + str(card_index))
		return {}

	var card = hand[card_index]
	hand.remove_at(card_index)
	hand_changed.emit()
	return card


func get_hand_size() -> int:
	"""Get the number of cards in hand"""
	return hand.size()


func get_card_at_index(index: int) -> Dictionary:
	"""Get card data at a specific hand index"""
	if index < 0 or index >= hand.size():
		return {}
	return hand[index]


func clear_hand() -> void:
	"""Remove all cards from hand"""
	hand.clear()
	hand_changed.emit()


func add_score(points: int) -> void:
	"""Add points to player's score"""
	score += points
	score_changed.emit(score)


func get_score() -> int:
	"""Get player's current score"""
	return score


func reset() -> void:
	"""Reset player state for a new game"""
	hand.clear()
	score = 0
	hand_changed.emit()
	score_changed.emit(score)
