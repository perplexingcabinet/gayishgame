extends Node
class_name CardManager

## Manages the card deck, drawing, and card effects
## Handles card data loading and card-related game logic

# Signals
signal card_drawn(card_data)
signal deck_shuffled
signal deck_empty

# Card deck state
var draw_pile: Array = []
var discard_pile: Array = []
var card_definitions: Dictionary = {}


func _ready() -> void:
	load_card_data()


func load_card_data() -> void:
	"""Load card definitions from JSON data file"""
	var file_path = "res://data/cards.json"
	if not FileAccess.file_exists(file_path):
		push_warning("Card data file not found: " + file_path)
		return

	var file = FileAccess.open(file_path, FileAccess.READ)
	if file:
		var json_string = file.get_as_text()
		file.close()

		var json = JSON.new()
		var parse_result = json.parse(json_string)
		if parse_result == OK:
			card_definitions = json.data
		else:
			push_error("Failed to parse card data JSON")


func initialize_deck() -> void:
	"""Create initial draw pile from card definitions"""
	draw_pile.clear()
	discard_pile.clear()

	# Add cards based on definitions
	if card_definitions.has("cards"):
		for card_data in card_definitions.cards:
			draw_pile.append(card_data)

	shuffle_deck()


func shuffle_deck() -> void:
	"""Shuffle the draw pile"""
	draw_pile.shuffle()
	deck_shuffled.emit()


func draw_card() -> Dictionary:
	"""Draw a card from the deck"""
	if draw_pile.is_empty():
		_reshuffle_discard()

	if draw_pile.is_empty():
		deck_empty.emit()
		return {}

	var card = draw_pile.pop_front()
	card_drawn.emit(card)
	return card


func discard_card(card_data: Dictionary) -> void:
	"""Add a card to the discard pile"""
	discard_pile.append(card_data)


func _reshuffle_discard() -> void:
	"""Move discard pile back to draw pile and shuffle"""
	if discard_pile.is_empty():
		return

	draw_pile = discard_pile.duplicate()
	discard_pile.clear()
	shuffle_deck()


func get_deck_count() -> int:
	"""Get number of cards remaining in draw pile"""
	return draw_pile.size()


func get_discard_count() -> int:
	"""Get number of cards in discard pile"""
	return discard_pile.size()
