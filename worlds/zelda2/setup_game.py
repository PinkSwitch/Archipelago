from .Options import SageRequirements, KeyLocations
from .generator_main import set_classifications


def setup_game(world):
    if world.options.early_candle:
        world.multiworld.local_early_items[world.player]["Candle"] = 1

    if not world.is_ut_gen:
        if world.options.sage_magic_requirements == SageRequirements.option_none:
            #  Zero out the container requirements for the 4 eastern towns
            world.container_requirements["Nabooru"] = 0
            world.container_requirements["Darunia"] = 0
            world.container_requirements["Kasuto"] = 0
            world.container_requirements["New Kasuto"] = 0
        elif world.options.sage_magic_requirements == SageRequirements.option_random_containers:
            for town in world.container_requirements:
                #  Roll a random amount of 0-4 containers per town
                world.container_requirements[town] = world.random.randint(0, 4)

    if world.options.key_locations == KeyLocations.option_normal:
        #  There are not enough Keys here in vanilla, so we have to force it to be disabled
        world.options.remove_magical_key.value = False

    if world.options.remove_magical_key:
        #  If Magical Key is off, generate 8 Three-Eye keys
        world.palace_keys["Three-Eye Rock Palace"] = 6

    if world.options.add_boss_keys:
        for dungeon in world.palace_keys:
            #  Subtract 1 key from the Key Counts since the Boss Key replaces it.
            world.palace_keys[dungeon] = max(0, world.palace_keys[dungeon] - 1)

    world.parapa_key_pool = [world.create_item("Small Key (Parapa Palace)")] * world.palace_keys["Parapa Palace"]
    world.midoro_key_pool = [world.create_item("Small Key (Midoro Palace)")] * world.palace_keys["Midoro Palace"]
    world.island_key_pool = [world.create_item("Small Key (Island Palace)")] * world.palace_keys["Island Palace"]
    world.maze_key_pool = [world.create_item("Small Key (Maze Palace)")] * world.palace_keys["Maze Palace"]
    world.ocean_key_pool = [world.create_item("Small Key (Palace on the Sea)")] * world.palace_keys["Palace on the Sea"]
    world.hidden_key_pool = [world.create_item("Small Key (Three-Eye Rock Palace)")] * world.palace_keys["Three-Eye Rock Palace"]
    world.great_key_pool = [world.create_item("Small Key (Great Palace)")] * world.palace_keys["Great Palace"]


def place_locked(world, location, item, as_event=False) -> None:
    #  Locked Location helper mainly to truncate long locked location lines
    # Loc name, item name, and whether to make it as an Event or not
    world.get_location(location).place_locked_item(set_classifications(world, item, as_event))


def place_static_items(world) -> None:
    from .Options import SpellLocations

    if not world.options.shuffle_quest_items:
        place_locked(world, "West Hyrule: Item from Bagu", "Bagu's Letter", True)
        place_locked(world, "Town of Saria: Item Under Table", "Mirror", True)
        place_locked(world, "Town of Nabooru: Fountain", "Water", True)

    spell_locations = ["Town of Rauru: Wise Man", "Town of Ruto: Wise Man", "Town of Saria: Wise Man",
                       "Town of Mido: Wise Man", "Town of Nabooru: Wise Man", "Town of Darunia: Wise Man",
                       "Town of New Kasuto: Wise Man", "Town of Kasuto: Wise Man"]

    if world.options.spell_locations == SpellLocations.option_shuffled:
        world.random.shuffle(spell_locations)

    if world.options.spell_locations != SpellLocations.option_anywhere:
        place_locked(world, spell_locations[0], "Shield Spell")
        place_locked(world, spell_locations[2], "Life Spell")
        place_locked(world, spell_locations[4], "Fire Spell")
        place_locked(world, spell_locations[5], "Reflect Spell")
        place_locked(world, spell_locations[6], "Spell Spell")
        place_locked(world, spell_locations[7], "Thunder Spell")

        if world.options.progressive_jump:
            place_locked(world, spell_locations[1], "Progressive Jump Spell")
            place_locked(world, spell_locations[3], "Progressive Jump Spell")
        else:
            place_locked(world, spell_locations[1], "Jump Spell")
            place_locked(world, spell_locations[3], "Fairy Spell")

    if world.options.key_locations == KeyLocations.option_normal:
        place_locked(world, "Parapa Palace: Stalfos Alcove", "Small Key (Parapa Palace)")
        place_locked(world, "Parapa Palace: Near Knuckle Statue", "Small Key (Parapa Palace)")
        place_locked(world, "Parapa Palace: Stairwell Item", "Small Key (Parapa Palace)")

        place_locked(world, "Midoro Palace: Twin Guma Room", "Small Key (Midoro Palace)")
        place_locked(world, "Midoro Palace: Stalfos Alcove", "Small Key (Midoro Palace)")
        place_locked(world, "Midoro Palace: Lava Blocks", "Small Key (Midoro Palace)")
        place_locked(world, "Midoro Palace: Knuckle Statue", "Small Key (Midoro Palace)")

        place_locked(world, "Island Palace: Left Buried Item", "Small Key (Island Palace)")
        place_locked(world, "Island Palace: Outdoors", "Small Key (Island Palace)")
        place_locked(world, "Island Palace: Block Mountain Far", "Small Key (Island Palace)")
        place_locked(world, "Island Palace: Lava Pits Central", "Small Key (Island Palace)")

        place_locked(world, "Maze Palace: Upper Block Mountain Left Hole", "Small Key (Maze Palace)")
        place_locked(world, "Maze Palace: Enclosed Alcove", "Small Key (Maze Palace)")
        place_locked(world, "Maze Palace: Upper Flame Chamber", "Small Key (Maze Palace)")
        place_locked(world, "Maze Palace: Lower Flame Chamber", "Small Key (Maze Palace)")
        place_locked(world, "Maze Palace: Unicorn Head Flame Chamber", "Small Key (Maze Palace)")
        place_locked(world, "Maze Palace: Basement Blocks", "Small Key (Maze Palace)")

        place_locked(world, "Palace on the Sea: Entrance Ledge", "Small Key (Palace on the Sea)")
        place_locked(world, "Palace on the Sea: Crumbling Blocks Ledge", "Small Key (Palace on the Sea)")
        place_locked(world, "Palace on the Sea: Past Triple Stalfos", "Small Key (Palace on the Sea)")
        place_locked(world, "Palace on the Sea: Blue Knuckle Alcove", "Small Key (Palace on the Sea)")
        place_locked(world, "Palace on the Sea: Knuckle Ledge", "Small Key (Palace on the Sea)")

        place_locked(world, "Three-Eye Rock Palace: Upper Rebonack Drop", "Small Key (Three-Eye Rock Palace)")
        place_locked(world, "Three-Eye Rock Palace: Lower Rebonack Drop", "Small Key (Three-Eye Rock Palace)")

        if not world.options.add_boss_keys:
            place_locked(world, "Parapa Palace: Horsehead Drop", "Small Key (Parapa Palace)")
            place_locked(world, "Midoro Palace: Helmethead Drop", "Small Key (Midoro Palace)")
            place_locked(world, "Island Palace: Rebonack Drop", "Small Key (Island Palace)")
            place_locked(world, "Maze Palace: Carock Drop", "Small Key (Maze Palace)")
            place_locked(world, "Palace on the Sea: Gooma Drop", "Small Key (Palace on the Sea)")
            place_locked(world, "Three-Eye Rock Palace: Barba Drop", "Small Key (Three-Eye Rock Palace)")
            place_locked(world, "Great Palace: Thunderbird Drop", "Small Key (Great Palace)")

    place_locked(world, "Parapa Palace: Crystal Shrine", "Crystal Set")
    place_locked(world, "Midoro Palace: Crystal Shrine", "Crystal Set")
    place_locked(world, "Island Palace: Crystal Shrine", "Crystal Set")
    place_locked(world, "Maze Palace: Crystal Shrine", "Crystal Set")
    place_locked(world, "Palace on the Sea: Crystal Shrine", "Crystal Set")
    place_locked(world, "Three-Eye Rock Palace: Crystal Shrine", "Crystal Set")

    place_locked(world, "Great Palace: Dark Link", "Triforce of Courage")
