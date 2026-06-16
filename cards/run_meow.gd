extends SceneTree

const SOURCE_ITEMS := [
    "α",
    "β",
    "γ",
    "δ",
    "ε",
    "ζ",
    "η",
    "θ",
    "ι",
    "κ",
    "λ",
    "μ",
    "ν",
    "ξ",
    "ο",
    "π",
    "ρ",
    "ς",
    "σ",
    "τ",
    "υ",
    "φ",
    "χ",
    "ψ",
    "ω",

]

func _init() -> void:
    var args: PackedStringArray = OS.get_cmdline_user_args()
    run_cli_task(args)
    quit()

func run_cli_task(_args: PackedStringArray) -> void:
    var items = [
        CardData.create_display_name(SuitSystem.FRENCH.SPADES, 0),
        CardData.create_display_name(CardData.FrenchSuit.SPADES, 1),
        CardData.create_display_name(CardData.FrenchSuit.SPADES, 2),
        CardData.create_display_name(CardData.FrenchSuit.SPADES, 10),
        CardData.create_display_name(CardData.FrenchSuit.SPADES, 11),
        CardData.create_display_name(CardData.FrenchSuit.SPADES, 12),
        CardData.create_display_name(CardData.FrenchSuit.SPADES, 13),
        CardData.create_display_name(CardData.FrenchSuit.SPADES, 14),
    ]
    print(items)
    prints(CardData.FRENCH_SUITS)
    #process_card(func(suit, rank):
        #print("Processing: ", suit, " of rank ", rank)
    #)
