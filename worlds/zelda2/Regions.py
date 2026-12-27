from BaseClasses import Location, Region
from typing import TYPE_CHECKING
from .Options import RemoveEarlyBoulder
from rule_builder.rules import HasAll, HasAny, Has, CanReachLocation, HasGroupUnique, OptionFilter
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

        region.locations.append(Z2Location(world.player, location.name, location_id, region))


def connect_regions(world):
    from .Rules import long_caves, can_jump
    world.get_region("Western Hyrule - Northern").add_exits({"Western Hyrule - Northeast Coast", "Western Hyrule - Central", "Rauru Town", "Ruto Town"}, {
        "Western Hyrule - Central": Has("Hammer", options=[OptionFilter(RemoveEarlyBoulder, False)], filtered_resolution=True) |
                                    (long_caves & can_jump)})