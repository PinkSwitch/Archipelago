zimport typing
import settings
import threading

from BaseClasses import Tutorial, MultiWorld
from worlds.AutoWorld import World, WebWorld

from .Items import item_table, get_item_names_per_category
from .static_location_data import location_ids, get_location_groups
from .Options import OoEOptions, ooe_option_groups
from .Client import OoEClient
from .generator_main import (generate_early, create_regions, create_items, create_item, get_filler_item_name, set_rules,
                             fill_slot_data, modify_multidata, generate_output, write_spoiler_header, connect_entrances)
from .modules.brown_chest_shuffler import chest_armor_table


class OoEWeb(WebWorld):
    theme = "ocean"

    setup_en = Tutorial(
        "Multiworld Setup Guide",
        "A guide to setting up the Order of Ecclesia randomizer"
        "and connecting to an Archipelago server.",
        "English",
        "setup_en.md",
        "setup/en",
        ["Pink Switch"]
    )

    option_groups = ooe_option_groups
    tutorials = [setup_en]


class OoESettings(settings.Group):
    class RomFile(settings.UserFilePath):
        """File name of the Castlevania: Order of Ecclesia US ROM file."""
        description = "Order of Ecclesia ROM File"
        copy_to = "CASTLEVANIA3_YR9EA4_00.nds"
        md5 = "e13bdcf706989486df939556eeb42ece"

    rom_file: RomFile = RomFile(RomFile.copy_to)


class OoEWorld(World):
    """In the wake of the Belmont clan disappearing from history,
       the Order of Ecclesia was formed to combat Dracula should he arise again.
       Bearing the glyph of Dominus, will Shanoa be able to defeat him?"""
    game = "Castlevania: Order of Ecclesia"
    option_definitions = OoEOptions
    data_version = 1
    origin_region_name = "Game Start"

    item_name_to_id = {item: item_table[item].code for item in item_table}
    location_name_to_id = location_ids
    item_name_groups = get_item_names_per_category()
    web = OoEWeb()
    settings: typing.ClassVar[OoESettings]
    # topology_present = True
    ut_can_gen_without_yaml = True

    location_name_groups = get_location_groups()
    options_dataclass = OoEOptions
    options: OoEOptions
    generate_early = generate_early
    create_items = create_items
    create_item = create_item
    create_regions = create_regions
    fill_slot_data = fill_slot_data
    modify_multidata = modify_multidata
    generate_output = generate_output
    get_filler_item_name = get_filler_item_name
    set_rules = set_rules
    connect_entrances = connect_entrances
    write_spoiler_header = write_spoiler_header

    def __init__(self, multiworld: MultiWorld, player: int):
        self.rom_name_available_event = threading.Event()
        super().__init__(multiworld, player)

        self.location_cache = []
        self.has_tried_master_ring = False
        self.has_tried_queen_of_hearts = False
        self.has_tried_vipcard = False
        self.has_generated_output = False
        self.starting_glyph = None
        self.starting_area = None
        self.glyph_attributes = {}
        self.can_kill_tin_man = []
        self.generator_logic_glyphs = []
        self.logical_regular_glyphs = set()
        self.connected_doors = {}
        self.logical_filler = set()
        self.active_quests = set()  # Quests that the player has specifically chosen to be active Locations.
        self.important_quests = set()  # Quests that logically need to be completable, selected or not.
        self.excluded_quests = set()  # Quests that the player chose, but then excluded.
        self.quest_items = []
        self.enemy_properties = {}  # Enemy Weaknesses/resistances

        self.glyph_filler_table = [
            "Torpor"]

        self.armor_table = [
            "Casual Clothes",
            "Military Wear",
            "Rubber Suit",
            "Leather Cuirass",
            "Copper Plate",
            "Iron Plate",
            "Silver Plate",
            "Mirror Cuirass",
            "Barbarian Belt",
            "Crimson Mail",
            "Cotton Dress",
            "Silk Dress",
            "Sequined Dress",
            "Empire Dress",
            "Corset Dress",
            "Eye for Decay",
            "L. Eye of God",
            "R. Eye of Devil",
            "Garbo Hat",
            "Treasure Hat",
            "Dowsing Hat",
            "Traveler's Hat",
            "Babushka",
            "Crochet",
            "Barbarian Helm",
            "Stephanie",
            "Sword Helm",
            "Rapier Helm",
            "Lance Helm",
            "Hammer Helm",
            "Arrow Helm",
            "Sickle Helm",
            "Knife Helm",
            "Shield Helm",
            "Winged Boots",
            "Combo Boots",
            "Sabrina Shoes",
            "Cossack Boots",
            "Baggy Boots",
            "Battle Boots",
            "Ghillie Boots",
            "Cavalier Boots",
            "Iron Leggings",
            "Barbarian Shoes",
            "Crimson Greaves"

        ]

        self.good_armor_table = [
            "Gold Plate",
            "Platinum Plate",
            "Knight Cuirass",
            "Minerva Mail",
            "Party Dress",
            "Wedding Dress",
            "Robe Decollete",
            "Ribbon",
            "Knight Helm",
            "Minerva Mask",
            "Ruby Pins",
            "Sapphire Pins",
            "Emerald Pins",
            "Diamond Pins",
            "Onyx Pins",
            "Royal Crown",
            "Silver Leggings",
            "Gold Leggings",
            "Plat Leggings",
            "Knight Leggings",
            "Minerva Greaves"
        ]

        self.accessory_table = [
            "Protect Ring",
            "Resist Ring",
            "Archer Ring",
            "Blow Ring",
            "Wind Ring",
            "Ruby Ring",
            "Sapphire Ring",
            "Emerald Ring",
            "Diamond Ring",
            "Onyx Ring",
            "Heart Earrings",
            "Gold Ring",
            "Miser Ring",
            "Lucky Clover",
            "Thief Ring"]

        self.chest_filler_accessories = self.accessory_table.copy()

        self.filler_chest_amror = chest_armor_table.copy()

        self.filler_chest_good_armor = self.good_armor_table.copy()

        self.glyph_pool = [
            "Confodere",
            "Vol Confodere",
            "Melio Confodere",
            "Secare",
            "Vol Secare",
            "Melio Secare",
            "Hasta",
            "Vol Hasta",
            "Melio Hasta",
            "Macir",
            "Vol Macir",
            "Melio Macir",
            "Arcus",
            "Vol Arcus",
            "Melio Arcus",
            "Ascia",
            "Vol Ascia",
            "Melio Ascia",
            "Falcis",
            "Vol Falcis",
            "Melio Falcis",
            "Culter",
            "Vol Culter",
            "Melio Culter",
            "Scutum",
            "Vol Scutum",
            "Melio Scutum",
            "Cubus",
            "Lapiste",
            "Pneuma",
            "Ignis",
            "Vol Ignis",
            "Grando",
            "Vol Grando",
            "Fulgur",
            "Vol Fulgur",
            "Luminatio",
            "Vol Luminatio",
            "Umbra",
            "Vol Umbra",
            "Morbus",
            "Nitesco",
            "Acerbatus",
            "Globus",
            "Vis Fio",
            "Fortis Fio",
            "Sapiens Fio",
            "Fides Fio",
            "Felicem Fio",
            "Inire Pecunia",
            "Arma Felix",
            "Arma Chiroptera",
            "Refectio",
            "Fidelis Caries",
            "Fidelis Alate",
            "Fidelis Polkir",
            "Fidelis Noctua",
            "Fidelis Medusa",
            "Fidelis Aranea",
            "Fidelis Mortus"
        ]
