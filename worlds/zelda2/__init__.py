import settings
import typing
import threading
from BaseClasses import Tutorial, MultiWorld
from worlds.AutoWorld import World, WebWorld
from .Options import Z2Options, z2_option_groups
from .Items import item_table, get_item_names_per_category
from .static_location_data import get_location_groups, location_data_table
from .generator_main import (generate_early, create_regions, create_item, create_items, get_filler_item_name,
                             set_rules, pre_fill, get_pre_fill_items, fill_slot_data, write_spoiler_header,
                             modify_multidata, generate_output)


class Z2Web(WebWorld):
    theme = "grass"

    setup_en = Tutorial(
        "Multiworld Setup Guide",
        "A guide to setting up the Zelda II randomizer"
        "and connecting to an Archipelago server.",
        "English",
        "setup_en.md",
        "setup/en",
        ["Pink Switch"]
    )

    option_groups = z2_option_groups
    tutorials = [setup_en]


class Z2Settings(settings.Group):
    class RomFile(settings.UserFilePath):
        """File name of the Zelda II: The Adventure of Link US ROM file."""
        description = "Zelda II: The Adventure of Link ROM File"
        copy_to = "ZeldaIIAdventureOfLink.nes"
        md5 = "755F9086B0567243B3CE25CC8A6DFD17"

    rom_file: RomFile = RomFile(RomFile.copy_to)


class Z2World(World):
    """Princess Zelda has fallen into a deep sleep. Link must journey across the land while being hunted
       by Ganon's minions and seek out 6 Palaces in order to find the Triforce of Courage and revive her."""
    game = "Zelda II: The Adventure of Link"
    option_definitions = Z2Options
    data_version = 1
    origin_region_name = "Western Hyrule - Northern"

    item_name_to_id = {item: item_table[item].code for item in item_table}

    location_name_to_id = {}
    for location in location_data_table:
        location_name_to_id[location] = location_data_table[location].flag

    item_name_groups = get_item_names_per_category()
    web = Z2Web()
    settings: typing.ClassVar[Z2Settings]
    # topology_present = True
    ut_can_gen_without_yaml = True

    location_name_groups = get_location_groups()
    options_dataclass = Z2Options
    options: Z2Options
    generate_early = generate_early
    create_regions = create_regions
    create_items = create_items
    create_item = create_item
    set_rules = set_rules
    pre_fill = pre_fill
    get_pre_fill_items = get_pre_fill_items
    fill_slot_data = fill_slot_data
    modify_multidata = modify_multidata
    generate_output = generate_output
    get_filler_item_name = get_filler_item_name
    # connect_entrances = connect_entrances
    write_spoiler_header = write_spoiler_header

    def __init__(self, multiworld: MultiWorld, player: int):
        self.rom_name_available_event = threading.Event()
        super().__init__(multiworld, player)

        self.location_cache = []
        self.is_ut_gen = False
        self.parapa_locations = []
        self.midoro_locations = []
        self.island_locations = []
        self.maze_locations = []
        self.ocean_locations = []
        self.three_eye_locations = []
        self.great_locations = []
        self.palace_keys = {
            "Parapa Palace": 4,
            "Midoro Palace": 5,
            "Island Palace": 5,
            "Maze Palace": 7,
            "Palace on the Sea": 6,
            "Three-Eye Rock Palace": 2,
            "Great Palace": 1
        }

        self.container_requirements = {
            "Rauru": 0,
            "Ruto": 0,
            "Saria": 0,
            "Mido": 0,
            "Nabooru": 1,
            "Darunia": 2,
            "Kasuto": 4,
            "New Kasuto": 3
        }

        self.palace_tilesets = {
            "Parapa": "Parapa",
            "Midoro": "Midoro",
            "Island": "Island",
            "Maze": "Maze",
            "Ocean": "Ocean",
            "Hidden": "Hidden"
        }