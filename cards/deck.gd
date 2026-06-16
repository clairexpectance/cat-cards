class_name Deck
extends RefCounted

var _cards: Array[CardData] = []

func add_standard_deck() -> void:
    for suit_val: int in CardData.FrenchSuit.values():
        for rank_val: int in range (1, 14):
            _cards.append(CardData.new(suit_val as CardData.FrenchSuit, rank_val))

func add_one_per_rank_random_suits(rng: RandomNumberGenerator) -> void:
    for rank_val: int in range(1, 14):
        var suit_val: int = rng.randi_range(0, 3)
        _cards.append(CardData.new(suit_val as CardData.FrenchSuit, rank_val))

func shuffle(rng: RandomNumberGenerator) -> void:
    for i: int in range(_cards.size() - 1, 0, -1):
        var j: int = rng.randi_range(0, i)
        var tmp: CardData = _cards[i]
        _cards[i] = _cards[j]
        _cards[j] = tmp

func deal(count: int) -> Array[CardData]:
    var dealt: Array[CardData] = []
    for _i: int in range(count):
        if _cards.is_empty():
            break
        dealt.append(_cards.pop_front())
    return dealt

func remaining() -> int:
    return _cards.size()

func is_empty() -> bool:
    return _cards.is_empty()
