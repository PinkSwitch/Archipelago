from ..Options import SpellLocations, KeyLocations


def create_conditional_items(world, pool) -> None:
    if world.options.shuffle_quest_items:
        pool.extend([world.create_item("Bagu's Letter"),
                     world.create_item("Mirror"),
                     world.create_item("Water")])

    if world.options.remove_magical_key:
        pool.remove(world.create_item("Magical Key"))

    if not world.options.disable_lives:
        #  Generate a random number of lives between starting value and 9 if they didn't opt out of lives outright
        lives_count = world.random.randint(0, 9 - world.options.starting_lives.value)
        pool.extend([world.create_item("1-Up Doll") for _ in range(lives_count)])

    if world.options.spell_locations == SpellLocations.option_anywhere:
        pool.extend([world.create_item("Shield Spell"),
                     world.create_item("Life Spell"),
                     world.create_item("Fire Spell"),
                     world.create_item("Reflect Spell"),
                     world.create_item("Spell Spell"),
                     world.create_item("Thunder Spell")])

        if world.options.progressive_jump:
            pool.extend([world.create_item("Progressive Jump Spell") for _ in range(2)])
        else:
            pool.extend([world.create_item("Jump Spell"),
                        world.create_item("Fairy Spell")])
    ########
    if world.options.add_boss_keys:
        pool.extend([world.create_item("Boss Key (Parapa Palace)"),
                     world.create_item("Boss Key (Midoro Palace)"),
                     world.create_item("Boss Key (Island Palace)"),
                     world.create_item("Boss Key (Maze Palace)"),
                     world.create_item("Boss Key (Palace on the Sea)"),
                     world.create_item("Boss Key (Three-Eye Rock Palace)")])

    if world.options.key_locations == KeyLocations.option_keysanity:
        for dungeon in world.palace_keys:
            pool.extend([world.create_item(f"Small Key ({dungeon})") for _ in range(world.palace_keys[dungeon])])
