def setup_gamevars(world):
    if world.options.early_candle:
        world.multiworld.local_early_items[world.player]["Candle"] = 1
        