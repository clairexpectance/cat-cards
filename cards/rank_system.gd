class_name RankSystem
extends RefCounted

var values: Array[int]
var names: Dictionary[int, StringName]
var min_rank: int
var max_rank: int

func _init(
    _values: Array[int], # sorted
    _names: Dictionary[int, StringName] = {},
) -> void:
    values = _values
    names = _names
    min_rank = values[0]
    max_rank = values[-1]

# --- queries ---

func has_rank(_rank: int) -> bool:
    return values.has(_rank)

func get_name(_rank: int) -> StringName:
    return names.get(_rank, str(_rank))

func size() -> int:
    return values.size()

func rank_stride() -> int:
    return _decade_ceil(max_rank - min_rank)

# --- utils ---

# #!gdscript-type-friction
static func int_range_inclusive(_min: int, _max: int) -> Array[int]:
    var result: Array[int] = []
    result.assign(range(_min, _max + 1))
    return result

static func _decade_ceil(n: int) -> int:
    var s := 10
    while s <= n:
        s *= 10
    return s

# --- presets ---

static var TREDECIMFOLD_COURT := RankSystem.new(
    RankSystem.int_range_inclusive(1, 13),
    {1: &"Ace", 11: &"Jack", 12: &"Queen", 13: &"King"},
)
static var STANDARD := TREDECIMFOLD_COURT
