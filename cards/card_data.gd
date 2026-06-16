class_name CardData
extends AbstractCard

static var SUIT_SYSTEM := SuitSystem.FRENCH
static var RANK_SYSTEM := RankSystem.STANDARD

const DEFAULT_SUIT := &"Spades"
const DEFAULT_RANK := 1

@export var suit := DEFAULT_SUIT
@export var rank := DEFAULT_RANK

func _init(
    _suit: StringName = DEFAULT_SUIT,
    _rank: int = DEFAULT_RANK,
) -> void:
    suit = _suit
    rank = _rank

func display_name() -> String:
    return create_display_name(suit, rank)

func get_suit() -> StringName:
    return suit

func get_rank() -> int:
    return rank

static func get_suit_name(_suit: StringName) -> StringName:
    return _suit if SUIT_SYSTEM.suits.has(_suit) else &""

static func get_rank_name(_rank: int) -> String:
    return RANK_SYSTEM.get_name(_rank)

static func get_png_path(_suit: StringName, _rank: int) -> String:
    return "res://assets/png-cards/%s_%s.png" % [
        get_suit_name(_suit).to_lower(),
        get_rank_name(_rank).to_lower(),
    ]

static func create_display_name(_suit: StringName, _rank: int) -> String:
    var suit_name := get_suit_name(_suit)
    var rank_name := get_rank_name(_rank)
    return "Void " + rank_name if suit_name.is_empty() else "%s of %s" % [
        rank_name,
        suit_name,
    ]

static func create_all_names() -> Array:
    var deck := []
    for _suit in SUIT_SYSTEM.suits:
        for _rank in RANK_SYSTEM.values:
            deck.append(CardData.create_display_name(_suit, _rank))
    return deck

static func get_sort_key(_suit: StringName, _rank: int) -> int:
    return SUIT_SYSTEM.indices[_suit] * RANK_SYSTEM.rank_stride() + (_rank - RANK_SYSTEM.min_rank)
