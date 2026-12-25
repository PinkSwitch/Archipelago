from .Options import SageRequirements, KeyLocations


def setup_game(world):
    if world.options.early_candle:
        world.multiworld.local_early_items[world.player]["Candle"] = 1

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
        world.palace_keys["Three-Eye Rock"] = 8
