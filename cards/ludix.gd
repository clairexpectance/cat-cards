class_name Ludix
extends RefCounted

class Card extends AbstractCard:
    var label: String
    var children: Array # Array[Card]; non-empty = branch, empty = leaf
    var action: Callable # leaf-only

    func _init(
        _label: String,
        _children: Array = [],
        _action: Callable = Callable(),
    ) -> void:
        label = _label
        children = _children
        action = _action

    func display_name() -> String:
        return label

    func is_leaf() -> bool:
        return children.is_empty()
