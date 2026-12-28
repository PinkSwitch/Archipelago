from typing import TYPE_CHECKING, Optional, NamedTuple, List

if TYPE_CHECKING:
    from . import Z2World


class LocationData(NamedTuple):
    region: str
    name: str
    is_event: Optional[bool] = False


def get_locations(world: "Z2World") -> List[LocationData]:
    #  invert the option's bool to determine if these are real
    create_quest_items = not bool(world.options.shuffle_quest_items.value)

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
        LocationData("Western Hyrule - Central", "West Hyrule: Item from Bagu", create_quest_items),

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

        LocationData("Death Mountain - Main", "Death Mountain: Platform Cave"),
        LocationData("Death Mountain - Main", "Death Mountain: Stairway Cave"),
        LocationData("Death Mountain - Main", "Death Mountain: Dead End"),
        LocationData("Death Mountain - Main", "Death Mountain: Final Treasure"),
        LocationData("Death Mountain - Main", "Death Mountain: Boulder Pit"),

        LocationData("Maze Island", "Maze Island: Right Pit"),
        LocationData("Maze Island", "Maze Island: Left Pit"),
        LocationData("Maze Island", "Maze Island: Center Path"),

        LocationData("Rauru Town", "Town of Rauru: Wise Man"),
        LocationData("Ruto Town", "Town of Ruto: Wise Man"),
        LocationData("Saria Town", "Town of Saria: Wise Man"),
        LocationData("Saria Town", "Town of Saria: Item Under Table", create_quest_items),
        LocationData("Mido Town", "Town of Mido: Wise Man"),
        LocationData("Mido Town", "Town of Mido: Sword Technician"),

        LocationData("Nabooru Town", "Town of Nabooru: Wise Man"),
        LocationData("Nabooru Town", "Town of Nabooru: Fountain", create_quest_items),
        LocationData("Darunia Town", "Town of Darunia: Wise Man"),
        LocationData("Darunia Town", "Town of Darunia: Sword Technician"),
        LocationData("Kasuto Town", "Town of Kasuto: Wise Man"),
        LocationData("New Kasuto Town", "Town of New Kasuto: Wise Man"),
        LocationData("New Kasuto Town", "Town of New Kasuto: Outskirts Shrine"),
        LocationData("New Kasuto Town", "Town of New Kasuto: Magic Lady's House"),

        LocationData("Parapa Palace", "Parapa Palace: Stairwell Item"),
        LocationData("Parapa Palace", "Parapa Palace: Near Knuckle Statue"),
        LocationData("Parapa Palace", "Parapa Palace: Stalfos Alcove"),
        LocationData("Parapa Palace", "Parapa Palace: Crumbling Bridge"),
        LocationData("Parapa Palace", "Parapa Palace: Pedestal Item"),
        LocationData("Parapa Palace", "Parapa Palace: Horsehead Drop"),
        LocationData("Parapa Palace", "Parapa Palace: Crystal Shrine", True),

        LocationData("Midoro Palace", "Midoro Palace: Lava Blocks"),
        LocationData("Midoro Palace", "Midoro Palace: Falling Blocks Room"),
        LocationData("Midoro Palace", "Midoro Palace: Pedestal Item"),
        LocationData("Midoro Palace", "Midoro Palace: Stalfos Alcove"),
        LocationData("Midoro Palace", "Midoro Palace: Knuckle Statue"),
        LocationData("Midoro Palace", "Midoro Palace: Twin Guma Room"),
        LocationData("Midoro Palace", "Midoro Palace: Precarious Item"),
        LocationData("Midoro Palace", "Midoro Palace: Helmethead Drop"),
        LocationData("Midoro Palace", "Midoro Palace: Crystal Shrine", True),

        LocationData("Island Palace", "Island Palace: Right Buried Item"),
        LocationData("Island Palace", "Island Palace: Left Buried Item"),
        LocationData("Island Palace", "Island Palace: Block Mountain Far"),
        LocationData("Island Palace", "Island Palace: Outdoors"),
        LocationData("Island Palace", "Island Palace: Pedestal Item"),
        LocationData("Island Palace", "Island Palace: Lava Pits Central"),
        LocationData("Island Palace", "Island Palace: Knuckle Enclosure"),
        LocationData("Island Palace", "Island Palace: Basement Columns"),
        LocationData("Island Palace", "Island Palace: Rebonack Drop"),
        LocationData("Island Palace", "Island Palace: Crystal Shrine", True),

        LocationData("Maze Palace", "Maze Palace: Enclosed Alcove"),
        LocationData("Maze Palace", "Maze Palace: Upper Block Mountain Center Hole"),
        LocationData("Maze Palace", "Maze Palace: Upper Block Mountain Left Hole"),
        LocationData("Maze Palace", "Maze Palace: Stalfos Pit"),
        LocationData("Maze Palace", "Maze Palace: Unicorn Head Flame Chamber"),
        LocationData("Maze Palace", "Maze Palace: Upper Flame Chamber"),
        LocationData("Maze Palace", "Maze Palace: On Columns"),
        LocationData("Maze Palace", "Maze Palace: Pedestal Item"),
        LocationData("Maze Palace", "Maze Palace: Basement Blocks"),
        LocationData("Maze Palace", "Maze Palace: Lower Flame Chamber"),
        LocationData("Maze Palace", "Maze Palace: Carock Drop"),
        LocationData("Maze Palace", "Maze Palace: Crystal Shrine", True),

        LocationData("Palace on the Sea", "Palace on the Sea: Entrance Ledge"),
        LocationData("Palace on the Sea", "Palace on the Sea: Crumbling Bridge"),
        LocationData("Palace on the Sea", "Palace on the Sea: Gooma Drop"),
        LocationData("Palace on the Sea", "Palace on the Sea: Crumbling Blocks Ledge"),
        LocationData("Palace on the Sea", "Palace on the Sea: Above Elevator"),
        LocationData("Palace on the Sea", "Palace on the Sea: Knuckle Blocks"),
        LocationData("Palace on the Sea", "Palace on the Sea: Past Triple Stalfos"),
        LocationData("Palace on the Sea", "Palace on the Sea: Block Ledge"),
        LocationData("Palace on the Sea", "Palace on the Sea: Blue Knuckle Alcove"),
        LocationData("Palace on the Sea", "Palace on the Sea: Bubble Secluded Item"),
        LocationData("Palace on the Sea", "Palace on the Sea: Knuckle Ledge"),
        LocationData("Palace on the Sea", "Palace on the Sea: Pedestal Item"),
        LocationData("Palace on the Sea", "Palace on the Sea: Crystal Shrine", True),

        LocationData("Three-Eye Rock Palace", "Three-Eye Rock Palace: Block Mountain"),
        LocationData("Three-Eye Rock Palace", "Three-Eye Rock Palace: Bubble Block Ledge"),
        LocationData("Three-Eye Rock Palace", "Three-Eye Rock Palace: Knuckle Block Stairs"),
        LocationData("Three-Eye Rock Palace", "Three-Eye Rock Palace: Second Pit"),
        LocationData("Three-Eye Rock Palace", "Three-Eye Rock Palace: Pedestal Item"),
        LocationData("Three-Eye Rock Palace", "Three-Eye Rock Palace: Upper Rebonack Drop"),
        LocationData("Three-Eye Rock Palace", "Three-Eye Rock Palace: Invisible Pit Dead End"),
        LocationData("Three-Eye Rock Palace", "Three-Eye Rock Palace: Lower Rebonack Drop"),
        LocationData("Three-Eye Rock Palace", "Three-Eye Rock Palace: Fourth Pit"),
        LocationData("Three-Eye Rock Palace", "Three-Eye Rock Palace: Pre-Boss Pit"),
        LocationData("Three-Eye Rock Palace", "Three-Eye Rock Palace: Basement Blocks"),
        LocationData("Three-Eye Rock Palace", "Three-Eye Rock Palace: Barba Drop"),
        LocationData("Three-Eye Rock Palace", "Three-Eye Rock Palace: Crystal Shrine", True),

        LocationData("Great Palace", "Great Palace: Past Lava Pits"),
        LocationData("Great Palace", "Great Palace: Thunderbird Drop"),
        LocationData("Great Palace", "Great Palace: Dark Link", True)
    ]
    # -----------------------------------------
    # Static  Fairies
    if world.options.shuffle_static_fairies:
        location_table += [
            LocationData("Western Hyrule - Central", "West Hyrule: Forest Near Northwestern Cave Exit"),
            LocationData("Western Hyrule - Central", "West Hyrule: Isolated Beach Forest"),
            LocationData("Eastern Hyrule - Central", "East Hyrule: Forest Near Western Lake"),

            LocationData("Parapa Palace", "Parapa Palace: Center Elevator"),
            LocationData("Great Palace", "Great Palace: Lava Blocks"),
            LocationData("Great Palace", "Great Palace: Double Bubble Item"),
        ]

        if not world.options.faster_great_palace:
            #  Cut off if the shortcut is enabled
            location_table += [
                LocationData("Great Palace", "Great Palace: West Wing Elevator Secret #2"),
            ]
    # -------------------------------------
    # Hidden Bottles
    if world.options.shuffle_hidden_bottles:
        location_table += [
            LocationData("Parapa Palace", "Parapa Palace: Corridor Statue"),

            LocationData("Midoro Palace", "Midoro Palace: Entrance Statue"),
            LocationData("Midoro Palace", "Midoro Palace: Stairway Statue"),
            LocationData("Midoro Palace", "Midoro Palace: Block Stairs Hidden Item"),
            LocationData("Midoro Palace", "Midoro Palace: Item Room Statue"),

            LocationData("Island Palace", "Island Palace: Entrance Statue"),
            LocationData("Island Palace", "Island Palace: Block Mountain First Block"),
            LocationData("Island Palace", "Island Palace: Elevator Statues Left Statue"),

            LocationData("Maze Palace", "Maze Palace: Entrance Statue"),
            LocationData("Maze Palace", "Maze Palace: Unicorn Flame Chamber Center Block"),
            LocationData("Maze Palace", "Maze Palace: Upper Flame Chamber Center Block"),
            LocationData("Maze Palace", "Maze Palace: Basement Blocks First Block"),

            LocationData("Palace on the Sea", "Palace on the Sea: Orange Knuckle Stairway Statue"),
            LocationData("Palace on the Sea", "Palace on the Sea: Boss Elevator Central Wall Behind Statue"),
            LocationData("Palace on the Sea", "Palace on the Sea: Statue Near Teaser"),
            LocationData("Palace on the Sea", "Palace on the Sea: Below Triple Stalfos Fourth Block Line"),
            LocationData("Palace on the Sea", "Palace on the Sea: Dead End Alcove In Block"),
            LocationData("Palace on the Sea", "Palace on the Sea: Item Room Statue"),

            LocationData("Three-Eye Rock Palace", "Three-Eye Rock Palace: Entrance Statue"),
            LocationData("Three-Eye Rock Palace", "Three-Eye Rock Palace: Pits Statue"),
            LocationData("Three-Eye Rock Palace", "Three-Eye Rock Palace: Statue After Hidden Pit"),
            LocationData("Three-Eye Rock Palace", "Three-Eye Rock Palace: Basement Blocks Far Left"),
            LocationData("Three-Eye Rock Palace", "Three-Eye Rock Palace: Basement Bridge"),

            LocationData("Great Palace", "Great Palace: Final Drop Right Column"),
            LocationData("Great Palace", "Great Palace: Final Drop Left Column"),
        ]

        if not world.options.faster_great_palace:
            location_table += [
                LocationData("Great Palace", "Great Palace: Statues Hall Left Before Elevator"),
                LocationData("Great Palace", "Great Palace: West Wing Elevator Secret Statue"),
                LocationData("Great Palace", "Great Palace: East Wing Elevator Secret Statue"),
                LocationData("Great Palace", "Great Palace: Unicorn Hallway Statue"),
                LocationData("Great Palace", "Great Palace: Lower Left Elevator Before Pit Secret Statue"),
                LocationData("Great Palace", "Great Palace: Lower West Wing Right Block Pile"),
                LocationData("Great Palace", "Great Palace: Lower Elevator Secret Statue"),
                LocationData("Great Palace", "Great Palace: Double Crumble Corner"),
            ]

    return location_table
