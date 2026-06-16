class_name SuitSystem
extends RefCounted

var name: StringName
var suits: Array[StringName]
var indices: Dictionary = {}

func _init(_name: StringName, _suits: Array[StringName]) -> void:
    name = _name
    suits = _suits
    for i in suits.size():
        indices[suits[i]] = i + 1 # in-game values are 1-indexed

func is_void() -> bool:
    return suits.is_empty()

enum FrenchSuit { SPADES = 1, HEARTS, CLUBS, DIAMONDS }
static var FRENCH := SuitSystem.new(
    &"French",
    [&"Spades", &"Hearts", &"Clubs", &"Diamonds"],
)

enum RbygSuit { RED = 1, BLUE, YELLOW, GREEN }
static var RBYG := SuitSystem.new(
    &"RBYG",
    [&"Red", &"Blue", &"Yellow", &"Green"],
)
