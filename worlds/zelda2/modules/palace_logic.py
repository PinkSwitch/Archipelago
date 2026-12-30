from rule_builder.rules import Has, CanReachLocation, Rule, Any


def key_logic(dungeon: str, count: int) -> Rule[Any]:
    rule = Has(f"Small Key ({dungeon})", count) | Has("Magical Key")
    return rule


def set_key_logic(world) -> tuple:
    parapa_logic = {
        "Parapa Palace: Stairwell Item": key_logic("Parapa Palace", 1),
        "Parapa Palace: Near Knuckle Statue": key_logic("Parapa Palace", 1),
        "Parapa Palace: Crumbling Bridge": key_logic("Parapa Palace", 1),
        "Parapa Palace: Corridor Statue": key_logic("Parapa Palace", 1),
        "Parapa Palace: Center Elevator": key_logic("Parapa Palace", 1),
        "Parapa Palace: Pedestal Item": key_logic("Parapa Palace", world.palace_keys["Parapa Palace"]),
        "Parapa Palace: Horsehead Drop": key_logic("Parapa Palace", 3),
        "Parapa Palace: Crystal Shrine": CanReachLocation("Parapa Palace: Horsehead Drop"),

    }

    if world.options.add_boss_keys:
        parapa_logic["Parapa Palace: Horsehead Drop"] &= Has("Boss Key (Parapa Palace)")
    else:
        parapa_logic["Parapa Palace: Crystal Shrine"] &= key_logic("Parapa Palace", 4)
    ####################################
    midoro_logic = {
        "Midoro Palace: Lava Blocks": key_logic("Midoro Palace", 1),
        "Midoro Palace: Stairway Statue": key_logic("Midoro Palace", 1),
        "Midoro Palace: Knuckle Statue": key_logic("Midoro Palace", 1),
        "Midoro Palace: Block Stairs Hidden Item": key_logic("Midoro Palace", 1),
        "Midoro Palace: Precarious Item": key_logic("Midoro Palace", 1),
        "Midoro Palace: Crystal Shrine": CanReachLocation("Midoro Palace: Helmethead Drop")}

    if world.options.add_boss_keys:
        midoro_logic["Midoro Palace: Falling Blocks Room"] = key_logic("Midoro Palace", 3)
        midoro_logic["Midoro Palace: Item Room Statue"] = key_logic("Midoro Palace", 3)
        midoro_logic["Midoro Palace: Pedestal Item"] = key_logic("Midoro Palace", 4)
        midoro_logic["Midoro Palace: Helmethead Drop"] = key_logic("Midoro Palace", 4) & Has("Boss Key (Midoro Palace)")
    else:
        midoro_logic["Midoro Palace: Falling Blocks Room"] = key_logic("Midoro Palace", 4)
        midoro_logic["Midoro Palace: Item Room Statue"] = key_logic("Midoro Palace", 4)
        midoro_logic["Midoro Palace: Pedestal Item"] = key_logic("Midoro Palace", 5)
        midoro_logic["Midoro Palace: Helmethead Drop"] = key_logic("Midoro Palace", 4)
        midoro_logic["Midoro Palace: Crystal Shrine"] &= key_logic("Midoro Palace", 5)
    ###############################
    island_logic = {
        "Island Palace: Block Mountain First Block": key_logic("Island Palace", 3),
        "Island Palace: Block Mountain Far": key_logic("Island Palace", 3),
        "Island Palace: Knuckle Enclosure": key_logic("Island Palace", 4),
        "Island Palace: Basement Columns": key_logic("Island Palace", 4),
        "Island Palace: Rebonack Drop": key_logic("Island Palace", 4),
        "Island Palace: Crystal Shrine": CanReachLocation("Island Palace: Rebonack Drop")
    }

    if world.options.add_boss_keys:
        island_logic["Island Palace: Rebonack Drop"] &= Has("Boss Key (Island Palace)")
        island_logic["Island Palace: Lava Pits Central"] = key_logic("Island Palace", 3)
        island_logic["Island Palace: Pedestal Item"] = key_logic("Island Palace", 4)
    else:
        island_logic["Island Palace: Crystal Shrine"] &= key_logic("Island Palace", 5)
        island_logic["Island Palace: Lava Pits Central"] = key_logic("Island Palace", 4)
        island_logic["Island Palace: Pedestal Item"] = key_logic("Island Palace", 5)

    ###############################
    maze_logic = {
        "Maze Palace: Enclosed Alcove": key_logic("Maze Palace", 3),
        "Maze Palace: Upper Block Mountain Center Hole": key_logic("Maze Palace", 4),
        "Maze Palace: Upper Block Mountain Left Hole": key_logic("Maze Palace", 4),
        "Maze Palace: Unicorn Head Flame Chamber": key_logic("Maze Palace", 4),
        "Maze Palace: Unicorn Flame Chamber Center Block": key_logic("Maze Palace", 4),
        "Maze Palace: On Columns": key_logic("Maze Palace", 6),
        "Maze Palace: Carock Drop": key_logic("Maze Palace", 6),
        "Maze Palace: Crystal Shrine": CanReachLocation("Maze Palace: Carock Drop")
    }

    if world.options.add_boss_keys:
        maze_logic["Maze Palace: Carock Drop"] &= Has("Boss Key (Maze Palace)")
        maze_logic["Maze Palace: Pedestal Item"] = key_logic("Maze Palace", 6)
    else:
        maze_logic["Maze Palace: Pedestal Item"] = key_logic("Maze Palace", 7)
        maze_logic["Maze Palace: Crystal Shrine"] &= key_logic("Maze Palace", 7)
    ###############################
    ocean_logic = {
        "Palace on the Sea: Gooma Drop": key_logic("Palace on the Sea", 5),
        "Palace on the Sea: Crumbling Blocks Ledge": key_logic("Palace on the Sea", 1),
        "Palace on the Sea: Orange Knuckle Stairway Statue": key_logic("Palace on the Sea", 1),
        "Palace on the Sea: Above Elevator": key_logic("Palace on the Sea", 1),
        "Palace on the Sea: Boss Elevator Central Wall Behind Statue": key_logic("Palace on the Sea", 4),
        "Palace on the Sea: Knuckle Blocks": key_logic("Palace on the Sea", 4),
        "Palace on the Sea: Past Triple Stalfos": key_logic("Palace on the Sea", 1),
        "Palace on the Sea: Statue Near Teaser": key_logic("Palace on the Sea", 1),
        "Palace on the Sea: Block Ledge": key_logic("Palace on the Sea", 4),
        "Palace on the Sea: Blue Knuckle Alcove": key_logic("Palace on the Sea", 4),
        "Palace on the Sea: Bubble Secluded Item": key_logic("Palace on the Sea", 1),
        "Palace on the Sea: Knuckle Ledge": key_logic("Palace on the Sea", 1),
        "Palace on the Sea: Below Triple Stalfos Fourth Block Line": key_logic("Palace on the Sea", 1),
        "Palace on the Sea: Dead End Alcove In Block": key_logic("Palace on the Sea", 1),
        "Palace on the Sea: Item Room Statue": key_logic("Palace on the Sea", 1),
        "Palace on the Sea: Crystal Shrine": CanReachLocation("Palace on the Sea: Gooma Drop")
    }

    if world.options.add_boss_keys:
        ocean_logic["Palace on the Sea: Gooma Drop"] &= Has("Boss Key (Palace on the Sea)")
        ocean_logic["Palace on the Sea: Pedestal Item"] = key_logic("Palace on the Sea", 5)
        ocean_logic["Palace on the Sea: Item Room Statue"] = key_logic("Palace on the Sea", 4)
    else:
        ocean_logic["Palace on the Sea: Pedestal Item"] = key_logic("Palace on the Sea", 6)
        ocean_logic["Palace on the Sea: Item Room Statue"] = key_logic("Palace on the Sea", 5)
        ocean_logic["Palace on the Sea: Crystal Shrine"] &= key_logic("Palace on the Sea", 6)
    ####################################
    if world.options.add_boss_keys:
        three_keys_to_boss = 3
    else:
        three_keys_to_boss = 4
    three_logic = {
        "Three-Eye Rock Palace: Pits Statue": key_logic("Three-Eye Rock Palace", 1),
        "Three-Eye Rock Palace: Statue After Hidden Pit": key_logic("Three-Eye Rock Palace", three_keys_to_boss + 1),
        "Three-Eye Rock Palace: Knuckle Block Stairs": key_logic("Three-Eye Rock Palace", three_keys_to_boss + 1),
        "Three-Eye Rock Palace: Second Pit": key_logic("Three-Eye Rock Palace", 1),
        "Three-Eye Rock Palace: Pedestal Item": key_logic("Three-Eye Rock Palace", three_keys_to_boss + 2),
        "Three-Eye Rock Palace: Upper Rebonack Drop": key_logic("Three-Eye Rock Palace", three_keys_to_boss + 1),
        "Three-Eye Rock Palace: Invisible Pit Dead End": key_logic("Three-Eye Rock Palace", three_keys_to_boss + 1),
        "Three-Eye Rock Palace: Lower Rebonack Drop": key_logic("Three-Eye Rock Palace", 5),
        "Three-Eye Rock Palace: Fourth Pit": key_logic("Three-Eye Rock Palace", 1),
        "Three-Eye Rock Palace: Pre-Boss Pit": key_logic("Three-Eye Rock Palace", 5),
        "Three-Eye Rock Palace: Basement Blocks": key_logic("Three-Eye Rock Palace", 4),
        "Three-Eye Rock Palace: Basement Blocks Far Left": key_logic("Three-Eye Rock Palace", 4),
        "Three-Eye Rock Palace: Barba Drop": key_logic("Three-Eye Rock Palace", 5),
        "Three-Eye Rock Palace: Basement Bridge": key_logic("Three-Eye Rock Palace", 5),
        "Three-Eye Rock Palace: Crystal Shrine": CanReachLocation("Three-Eye Rock Palace: Barba Drop")
    }

    if world.options.add_boss_keys:
        three_logic["Three-Eye Rock Palace: Barba Drop"] &= Has("Boss Key (Three-Eye Rock Palace)")
    else:
        three_logic["Three-Eye Rock Palace: Crystal Shrine"] &= key_logic("Three-Eye Rock Palace", 6)

    return parapa_logic, midoro_logic, island_logic, maze_logic, ocean_logic, three_logic
