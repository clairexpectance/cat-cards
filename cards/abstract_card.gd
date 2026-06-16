class_name AbstractCard
extends Resource

const VOID_OF_SUIT := &""
const VOID_OF_RANK := -1

func is_suited() -> bool:
  return get_suit() != VOID_OF_SUIT

func is_ranked() -> bool:
  return get_rank() != VOID_OF_RANK

func get_suit() -> StringName:
  return VOID_OF_SUIT

func get_rank() -> int:
  return VOID_OF_RANK

func display_name() -> String:
  return ""

func get_texture() -> Texture2D:
  return null
