# card_data.gd
class_name CardData
extends Resource

enum Suit {
	SPADES,
	HEARTS,
	CLUBS,
	DIAMONDS,
	OTHER,
}

@export var suit: Suit = Suit.OTHER
@export var rank: int = 0
#@export var card_name: String = ""
#@export var card_art: Texture2D
