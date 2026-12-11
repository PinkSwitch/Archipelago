from Options import OptionError
from .Options import StartingGlyph, RandomizeVillagers, StartingArea, ShuffleCerberus
from .game_data import base_glyphs, starting_glyph_pool, valid_starting_glyphs, melee_glyphs
from .generator_main import create_progress_event
from .modules.glyph_properties import set_glyph_attributes
from .modules.glyph_shuffle import shuffle_glyphs
from .modules.enemy_randomizer import randomize_enemy_weaknesses


def setup_game(world) -> None:
    from .modules.quest_data import setup_quests
    world.options.logic_tricks.value = {key.title() for key in world.options.logic_tricks.value}

    if not world.starting_glyph:
        if world.options.starting_glyph == StartingGlyph.option_random_base:
            world.starting_glyph = world.random.choice(base_glyphs)  # Pick a random base-level glyph
        elif world.options.starting_glyph == StartingGlyph.option_random_any:
            world.starting_glyph = world.random.choice(starting_glyph_pool)  # Pick any random valid glyph
        elif world.options.starting_glyph == StartingGlyph.option_random_melee:
            world.starting_glyph = world.random.choice(melee_glyphs)
        else:
            glyph = world.options.starting_glyph.value.title()
            if glyph not in valid_starting_glyphs:  # if it's not valid, error out
                raise OptionError(f"Option Error for Player {world.player_name}. Attempted to set invalid Starting Glyph '{glyph}'.")
            else:
                world.starting_glyph = glyph  # If valid custom glyph is found, use it as the starting glyph
    world.multiworld.push_precollected(create_progress_event(world, world.starting_glyph))  # Collect the starting glyph as an Event item.

    if world.options.start_with_lizard_tail:
        world.multiworld.push_precollected(create_progress_event(world, "Lizard Tail"))

    if world.options.start_with_glyph_sleeve:
        world.multiworld.push_precollected(create_progress_event(world, "Glyph Sleeve"))

    if world.options.start_with_glyph_union:
        world.multiworld.push_precollected(create_progress_event(world, "Glyph Union"))

    for villager in world.options.starting_villagers:
        world.multiworld.push_precollected(create_progress_event(world, villager))

    if world.options.starting_area != StartingArea.option_none:
        world.starting_area = world.options.starting_area.current_key.replace("_", " ").title()
        if world.starting_area == "Giants Dwelling":
            world.starting_area = "Giant's Dwelling"  # Fix that for logic
        world.multiworld.push_precollected(create_progress_event(world, f"Map: {world.starting_area}"))

    if world.options.open_castle:
        world.multiworld.push_precollected(create_progress_event(world, "Castle Access"))

    randomize_enemy_weaknesses(world)
    set_glyph_attributes(world)
    shuffle_glyphs(world)
    setup_quests(world)


def place_static_items(world) -> None:
    from .modules.drop_shuffle import get_drop_item
    from .modules.quest_data import quest_data
    from .generator_main import set_classifications
    from .static_location_data import get_location_groups

    if world.options.open_castle:
        barlowe_item = "Barlowe Defeated"
    else:
        barlowe_item = "Castle Access"

    world.get_location("Final Approach: Dracula").place_locked_item(world.create_item("Dracula Defeated"))
    world.get_location("Ecclesia: Barlowe Fight").place_locked_item(world.create_item(barlowe_item))

    if not world.options.shuffle_dominus:  # If the player turned this off, place these vanilla
        world.get_location("Minera Prison Island: Albus 1").place_locked_item(world.create_item("Dominus Hatred"))
        world.get_location("Giant's Dwelling: Albus 2").place_locked_item(world.create_item("Dominus Anger"))
        world.get_location("Mystery Manor: Albus 3").place_locked_item(world.create_item("Dominus Agony"))

    if not world.options.include_quest_key_items:
        world.get_location("Wygol Village: Item from Laura").place_locked_item(create_progress_event(world, "Cat Collar"))
        world.get_location("Wygol Village: Item from Marcel").place_locked_item(create_progress_event(world, "Camera"))
        world.get_location("Wygol Village: Item from George").place_locked_item(create_progress_event(world, "Phonograph"))
        world.get_location("Wygol Village: Item from Daniela").place_locked_item(create_progress_event(world, "Sketch Book"))
        world.get_location("Kalidus Channel: Ship Room Mouse Pickup").place_locked_item(create_progress_event(world, "Mouse"))

    if world.options.randomize_villagers != RandomizeVillagers.option_anywhere:
        # A list of villagers and their corresponding original location
        villager_pool = {
            "Nikolai": "Wygol Village: Grounded Chest",
            "Jacob": "Kalidus Channel: Hallway Item 1",
            "Abram": "Minera Prison Island: Lowest Room",
            "Laura": "Tymeo Mountains: Side Room",
            "Eugen": "Lighthouse: Right Hall",
            "Aeon": "Minera Prison Island: Top Room",
            "Marcel": "Tymeo Mountains: Right Exit Item",
            "George": "Skeleton Cave: Final Room Pickup",
            "Serge": "Somnus Reef: Right Side Cave Item",
            "Anna": "Somnus Reef: Hidden Room",
            "Monica": "Kalidus Channel: Deepest Room",
            "Irina": "Tristis Pass: Room Behind Waterfall",
            "Daniela": "Giant's Dwelling: First Corner"}

        if world.options.randomize_villagers == RandomizeVillagers.option_shuffled:
            pool = list(villager_pool.values())
            world.random.shuffle(pool)
            villager_pool = dict(zip(villager_pool, pool))

        for villager in villager_pool:  # Place the corresponding items/locations here
            if world.create_item(villager) not in world.multiworld.precollected_items[world.player]:
                world.get_location(villager_pool[villager]).place_locked_item(world.create_item(villager))

    if world.options.shuffle_cerberus_glyphs == ShuffleCerberus.option_vanilla:
        # Place the three glyphs of cerberus on their original locations
        world.get_location("Library: Final Room Item").place_locked_item(world.create_item("Dextro Custos"))
        world.get_location("Arms Depot: Post-Boss Item").place_locked_item(world.create_item("Arma Custos"))
        world.get_location("Mechanical Tower: Post-Boss").place_locked_item(world.create_item("Sinestro Custos"))
    elif world.options.shuffle_cerberus_glyphs != ShuffleCerberus.option_anywhere:
        #  In-region shuffler, runs any time it's not anywhere or vanilla...
        areas = get_location_groups()
        loc_list = world.get_locations()
        loc_list = [item.name for item in loc_list]
        target_regions = {}

        if world.options.shuffle_cerberus_glyphs == ShuffleCerberus.option_regional:
            target_regions = {"Dextro Custos": "Library",
                              "Arma Custos": "Arms Depot",
                              "Sinestro Custos": "Mechanical Tower"}
        elif world.options.shuffle_cerberus_glyphs == ShuffleCerberus.option_shuffled:
            cerberus = ["Dextro Custos", "Arma Custos", "Sinestro Custos"]
            for item in cerberus:
                target_regions[item] = world.random.choice(["Castle Entrance", "Library", "Barracks",
                                                           "Mechanical Tower", "Arms Depot", "Underground Labyrinth"])
        elif world.options.shuffle_cerberus_glyphs == ShuffleCerberus.option_shuffled_singular:
            cerberus = ["Dextro Custos", "Arma Custos", "Sinestro Custos"]
            regions = ["Castle Entrance", "Library", "Barracks", "Mechanical Tower", "Arms Depot", "Underground Labyrinth"]
            for item in cerberus:
                selected_area = world.random.choice(regions)
                regions.remove(selected_area)
                target_regions[item] = selected_area

        for item in target_regions:
            glyph_region = target_regions[item]
            locs = sorted(loc for loc in areas[glyph_region] if loc in loc_list and
                          world.get_location(loc).item is None)
            location = world.random.choice(locs)
            world.get_location(location).place_locked_item(world.create_item(item))

    quest_filler = {"weak_healing": 50, "mid_healing": 60, "great_healing": 40,
                    "drops": 5, "static_consumable": 10, "armor": 30, "good_armor": 20, "accessory": 25}

    for quest in sorted(world.excluded_quests):
        if quest in world.active_quests:
            item = set_classifications(world, get_drop_item(world, quest_filler, False), True)
            world.get_location(quest).place_locked_item(item)

    for quest in sorted(world.important_quests):
        if quest not in world.active_quests:  # Required for logic but not set as active
            world.get_location(quest).place_locked_item(set_classifications(world, quest_data[quest].vanilla_reward, arbitrary_event=True))