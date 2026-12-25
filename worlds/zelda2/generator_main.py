def generate_early(world) -> None:
    from .setup_game import setup_game
    if hasattr(world.multiworld, "re_gen_passthrough"):  # If UT
        if "Zelda II: The Adventure of Link" not in world.multiworld.re_gen_passthrough:
            return

        passthrough = world.multiworld.re_gen_passthrough["Zelda II: The Adventure of Link"]
        world.is_ut_gen = True
        # world.starting_glyph = passthrough["starting_glyph"] TODO: FILL WHEN SLOT DATA

    setup_game(world)
    world.auth_id = world.random.getrandbits(32)


def create_regions(world) -> None:
    from .setup_game import place_static_items
    from .Regions import init_areas

    init_areas(world)
    place_static_items(world)