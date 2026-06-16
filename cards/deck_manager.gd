extends Node

@export var deck: Array[CardData] = []

func _ready() -> void:
    shuffle_deck()

func shuffle_deck() -> void:
    deck.shuffle()

func draw_card() -> CardData:
    if deck.is_empty():
        return null
    #return deck.pop()
    return deck.pop_back()
