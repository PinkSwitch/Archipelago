from BaseClasses import CollectionState
from Fill import fill_restrictive


def shuffle_palace_keys(world) -> None:
    world.random.shuffle(world.parapa_locations)
    world.random.shuffle(world.midoro_locations)
    world.random.shuffle(world.island_locations)
    world.random.shuffle(world.maze_locations)
    world.random.shuffle(world.ocean_locations)
    world.random.shuffle(world.three_eye_locations)
    world.random.shuffle(world.great_locations)
    dungeons = {
        "Parapa Palace": (world.parapa_locations, world.parapa_key_pool),
        "Midoro Palace": (world.midoro_locations, world.midoro_key_pool),
        "Island Palace": (world.island_locations, world.island_key_pool),
        "Maze Palace": (world.maze_locations, world.maze_key_pool),
        "Palace on the Sea": (world.ocean_locations, world.ocean_key_pool),
        "Three-Eye Rock Palace": (world.three_eye_locations, world.hidden_key_pool),
        "Great Palace": (world.great_locations, world.great_key_pool)
    }

    for dungeon in dungeons:
        items = dungeons[dungeon][1]
        locs = dungeons[dungeon][0]
        base_state: CollectionState = world.multiworld.get_all_state(perform_sweep=False)
        for item in items:
            base_state.remove(item)
        base_state.sweep_for_advancements()
        print("A")
        fill_restrictive(world.multiworld, base_state, locs, items)