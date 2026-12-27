from typing import Dict, Set, NamedTuple, Optional
from BaseClasses import ItemClassification


class ItemData(NamedTuple):
    category: str
    code: Optional[int]
    classification: ItemClassification
    default_count: Optional[int] = 1


item_table: Dict[str, ItemData] = {
    "Candle": ItemData("Equipment", 0x01, ItemClassification.progression),
    "Handy Glove": ItemData("Equipment", 0x02, ItemClassification.progression),
    "Raft": ItemData("Equipment", 0x03, ItemClassification.progression),
    "Boots": ItemData("Equipment", 0x04, ItemClassification.progression),
    "Flute": ItemData("Equipment", 0x05, ItemClassification.progression),
    "Cross": ItemData("Equipment", 0x06, ItemClassification.progression),
    "Hammer": ItemData("Equipment", 0x07, ItemClassification.progression),
    "Magical Key": ItemData("Equipment", 0x08, ItemClassification.progression),

    "P-Bag (50)": ItemData("Points", 0x0B, ItemClassification.filler, 0),
    "P-Bag (100)": ItemData("Points", 0x0C, ItemClassification.filler, 0),
    "P-Bag (200)": ItemData("Points", 0x0D, ItemClassification.filler, 0),
    "P-Bag (500)": ItemData("Points", 0x0E, ItemClassification.filler, 0),

    "Magic Container": ItemData("Containers", 0x0F, ItemClassification.progression, 4),
    "Heart Container": ItemData("Containers", 0x10, ItemClassification.useful, 4),

    "Small Magic Jar": ItemData("Refills", 0x11, ItemClassification.filler, 0),
    "Large Magic Jar": ItemData("Refills", 0x12, ItemClassification.filler, 0),

    "1-Up Doll": ItemData("Lives", 0x13, ItemClassification.useful, 0),

    "Water of Life": ItemData("Quest Items", 0x14, ItemClassification.progression),
    "Trophy": ItemData("Quest Items", 0x15, ItemClassification.progression),
    "Child": ItemData("Quest Items", 0x16, ItemClassification.progression),

    "Shield Spell": ItemData("Spells", 0x17, ItemClassification.useful, 0),
    "Jump Spell": ItemData("Spells", 0x18, ItemClassification.progression, 0),
    "Life Spell": ItemData("Spells", 0x19, ItemClassification.useful, 0),
    "Fairy Spell": ItemData("Spells", 0x1A, ItemClassification.progression, 0),
    "Fire Spell": ItemData("Spells", 0x1B, ItemClassification.useful, 0),
    "Reflect Spell": ItemData("Spells", 0x1C, ItemClassification.progression, 0),
    "Spell Spell": ItemData("Spells", 0x1D, ItemClassification.progression, 0),
    "Thunder Spell": ItemData("Spells", 0x1E, ItemClassification.progression, 0),

    "Bagu's Letter": ItemData("Quest Items", 0x1F, ItemClassification.progression, 0),
    "Mirror": ItemData("Quest Items", 0x20, ItemClassification.progression, 0),
    "Water": ItemData("Quest Items", 0x21, ItemClassification.progression, 0),

    "Jump Thrust": ItemData("Sword Techniques", 0x22, ItemClassification.progression),
    "Downward Thrust": ItemData("Sword Techniques", 0x23, ItemClassification.progression),

    # AP Item
    # AP Item

    "Small Key (Parapa Palace)": ItemData("Keys", 0x26, ItemClassification.progression, 0),
    "Small Key (Midoro Palace)": ItemData("Keys", 0x27, ItemClassification.progression, 0),
    "Small Key (Island Palace)": ItemData("Keys", 0x28, ItemClassification.progression, 0),
    "Small Key (Maze Palace)": ItemData("Keys", 0x29, ItemClassification.progression, 0),
    "Small Key (Palace on the Sea)": ItemData("Keys", 0x2A, ItemClassification.progression, 0),
    "Small Key (Three-Eye Rock Palace)": ItemData("Keys", 0x2B, ItemClassification.progression, 0),
    "Small Key (Great Palace)": ItemData("Keys", 0x2C, ItemClassification.progression, 0),

    "Progressive Jump Spell": ItemData("Spells", 0x2D, ItemClassification.progression, 0),

    "Boss Key (Parapa Palace)": ItemData("Boss Keys", 0x2E, ItemClassification.progression, 0),
    "Boss Key (Midoro Palace)": ItemData("Boss Keys", 0x2F, ItemClassification.progression, 0),
    "Boss Key (Island Palace)": ItemData("Boss Keys", 0x30, ItemClassification.progression, 0),
    "Boss Key (Maze Palace)": ItemData("Boss Keys", 0x31, ItemClassification.progression, 0),
    "Boss Key (Palace on the Sea)": ItemData("Boss Keys", 0x32, ItemClassification.progression, 0),
    "Boss Key (Three-Eye Rock Palace)": ItemData("Boss Keys", 0x33, ItemClassification.progression, 0),
    "Boss Key (Great Palace)": ItemData("Boss Keys", 0x34, ItemClassification.progression, 0),

    "Triforce of Courage": ItemData("Events", None, ItemClassification.progression, 0),
    "Crystal Set": ItemData("Events", None, ItemClassification.progression, 0),
}


def get_item_names_per_category() -> Dict[str, Set[str]]:
    categories: Dict[str, Set[str]] = {}

    for name, data in item_table.items():
        if data.category != "Events":
            categories.setdefault(data.category, set()).add(name)

    return categories


filler_items = [
    "Small Magic Jar",
    "Large Magic Jar",
    "P-Bag (50)",
    "P-Bag (100)",
    "P-Bag (200)",
    "P-Bag (500)"]
