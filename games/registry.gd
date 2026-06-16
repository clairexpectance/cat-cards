class_name Registry
extends RefCounted

enum GameId {
    LUDIX, # ludic user-interfacing
    SUNNINGROCKS,
    DRAW_X,
    WORLDS_PAW,
}

class GameConfig:
    var id: GameId
    var display_name: String
    var hand_size: int
    var play_count: int
    var allow_reorder: bool

    func _init(
        _id: GameId,
        _display_name: String,
        _hand_size: int,
        _play_count: int,
        _allow_reorder: bool,
    ) -> void:
        id = _id
        display_name = _display_name
        hand_size = _hand_size
        play_count = _play_count
        allow_reorder = _allow_reorder

static func all() -> Array[GameConfig]:
    return [
        GameConfig.new(GameId.LUDIX, "DECK OF CATS", -1, 1, false),
        GameConfig.new(GameId.SUNNINGROCKS, "For Sunningrocks", 4, 4, true),
        GameConfig.new(GameId.DRAW_X, "Draw Cats", 4, 4, true),
        GameConfig.new(GameId.WORLDS_PAW, "World's Paw", 13, 13, true),
    ]

static func get_config(id: GameId) -> GameConfig: # | null
    for cfg: GameConfig in all():
        if cfg.id == id:
            return cfg
    return null
