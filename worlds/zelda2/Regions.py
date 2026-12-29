from BaseClasses import Location, Region
from typing import TYPE_CHECKING
from .Options import (RemoveEarlyBoulder, BetterBoots, MoveDevil, CrossLogic, PalaceCrystals, DeathMountainShortcut,
                      KeyLocations)
from rule_builder.rules import Has, OptionFilter, False_
from rule_builder.field_resolvers import FromOption

if TYPE_CHECKING:
    from . import Z2World


class Z2Location(Location):
    game: str = "Zelda II: The Adventure of Link"


regions_list = ["Western Hyrule - Northern",
                "Western Hyrule - Northeast Coast",
                "Western Hyrule - Central",
                "Western Hyrule - Southeast Coast",

                "Death Mountain",
                "Death Mountain - Main",
                "Rauru Town",
                "Ruto Town",
                "Saria Town",
                "Mido Town",

                "Parapa Palace",
                "Midoro Palace",
                "Island Palace",

                "Eastern Hyrule - Central",
                "Eastern Hyrule - Northern",
                "Eastern Hyrule - Southern",
                "Eastern Hyrule - Hidden Forest",
                "Eastern Hyrule - Death Valley Entrance",
                "Eastern Hyrule - Death Valley",

                "Maze Island",
                "Nabooru Town",
                "Darunia Town",
                "Kasuto Town",
                "New Kasuto Town",

                "Maze Palace",
                "Palace on the Sea",
                "Three-Eye Rock Palace",
                "Great Palace"]


def init_areas(world: "Z2World") -> None:
    regions = []
    active_regions = regions_list.copy()
    for area in active_regions:
        regions.append(Region(area, world.player, world.multiworld))

    world.multiworld.regions += regions
    create_locations(world, active_regions)
    connect_regions(world)


def create_locations(world, active_regions):
    from .static_location_data import location_data_table
    from .Locations import get_locations

    all_locations = get_locations(world)

    for location in all_locations:
        if location.region not in active_regions:
            raise ValueError(f"Error: Region {location.region} is invalid for location {location.name}.")
        region = world.get_region(location.region)
        if location.is_event:
            location_id = None
        else:
            location_id = location_data_table[location.name].flag
        #  Build key pools
        built_location = Z2Location(world.player, location.name, location_id, region)
        if world.options.key_locations == KeyLocations.option_shuffled:
            key_pools = {"Parapa Palace": world.parapa_locations,
                         "Midoro Palace": world.midoro_locations,
                         "Island Palace": world.island_locations,
                         "Maze Palace": world.maze_locations,
                         "Palace on the Sea": world.ocean_locations,
                         "Three-Eye Rock Palace": world.three_eye_locations,
                         "Great Palace": world.great_locations}
            if "Palace" in location.region and location_id:
                dungeon = location.region.split(":")[0]
                key_pools[dungeon].append(built_location)

        region.locations.append(built_location)


def connect_regions(world):
    from .Rules import long_caves, can_jump, can_fly, short_caves
    world.get_region("Western Hyrule - Northern").add_exits({"Western Hyrule - Northeast Coast", "Western Hyrule - Central", "Rauru Town", "Ruto Town"}, {
        "Western Hyrule - Central": Has("Hammer", options=[OptionFilter(RemoveEarlyBoulder, False)], filtered_resolution=True) |
                                    (long_caves & can_jump)})

    world.get_region("Western Hyrule - Northeast Coast").add_exits({"Western Hyrule - Northern", "Parapa Palace"})

    world.get_region("Western Hyrule - Central").add_exits({"Western Hyrule - Northern", "Saria Town", "Western Hyrule - Southeast Coast", "Midoro Palace", "Death Mountain"}, {
        "Western Hyrule - Central": Has("Hammer", options=[OptionFilter(RemoveEarlyBoulder, False)], filtered_resolution=True) |
                                    (long_caves & can_jump),
        "Western Hyrule - Southeast Coast": Has("Boots", options=[OptionFilter(BetterBoots, True)], filtered_resolution=False) | Has("Hammer"),
        "Death Mountain": Has("Boots", options=[OptionFilter(BetterBoots, True)], filtered_resolution=False),
    })

    world.get_region("Saria Town").add_exits({"Death Mountain"}, {
        "Death Mountain": Has("Bagu's Letter") | can_fly
    })

    world.get_region("Death Mountain").add_exits({"Saria Town", "Death Mountain - Main", "Western Hyrule - Southeast Coast"}, {
        "Saria Town": Has("Bagu's Letter") | can_fly,
        "Death Mountain - Main": long_caves,
        "Western Hyrule - Southeast Coast": False_(options=[OptionFilter(DeathMountainShortcut, True)], filtered_resolution=True)
    })

    world.get_region("Death Mountain - Main").add_exits({"Death Mountain", "Western Hyrule - Southeast Coast"}, {
        "Death Mountain": long_caves
    })

    world.get_region("Western Hyrule - Southeast Coast").add_exits({"Death Mountain - Main", "Western Hyrule - Central", "Mido Town", "Island Palace", "Eastern Hyrule - Central"}, {
        "Death Mountain - Main": long_caves,
        "Western Hyrule: Central": Has("Boots", options=[OptionFilter(BetterBoots, True)], filtered_resolution=False) | Has("Hammer"),
        "Eastern Hyrule - Central": Has("Raft"),
        "Island Palace": long_caves & can_fly

    })

    world.get_region("Eastern Hyrule - Central").add_exits({"Western Hyrule - Southeast Coast", "Eastern Hyrule - Northern", "Palace on the Sea", "Eastern Hyrule - Southern", "Nabooru Town"}, {
        "Western Hyrule - Southeast Coast": Has("Raft"),
        "Eastern Hyrule - Northern": Has("Boots") | short_caves,
        "Palace on the Sea": Has("Boots"),
        "Eastern Hyrule - Southern": Has("Flute") | Has("Boots", options=[OptionFilter(MoveDevil, True)], filtered_resolution=False)
    })

    world.get_region("Eastern Hyrule - Northern").add_exits({"Eastern Hyrule - Central", "Maze Island", "Darunia Town"}, {
        "Eastern Hyrule - Central": Has("Boots") | short_caves
    })

    world.get_region("Maze Island").add_exits({"Eastern Hyrule - Northern", "Maze Palace"})

    world.get_region("Eastern Hyrule - Southern").add_exits({"Eastern Hyrule - Central", "Eastern Hyrule - Hidden Forest", "Kasuto Town", "Eastern Hyrule - Death Valley Entrance", "Three-Eye Rock Palace"}, {
        "Eastern Hyrule - Central": Has("Flute") | Has("Boots", options=[OptionFilter(MoveDevil, True)], filtered_resolution=False),
        "Eastern Hyrule - Hidden Forest": long_caves,
        "Eastern Hyrule - Death Valley Entrance": short_caves & Has("Cross", options=[OptionFilter(CrossLogic, True)], filtered_resolution=True),
        "Three-Eye Rock Palace": Has("Flute")
    })

    world.get_region("Eastern Hyrule - Hidden Forest").add_exits({"Eastern Hyrule - Southern", "New Kasuto Town"}, {
        "Eastern Hyrule - Southern": long_caves,
        "New Kasuto Town": Has("Hammer")
    })

    world.get_region("Eastern Hyrule - Death Valley Entrance").add_exits({"Eastern Hyrule - Death Valley", "Eastern Hyrule - Southern"}, {
        "Eastern Hyrule - Southern": short_caves & Has("Cross", options=[OptionFilter(CrossLogic, True)], filtered_resolution=True),
        "Eastern Hyrule - Death Valley": long_caves
    })

    world.get_region("Eastern Hyrule - Death Valley").add_exits({"Eastern Hyrule - Death Valley Entrance", "Great Palace"}, {
        "Eastern Hyrule - Death Valley Entrance": long_caves,
        "Great Palace": Has("Crystal Set", count=FromOption(PalaceCrystals))
    })