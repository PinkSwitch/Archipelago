from BaseClasses import Item
import typing
import pkgutil
import os
from .Items import item_table
from .Options import KeyLocations, SageRequirements
from .modules.key_shuffle import shuffle_palace_keys
from .Rom import patch_rom, Z2ProcPatch, world_version


class Z2Item(Item):
    game: str = "Zelda II: The Adventure of Link"


def generate_early(world) -> None:
    from .setup_game import setup_game
    if hasattr(world.multiworld, "re_gen_passthrough"):  # If UT
        if "Zelda II: The Adventure of Link" not in world.multiworld.re_gen_passthrough:
            return

        passthrough = world.multiworld.re_gen_passthrough["Zelda II: The Adventure of Link"]
        world.is_ut_gen = True
        world.container_requirements = passthrough["sage_containers"]
        world.options.add_boss_keys.value = passthrough["add_boss_keys"]
        world.options.great_palace_crystals.value = passthrough["palace_crystals"]
        world.options.cross_logic.value = passthrough["cross_logic"]
        world.options.candle_logic.value = passthrough["candle_logic"]
        world.options.shuffle_quest_items.value = passthrough["shuffle_quest_items"]
        world.options.dark_link_crystals.value = passthrough["link_crystals"]
        world.options.better_boots.value = passthrough["better_boots"]
        world.options.move_river_devil.value = passthrough["move_devil"]
        world.options.remove_early_boulder.value = passthrough["remove_early_boulder"]
        world.options.death_mountain_shortcut.value = passthrough["mountain_shortcut"]
        world.options.faster_great_palace.value = passthrough["fast_palace"]
        world.options.shuffle_static_fairies.value = passthrough["static_fairies"]
        world.options.get_items_as_fairy.value = passthrough["items_as_fairy"]
        world.options.shuffle_hidden_bottles.value = passthrough["hidden_bottles"]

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
    pre_filled_items = 0
    from .modules.generator_items import create_conditional_items
    pool = []
    for name, data in item_table.items():
        #  First we fill the base pool, all items as set in the Items file
        for _ in range(data.default_count):
            item = set_classifications(world, name)
            pool.append(item)

    create_conditional_items(world, pool)

    if world.options.key_locations == KeyLocations.option_shuffled:
        pre_filled_items = (pre_filled_items + world.palace_keys["Parapa Palace"] +
                            world.palace_keys["Midoro Palace"] + world.palace_keys["Island Palace"] +
                            world.palace_keys["Maze Palace"] + world.palace_keys["Palace on the Sea"] +
                            world.palace_keys["Three-Eye Rock Palace"] + world.palace_keys["Great Palace"])

    filler_location_count = len(world.multiworld.get_unfilled_locations(world.player)) - len(pool) - pre_filled_items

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


def get_pre_fill_items(world) -> list[Z2Item]:
    pre_fill_items = (world.parapa_key_pool + world.midoro_key_pool + world.island_key_pool + world.maze_key_pool +
                      world.ocean_key_pool + world.hidden_key_pool)
    return pre_fill_items


def pre_fill(world) -> None:
    if world.options.key_locations == KeyLocations.option_shuffled:
        shuffle_palace_keys(world)


def fill_slot_data(world) -> typing.Dict[str, typing.Any]:
    return {
        "sage_containers": world.container_requirements,
        "add_boss_keys": world.options.add_boss_keys.value,
        "palace_crystals": world.options.great_palace_crystals.value,
        "cross_logic": world.options.cross_logic.value,
        "candle_logic": world.options.candle_logic.value,
        "shuffle_quest_items": world.options.shuffle_quest_items.value,
        "link_crystals": world.options.dark_link_crystals.value,
        "better_boots": world.options.better_boots.value,
        "move_devil": world.options.move_river_devil.value,
        "remove_early_boulder": world.options.remove_early_boulder.value,
        "mountain_shortcut": world.options.death_mountain_shortcut.value,
        "fast_palace": world.options.faster_great_palace.value,
        "static_fairies": world.options.shuffle_static_fairies.value,
        "items_as_fairy": world.options.get_items_as_fairy.value,
        "hidden_bottles": world.options.shuffle_hidden_bottles.value,
        "generator_apworld_version": world_version
    }


def write_spoiler_header(world, spoiler_handle: typing.TextIO) -> None:
    if world.options.sage_magic_requirements == SageRequirements.option_random_containers:
        spoiler_handle.write("\nMagic Container Requirements:")
        for town in world.container_requirements:
            spoiler_handle.write(f"""\n   {town}: {world.container_requirements[town]}""")
    spoiler_handle.write("\n")


def generate_output(world, output_directory: str) -> None:
    try:
        patch = Z2ProcPatch(player=world.player, player_name=world.multiworld.player_name[world.player])
        patch.write_file("z2_base.bsdiff4", pkgutil.get_data(__name__, "src/z2_base.bsdiff4"))
        patch_rom(world, patch)

        world.rom_name = patch.name

        patch.write(os.path.join(output_directory,
                                 f"{world.multiworld.get_out_file_name_base(world.player)}{patch.patch_file_ending}"))
    except Exception:
        raise
    finally:
        world.rom_name_available_event.set()  # make sure threading continues and errors are collected


def modify_multidata(world, multidata: dict) -> None:
    # wait for self.rom_name to be available.
    world.rom_name_available_event.wait()
    rom_name = getattr(world, "rom_name", None)
    if rom_name:
        multidata["connect_names"][world.rom_name] = multidata["connect_names"][world.player_name]
