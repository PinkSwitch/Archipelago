from typing import NamedTuple


class LocationInformation(NamedTuple):  # In-game information used to define each Location in the ROM.
    flag: int  # The location's flag/id number.
    rom_address: int  # Address this item gets written to
    use_ap_id: bool = False  # Whether this uses the game ID or not. game ID is 0 indexed instead of AP's 1-index

#  Flags are indexed with the "world types", room ID, and which page of the room they're in, so these will fluctuate


location_data_table = {
    "West Hyrule: Open Cave Near Rauru": LocationInformation(0x32, 0x00),
    "West Hyrule: Swamp Boulda Cave": LocationInformation(0x38, 0x00),
    "West Hyrule: Rauru Boulder Cave": LocationInformation(0x42, 0x00),
    "West Hyrule: Isolated Beach Forest": LocationInformation(0x54, 0x2C822),  # Sram 717A, should be obj EE
    "West Hyrule: Forest Near Northwestern Cave Exit": LocationInformation(0x56, 0x2C821),  # Sram id 7178, should be obj 6D
    "West Hyrule: Northern Desert Cave": LocationInformation(0x83, 0x00),
    "West Hyrule: Tantari Coast": LocationInformation(0x9D, 0x00),
    "West Hyrule: Northern Forest": LocationInformation(0xA9, 0x00),
    "West Hyrule: North Castle Cave": LocationInformation(0xB0, 0x00),
    "West Hyrule: Saria Forest": LocationInformation(0xBD, 0x00),
    "West Hyrule: Midoro Swamp Item Near Palace": LocationInformation(0xC9, 0x2C819),
    "West Hyrule: Western Swamp": LocationInformation(0xCA, 0x00),
    "West Hyrule: Midoro Swamp Road": LocationInformation(0xE0, 0x2C81A),
    "West Hyrule: Southern Coast": LocationInformation(0xE1, 0x00),
    "West Hyrule: Near King's Tomb": LocationInformation(0xE5, 0x00),

    "Death Mountain: Platform Cave": LocationInformation(0x122, 0x2C81B),
    "Death Mountain: Stairway Cave": LocationInformation(0x133, 0x2C81C),
    "Death Mountain: Dead End": LocationInformation(0x14D, 0x2C81D),
    "Death Mountain: Final Treasure": LocationInformation(0x150, 0x00),
    "Death Mountain: Boulder Pit": LocationInformation(0x16E, 0x00),

    "Maze Island: Right Pit": LocationInformation(0x190, 0x00),
    "Maze Island: Left Pit": LocationInformation(0x196, 0x00),
    "Maze Island: Center Path": LocationInformation(0x1CE, 0x2C81E),

    "East Hyrule: Ocean Item": LocationInformation(0x21A, 0x00),
    "East Hyrule: Central Cave": LocationInformation(0x22C, 0x00),
    "East Hyrule: Swamp Cave": LocationInformation(0x234, 0x00),
    "East Hyrule: Eastern Peninsula": LocationInformation(0x281, 0x00),
    "East Hyrule: Lakeside Forest": LocationInformation(0x2B5, 0x00),
    "East Hyrule: Southern Coast": LocationInformation(0x2BE, 0x00),
    "East Hyrule: Coastal Forest": LocationInformation(0x29D, 0x00),
    "East Hyrule: Forest Near Western Lake": LocationInformation(0x2B2, 0x2C823),  # 718C, change to 0x6F
    "East Hyrule: Swamp Item": LocationInformation(0x2C9, 0x00),
    "East Hyrule: Near Nabooru": LocationInformation(0x2E0, 0x2C81F),
    "East Hyrule: Northeastern Coast": LocationInformation(0x2E1, 0x00),
    "East Hyrule: Death Valley Entrance": LocationInformation(0x2FD, 0x2C820),
    "East Hyrule: Death Valley Midway": LocationInformation(0x2FE, 0x00),

    "Town of Nabooru: Fountain": LocationInformation(0x332, 0x2C864, True),
    "West Hyrule: Item from Bagu": LocationInformation(0x37A, 0x2C865, True),
    "Town of Saria: Item Under Table": LocationInformation(0x37F, 0x2C863, True),

    "Town of Ruto: Wise Man": LocationInformation(0x392, 0x2C85A, True),
    "Town of Rauru: Wise Man": LocationInformation(0x396, 0x2C859, True),
    "Town of Mido: Wise Man": LocationInformation(0x39A, 0x2C85C, True),
    "Town of Saria: Wise Man": LocationInformation(0x39E, 0x2C85B, True),
    "Town of Darunia: Wise Man": LocationInformation(0x3A2, 0x2C85E, True),
    "Town of Nabooru: Wise Man": LocationInformation(0x3A6, 0x2C85D, True),
    "Town of Kasuto: Wise Man": LocationInformation(0x3AA, 0x2C860, True),
    "Town of New Kasuto: Wise Man": LocationInformation(0x3AE, 0x2C85F, True),
    "Town of Darunia: Sword Technician": LocationInformation(0x3B2, 0x2C862, True),
    "Town of Mido: Sword Technician": LocationInformation(0x3B6, 0x2C861, True),
    "Town of New Kasuto: Outskirts Shrine": LocationInformation(0x3BA, 0x00),
    "Town of New Kasuto: Magic Lady's House": LocationInformation(0x3BE, 0x00),

    "Parapa Palace: Stairwell Item": LocationInformation(0x400, 0x00),
    "Parapa Palace: Near Knuckle Statue": LocationInformation(0x40C, 0x00),
    "Parapa Palace: Corridor Statue": LocationInformation(0x40D, 0x2C82A),
    "Parapa Palace: Stalfos Alcove": LocationInformation(0x40B, 0x00),
    "Parapa Palace: Center Elevator": LocationInformation(0x418, 0x2C829),
    "Parapa Palace: Crumbling Bridge": LocationInformation(0x422, 0x00),
    "Parapa Palace: Pedestal Item": LocationInformation(0x427, 0x00),
    "Parapa Palace: Horsehead Drop": LocationInformation(0x432, 0x2C810),

    "Midoro Palace: Stairway Statue": LocationInformation(0x439, 0x2C82C),
    "Midoro Palace: Entrance Statue": LocationInformation(0x43F, 0x2C82B),
    "Midoro Palace: Lava Blocks": LocationInformation(0x441, 0x00),
    "Midoro Palace: Falling Blocks Room": LocationInformation(0x452, 0x00),
    "Midoro Palace: Item Room Statue": LocationInformation(0x454, 0x2C833),
    "Midoro Palace: Pedestal Item": LocationInformation(0x457, 0x00),
    "Midoro Palace: Stalfos Alcove": LocationInformation(0x45B, 0x00),
    "Midoro Palace: Knuckle Statue": LocationInformation(0x474, 0x00),
    "Midoro Palace: Block Stairs Hidden Item": LocationInformation(0x478, 0x2C82D),
    "Midoro Palace: Twin Guma Room": LocationInformation(0x47C, 0x00),
    "Midoro Palace: Precarious Item": LocationInformation(0x487, 0x00),
    "Midoro Palace: Helmethead Drop": LocationInformation(0x48E, 0x2C811),

    "Palace on the Sea: Entrance Ledge": LocationInformation(0x491, 0x00),
    "Palace on the Sea: Crumbling Bridge": LocationInformation(0x49D, 0x00),
    "Palace on the Sea: Gooma Drop": LocationInformation(0x4A2, 0x2C814),
    "Palace on the Sea: Crumbling Blocks Ledge": LocationInformation(0x4AA, 0x00),
    "Palace on the Sea: Orange Knuckle Stairway Statue": LocationInformation(0x4AD, 0x2C82E),
    "Palace on the Sea: Above Elevator": LocationInformation(0x4B9, 0x00),
    "Palace on the Sea: Boss Elevator Central Wall Behind Statue": LocationInformation(0x4BD, 0x2C82F),
    "Palace on the Sea: Knuckle Blocks": LocationInformation(0x4BF, 0x00),
    "Palace on the Sea: Past Triple Stalfos": LocationInformation(0x4CC, 0x00),
    "Palace on the Sea: Statue Near Teaser": LocationInformation(0x4CD, 0x2C830),
    "Palace on the Sea: Block Ledge": LocationInformation(0x4D2, 0x00),
    "Palace on the Sea: Blue Knuckle Alcove": LocationInformation(0x4D7, 0x00),
    "Palace on the Sea: Bubble Secluded Item": LocationInformation(0x4DF, 0x00),
    "Palace on the Sea: Knuckle Ledge": LocationInformation(0x4DC, 0x00),
    "Palace on the Sea: Below Triple Stalfos Fourth Block Line": LocationInformation(0x4ED, 0x2C831),
    "Palace on the Sea: Dead End Alcove In Block": LocationInformation(0x4EA, 0x2C832),
    "Palace on the Sea: Item Room Statue": LocationInformation(0x4F0, 0x2C834),
    "Palace on the Sea: Pedestal Item": LocationInformation(0x4F3, 0x00),

    "Island Palace: Entrance Statue": LocationInformation(0x507, 0x2C839),
    "Island Palace: Right Buried Item": LocationInformation(0x515, 0x00),
    "Island Palace: Left Buried Item": LocationInformation(0x516, 0x00),
    "Island Palace: Block Mountain First Block": LocationInformation(0x518, 0x2C83B),
    "Island Palace: Block Mountain Far": LocationInformation(0x51A, 0x00),
    "Island Palace: Outdoors": LocationInformation(0x51D, 0x00),
    "Island Palace: Elevator Statues Left Statue": LocationInformation(0x522, 0x2C83C),
    "Island Palace: Pedestal Item": LocationInformation(0x528, 0x00),
    "Island Palace: Lava Pits Central": LocationInformation(0x52E, 0x00),
    "Island Palace: Knuckle Enclosure": LocationInformation(0x530, 0x00),
    "Island Palace: Basement Columns": LocationInformation(0x535, 0x00),
    "Island Palace: Rebonack Drop": LocationInformation(0x53E, 0x2C812),

    "Maze Palace: Entrance Statue": LocationInformation(0x53B, 0x2C83A),
    "Maze Palace: Enclosed Alcove": LocationInformation(0x540, 0x00),
    "Maze Palace: Upper Block Mountain Center Hole": LocationInformation(0x545, 0x00),
    "Maze Palace: Upper Block Mountain Left Hole": LocationInformation(0x546, 0x00),
    "Maze Palace: Stalfos Pit": LocationInformation(0x54A, 0x00),
    "Maze Palace: Unicorn Head Flame Chamber": LocationInformation(0x55C, 0x00),
    "Maze Palace: Unicorn Flame Chamber Center Block": LocationInformation(0x55D, 0x2C83D),
    "Maze Palace: Upper Flame Chamber": LocationInformation(0x560, 0x00),
    "Maze Palace: Upper Flame Chamber Center Block": LocationInformation(0x561, 0x2C83E),
    "Maze Palace: On Columns": LocationInformation(0x56D, 0x00),
    "Maze Palace: Pedestal Item": LocationInformation(0x578, 0x00),
    "Maze Palace: Basement Blocks First Block": LocationInformation(0x584, 0x2C83F),
    "Maze Palace: Basement Blocks": LocationInformation(0x586, 0x00),
    "Maze Palace: Lower Flame Chamber": LocationInformation(0x588, 0x00),
    "Maze Palace: Carock Drop": LocationInformation(0x576, 0x2C813),

    "Three-Eye Rock Palace: Block Mountain": LocationInformation(0x591, 0x00),
    "Three-Eye Rock Palace: Entrance Statue": LocationInformation(0x597, 0x2C840),
    "Three-Eye Rock Palace: Bubble Block Ledge": LocationInformation(0x59D, 0x00),
    "Three-Eye Rock Palace: Pits Statue": LocationInformation(0x5A6, 0x2C841),
    "Three-Eye Rock Palace: Statue After Hidden Pit": LocationInformation(0x5A9, 0x2C842),
    "Three-Eye Rock Palace: Knuckle Block Stairs": LocationInformation(0x5AE, 0x00),
    "Three-Eye Rock Palace: Second Pit": LocationInformation(0x5B3, 0x00),
    "Three-Eye Rock Palace: Pedestal Item": LocationInformation(0x5B4, 0x00),
    "Three-Eye Rock Palace: Upper Rebonack Drop": LocationInformation(0x5B6, 0x2C817),
    "Three-Eye Rock Palace: Invisible Pit Dead End": LocationInformation(0x5B8, 0x00),
    "Three-Eye Rock Palace: Lower Rebonack Drop": LocationInformation(0x5D2, 0x2C818),
    "Three-Eye Rock Palace: Fourth Pit": LocationInformation(0x5DB, 0x00),
    "Three-Eye Rock Palace: Pre-Boss Pit": LocationInformation(0x5DC, 0x00),
    "Three-Eye Rock Palace: Basement Blocks": LocationInformation(0x5E9, 0x00),
    "Three-Eye Rock Palace: Basement Blocks Far Left": LocationInformation(0x5EB, 0x2C843),
    "Three-Eye Rock Palace: Barba Drop": LocationInformation(0x5EE, 0x2C815),
    "Three-Eye Rock Palace: Basement Bridge": LocationInformation(0x5FC, 0x2C844),

    "Great Palace: Statues Hall Left Before Elevator": LocationInformation(0x62E, 0x2C84C),
    "Great Palace: West Wing Elevator Secret Statue": LocationInformation(0x642, 0x2C84E),
    "Great Palace: East Wing Elevator Secret Statue": LocationInformation(0x645, 0x2C84D),
    "Great Palace: Unicorn Hallway Statue": LocationInformation(0x658, 0x2C84F),
    "Great Palace: West Wing Elevator Secret #2": LocationInformation(0x666, 0x2C849),  # Sram 7071
    "Great Palace: Lower Left Elevator Before Pit Secret Statue": LocationInformation(0x682, 0x2C851),
    "Great Palace: Lower West Wing Right Block Pile": LocationInformation(0x688, 0x2C852),
    "Great Palace: Lower Elevator Secret Statue": LocationInformation(0x68E, 0x2C850),
    "Great Palace: Lava Blocks": LocationInformation(0x6AC, 0x2C84A),  # Sram 70EC
    "Great Palace: Past Lava Pits": LocationInformation(0x6A0, 0x00),
    "Great Palace: Double Crumble Corner": LocationInformation(0x6B7, 0x2C853),
    "Great Palace: Double Bubble Item": LocationInformation(0x6C8, 0x2C84B),  # Sram 711A
    "Great Palace: Thunderbird Drop": LocationInformation(0x6D2, 0x2C816),
    "Great Palace: Final Drop Right Column": LocationInformation(0x6D6, 0x2C854),
    "Great Palace: Final Drop Left Column": LocationInformation(0x6D7, 0x2C855),

}


def get_location_groups():
    location_groups = {
        "West Hyrule": set(),
        "East Hyrule": set(),
        "Death Mountain": set(),
        "Maze Island": set(),

        "Parapa Palace": set(),
        "Midoro Palace": set(),
        "Island Palace": set(),
        "Maze Palace": set(),
        "Palace on the Sea": set(),
        "Three-Eye Rock Palace": set(),
        "Great Palace": set(),

        "Town of Rauru": set(),
        "Town of Ruto": set(),
        "Town of Saria": set(),
        "Town of Mido": set(),

        "Town of Nabooru": set(),
        "Town of Darunia": set(),
        "Town of New Kasuto": set(),
        "Town of Kasuto": set(),
    }

    for location in location_data_table:
        group = location.split(":")[0]
        if group in location_groups:
            location_groups[group].add(location)

    return location_groups
