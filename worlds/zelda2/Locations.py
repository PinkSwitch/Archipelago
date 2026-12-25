from typing import TYPE_CHECKING, Optional, NamedTuple, List

if TYPE_CHECKING:
    from . import Z2World


class LocationData(NamedTuple):
    region: str
    name: str
    is_event: Optional[bool] = False


def get_locations(world: "Z2World") -> List[LocationData]:
    location_table: List[LocationData] = [
        LocationData("Western Hyrule - Northern", "West Hyrule: Northern Forest"),
        LocationData("Western Hyrule - Northern", "West Hyrule: North Castle Cave"),
        LocationData("Western Hyrule - Northern", "West Hyrule: Northern Desert Cave"),
        LocationData("Western Hyrule - Northeast Coast", "West Hyrule: Tantari Coast"),
        LocationData("Western Hyrule - Central", "West Hyrule: Open Cave Near Rauru"),
        LocationData("Western Hyrule - Central", "West Hyrule: Swamp Boulda Cave"),
        LocationData("Western Hyrule - Central", "West Hyrule: Saria Forest"),
        LocationData("Western Hyrule - Central", "West Hyrule: Rauru Boulder Cave"),
        LocationData("Western Hyrule - Central", "West Hyrule: Midoro Swamp Item Near Palace"),
        LocationData("Western Hyrule - Central", "West Hyrule: Western Swamp"),
        LocationData("Western Hyrule - Central", "West Hyrule: Midoro Swamp Road"),
        LocationData("Western Hyrule - Southeast Coast", "West Hyrule: Southern Coast"),
        LocationData("Western Hyrule - Southeast Coast", "West Hyrule: Near King's Tomb"),

        LocationData("Eastern Hyrule - Central", "East Hyrule: Coastal Forest"),
        LocationData("Eastern Hyrule - Central", "East Hyrule: Central Cave"),
        LocationData("Eastern Hyrule - Central", "East Hyrule: Near Nabooru"),
        LocationData("Eastern Hyrule - Central", "East Hyrule: Eastern Peninsula"),
        LocationData("Eastern Hyrule - Central", "East Hyrule: Ocean Item"),
        LocationData("Eastern Hyrule - Northern", "East Hyrule: Northeastern Coast"),

        LocationData("Eastern Hyrule - Southern", "East Hyrule: Swamp Item"),
        LocationData("Eastern Hyrule - Southern", "East Hyrule: Swamp Cave"),
        LocationData("Eastern Hyrule - Southern", "East Hyrule: Lakeside Forest"),
        LocationData("Eastern Hyrule - Southern", "East Hyrule: Southern Coast"),
        LocationData("Eastern Hyrule - Death Valley Entrance", "East Hyrule: Death Valley Entrance"),
        LocationData("Eastern Hyrule - Death Valley", "East Hyrule: Death Valley Midway"),

        LocationData("Death Mountain", "Death Mountain: Platform Cave"),
        LocationData("Death Mountain", "Death Mountain: Stairway Cave"),
        LocationData("Death Mountain", "Death Mountain: Dead End"),
        LocationData("Death Mountain", "Death Mountain: Final Treasure"),
        LocationData("Death Mountain", "Death Mountain: Boulder Pit"),

        LocationData("Maze Island", "Maze Island: Right Pit"),
        LocationData("Maze Island", "Maze Island: Left Pit"),
        LocationData("Maze Island", "Maze Island: Center Path"),

        LocationData("Rauro Town", "Town of Rauru: Wise Man"),
        LocationData("Ruto Town", "Town of Ruto: Wise Man"),
        LocationData("Saria Town", "Town of Saria: Wise Man"),
        LocationData("Saria Town", "Town of Saria: Wise Man"),
        LocationData("Mido Town", "Town of Mido: Wise Man"),
        LocationData("Mido Town", "Town of Mido: Sword Technician"),

        LocationData("Nabooru Town", "Town of Nabooru: Wise Man"),
        LocationData("Darunia Town", "Town of Darunia: Wise Man"),
        LocationData("Darunia Town", "Town of Darunia: Sword Technician"),
        LocationData("Kasuto Town", "Town of Kasuto: Wise Man"),
        LocationData("New Kasuto Town", "Town of New Kasuto: Wise Man"),
        LocationData("New Kasuto Town", "Town of New Kasuto: Outskirts Shrine"),
        LocationData("New Kasuto Town", "Town of New Kasuto: Magic Lady's House"),
    ]

    return location_table
