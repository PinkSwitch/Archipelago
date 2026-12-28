from BaseClasses import Item, ItemClassification
from .Items import item_table


class Z2Item(Item):
    game: str = "Zelda II: The Adventure of Link"


def generate_early(world) -> None:
    from .setup_game import setup_game
    if hasattr(world.multiworld, "re_gen_passthrough"):  # If UT
        if "Zelda II: The Adventure of Link" not in world.multiworld.re_gen_passthrough:
            return

        passthrough = world.multiworld.re_gen_passthrough["Zelda II: The Adventure of Link"]
        world.is_ut_gen = True
        # world.starting_glyph = passthrough["starting_glyph"] TODO: FILL WHEN SLOT DATA

    setup_game(world)
    world.auth_id = world.random.getrandbits(32)


def create_regions(world) -> None:
    from .setup_game import place_static_items
    from .Regions import init_areas

    init_areas(world)
    place_static_items(world)


def create_item(world, name: str) -> Z2Item:
    data = set_classifications(world, name)
    return Z2Item(name, data.classification, data.code, world.player)


def set_classifications(world, name, as_event=False) -> Z2Item:
    item_data = item_table[name]

    item = Z2Item(name, item_data.classification, item_data.code, world.player)
    if as_event:
        item.code = None

    return item


def create_items(world) -> None:
    from .modules.generator_items import create_conditional_items
    pool = []
    for name, data in item_table.items():
        #  First we fill the base pool, all items as set in the Items file
        for _ in range(data.default_count):
            item = set_classifications(world, name)
            pool.append(item)

    create_conditional_items(world, pool)

    filler_location_count = len(world.multiworld.get_unfilled_locations(world.player)) - len(pool)

    for i in range(filler_location_count):
        item = set_classifications(world, get_filler_item_name(world))
        pool.append(item)

    world.multiworld.itempool += pool


def get_filler_item_name(world) -> str:
    filler_pool = ["P-Bag (50)", "P-Bag (100)", "P-Bag (200)", "P-Bag (500)", "Small Magic Jar", "Large Magic Jar"]
    filler_item = world.random.choice(filler_pool)

    return filler_item


def set_rules(world) -> None:
    from .Rules import set_location_rules
    set_location_rules(world)