def create_conditional_items(world, pool) -> None:
    if world.options.shuffle_quest_items:
        pool.extend([world.create_item("Bagu's Letter"),
                     world.create_item("Mirror"),
                     world.create_item("Water")])

    if world.options.remove_magical_key:
        pool.remove(world.create_item("Magical Key"))

    lives_count = world.random.randint(0, 9 - world.options.starting_lives.value)
    #  Generate a random number of lives between starting value and 9
    pool.extend([world.create_item("1-Up Doll")] * lives_count)
    # TODO! Spells, keys
    #if world.options.key_locations == KeyLocations.option_keysanity:
     #s   pool.extend([world.create_item("Small Key (Para")])