extends Node

const LUDIX_CARD_SCENE := preload("res://games/ludix/ludix_card.tscn")

@onready var _hand_container: HBoxContainer = $HandContainer

var _nav_stack: Array = []  # Array of Array[Ludix.Card]

func _ready() -> void:
    _nav_push(_build_root())

func _build_root() -> Array:
    return [
        Ludix.Card.new("Games", [
            Ludix.Card.new("Claws for Sunningrocks", [], _start_game.bind(Registry.GameId.SUNNINGROCKS)),
            Ludix.Card.new("Draw Cats", [], _start_game.bind(Registry.GameId.DRAW_X)),
            Ludix.Card.new("World's Paw", [], _start_game.bind(Registry.GameId.WORLDS_PAW)),
        ]),
        Ludix.Card.new("View Cards", [], _view_cards),
        Ludix.Card.new("Credits", [], _show_credits),
    ]

func _nav_push(cards: Array) -> void:
    _nav_stack.push_back(cards)
    _deal_hand(cards)

func _nav_back() -> void:
    if _nav_stack.size() <= 1:
        return
    _nav_stack.pop_back()
    _deal_hand(_nav_stack.back())

func _deal_hand(cards: Array) -> void:
    _clear_hand()
    for card: Ludix.Card in cards:
        var node := LUDIX_CARD_SCENE.instantiate()
        node.setup(card)
        node.played.connect(_on_card_played.bind(card))
        _hand_container.add_child(node)

func _clear_hand() -> void:
    for child in _hand_container.get_children():
        child.queue_free()

func _on_card_played(card: Ludix.Card) -> void:
    if card.is_leaf():
        card.action.call()
    else:
        _nav_push(card.children)

func _start_game(_id: Registry.GameId) -> void:
    pass  # TODO: load game scene

func _view_cards() -> void:
    pass  # TODO

func _show_credits() -> void:
    pass  # TODO
