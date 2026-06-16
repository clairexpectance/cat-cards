class_name LudixCard
extends PanelContainer

signal played

var _card: AbstractCard

func setup(card: AbstractCard) -> void:
    _card = card

func _ready() -> void:
    $Label.text = _card.display_name()

func _gui_input(event: InputEvent) -> void:
    if event is InputEventMouseButton \
            and event.pressed \
            and event.button_index == MOUSE_BUTTON_LEFT:
        played.emit()
