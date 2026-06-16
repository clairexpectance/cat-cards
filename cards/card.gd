extends Node2D

const CARD_SCALE := 3
const CARD_WIDTH := 500
const CARD_HEIGHT := 726

enum Suit { SPADES, HEARTS, CLUBS, DIAMONDS }

@export var suit: Suit = Suit.SPADES
@export var rank: int = 1

@onready var sprite: Sprite2D = $Sprite2D
@onready var highlight: ColorRect = $Highlight

var is_selected := false
var has_violation := false

func _ready() -> void:
    scale = Vector2(CARD_SCALE, CARD_SCALE)
    _update_sprite()
    _update_highlight()

func _update_sprite() -> void:
    sprite.texture = load(get_png_path(suit, rank))

func _update_highlight() -> void:
    if has_violation:
        highlight.color = Color(1, 0.2, 0.2, 0.4)
    elif is_selected:
        highlight.color = Color(1, 1, 0.2, 0.3)
    else:
        highlight.color = Color.TRANSPARENT

func set_violation(state: bool) -> void:
    has_violation = state
    _update_highlight()

func get_rank() -> int:
    return rank

func get_suit() -> Suit:
    return suit

func is_red() -> bool:
    return suit == Suit.HEARTS or suit == Suit.DIAMONDS

static func get_png_path(_suit: Suit, _rank: int) -> String:
    return "res://assets/png-cards/%s_%s.png" % [
        get_suit_name(_suit).to_lower(),
        get_rank_str(_rank).to_lower(),
    ]

static func get_suit_name(_suit: Suit) -> String:
    match _suit:
        Suit.SPADES:   return "Spades"
        Suit.HEARTS:   return "Hearts"
        Suit.CLUBS:    return "Clubs"
        Suit.DIAMONDS: return "Diamonds"
        _:             return "Other"

static func get_rank_str(_rank: int) -> String:
    match _rank:
        1: return "Ace"
        11: return "Jack"
        12: return "Queen"
        13: return "King"
        _: return str(_rank)
