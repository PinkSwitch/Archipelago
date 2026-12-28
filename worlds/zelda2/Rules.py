from rule_builder.rules import HasAll, HasAny, Has, OptionFilter, CanReachLocation
from rule_builder.field_resolvers import FromOption
from .Options import CandleLogic, GetItemsAsFairy, CrossLogic, LinkCrystals
from .modules.palace_logic import set_key_logic


long_caves = Has("Candle", options=[OptionFilter(CandleLogic, CandleLogic.option_long, operator="ge")],
                 filtered_resolution=True)
short_caves = Has("Candle", options=[OptionFilter(CandleLogic, CandleLogic.option_all, operator="eq")],
                  filtered_resolution=True)

can_jump = HasAny("Progressive Jump Spell", "Jump Spell", "Fairy Spell")
can_fly = Has("Progressive Jump Spell", 2) | Has("Fairy Spell")
can_get_high_item = (Has("Fairy Spell", options=[OptionFilter(GetItemsAsFairy, True)], filtered_resolution=False) |
                     HasAny("Progressive Jump Spell", "Jump Spell"))
can_only_jump = HasAny("Progressive Jump Spell", "Jump Spell")


def set_location_rules(world):
    set_rule = world.set_rule
    world.set_completion_rule(Has("Triforce of Courage"))

    set_rule(world.get_location("West Hyrule: Open Cave Near Rauru"), long_caves)
    set_rule(world.get_location("West Hyrule: Swamp Boulda Cave"), long_caves & Has("Hammer"))
    set_rule(world.get_location("West Hyrule: North Castle Cave"), short_caves)
    set_rule(world.get_location("West Hyrule: Northern Desert Cave"), short_caves)
    set_rule(world.get_location("West Hyrule: Rauru Boulder Cave"), long_caves & Has("Hammer"))

    set_rule(world.get_location("Death Mountain: Boulder Pit"), Has("Hammer"))
    set_rule(world.get_location("Death Mountain: Platform Cave"), can_get_high_item)

    set_rule(world.get_location("Town of Rauru: Wise Man"),
             Has("Magic Container", world.container_requirements["Rauru"]))

    set_rule(world.get_location("Town of Ruto: Wise Man"),
             Has("Magic Container", world.container_requirements["Ruto"]) & Has("Trophy"))

    set_rule(world.get_location("Town of Saria: Wise Man"),
             Has("Magic Container", world.container_requirements["Saria"]) & Has("Mirror"))

    set_rule(world.get_location("Town of Mido: Wise Man"),
             Has("Magic Container", world.container_requirements["Mido"]) & Has("Water of Life"))

    set_rule(world.get_location("Town of Mido: Sword Technician"), can_jump)

    set_rule(world.get_location("Town of Nabooru: Wise Man"),
             Has("Magic Container", world.container_requirements["Nabooru"]) & Has("Water"))

    set_rule(world.get_location("Town of Darunia: Wise Man"),
             Has("Magic Container", world.container_requirements["Darunia"]) & Has("Child"))

    set_rule(world.get_location("Town of Darunia: Sword Technician"), can_only_jump)

    set_rule(world.get_location("Town of Kasuto: Wise Man"),
             Has("Magic Container", world.container_requirements["Kasuto"]) &
             Has("Cross", options=[OptionFilter(CrossLogic, True)], filtered_resolution=True))

    set_rule(world.get_location("Town of New Kasuto: Wise Man"),
             Has("Magic Container", world.container_requirements["New Kasuto"]))

    set_rule(world.get_location("Town of New Kasuto: Magic Lady's House"), Has("Magic Container", 3))
    set_rule(world.get_location("Town of New Kasuto: Outskirts Shrine"), Has("Spell Spell"))

    set_rule(world.get_location("East Hyrule: Ocean Item"), Has("Boots"))
    set_rule(world.get_location("East Hyrule: Eastern Peninsula"), HasAny("Boots", "Hammer") & can_get_high_item)
    set_rule(world.get_location("East Hyrule: Swamp Item"), can_get_high_item)
    set_rule(world.get_location("East Hyrule: Swamp Cave"), long_caves)
    set_rule(world.get_location("East Hyrule: Central Cave"), long_caves)

    set_rule(world.get_location("Maze Island: Right Pit"), short_caves)
    set_rule(world.get_location("Maze Island: Left Pit"), short_caves)

# -------------------------
    parapa_logic, midoro_logic, island_logic, maze_logic, ocean_logic, three_logic = set_key_logic(world)
# PARAPA PALACE
    set_rule(world.get_location("Parapa Palace: Stairwell Item"), parapa_logic["Parapa Palace: Stairwell Item"])
    set_rule(world.get_location("Parapa Palace: Near Knuckle Statue"), parapa_logic["Parapa Palace: Near Knuckle Statue"])
    set_rule(world.get_location("Parapa Palace: Crumbling Bridge"), parapa_logic["Parapa Palace: Crumbling Bridge"])
    set_rule(world.get_location("Parapa Palace: Pedestal Item"), parapa_logic["Parapa Palace: Pedestal Item"])
    set_rule(world.get_location("Parapa Palace: Horsehead Drop"), parapa_logic["Parapa Palace: Horsehead Drop"])
    set_rule(world.get_location("Parapa Palace: Crystal Shrine"), parapa_logic["Parapa Palace: Crystal Shrine"])

    if world.options.shuffle_static_fairies:
        set_rule(world.get_location("Parapa Palace: Center Elevator"), parapa_logic["Parapa Palace: Center Elevator"])

    if world.options.shuffle_hidden_bottles:
        set_rule(world.get_location("Parapa Palace: Corridor Statue"), parapa_logic["Parapa Palace: Corridor Statue"])
# ----------------------------
# MIDORO PALACE
    midoro_logic["Midoro Palace: Knuckle Statue"] &= Has("Handy Glove")
    midoro_logic["Midoro Palace: Precarious Item"] &= Has("Handy Glove")
    midoro_logic["Midoro Palace: Helmethead Drop"] &= Has("Handy Glove")
    midoro_logic["Midoro Palace: Block Stairs Hidden Item"] &= Has("Handy Glove")
    midoro_logic["Midoro Palace: Item Room Statue"] &= can_only_jump

    set_rule(world.get_location("Midoro Palace: Lava Blocks"), midoro_logic["Midoro Palace: Lava Blocks"])
    set_rule(world.get_location("Midoro Palace: Falling Blocks Room"), midoro_logic["Midoro Palace: Falling Blocks Room"])
    set_rule(world.get_location("Midoro Palace: Pedestal Item"), midoro_logic["Midoro Palace: Pedestal Item"])
    set_rule(world.get_location("Midoro Palace: Knuckle Statue"), midoro_logic["Midoro Palace: Knuckle Statue"])
    set_rule(world.get_location("Midoro Palace: Precarious Item"), midoro_logic["Midoro Palace: Precarious Item"])
    set_rule(world.get_location("Midoro Palace: Helmethead Drop"), midoro_logic["Midoro Palace: Helmethead Drop"])
    set_rule(world.get_location("Midoro Palace: Crystal Shrine"), midoro_logic["Midoro Palace: Crystal Shrine"])

    if world.options.shuffle_hidden_bottles:
        set_rule(world.get_location("Midoro Palace: Stairway Statue"), midoro_logic["Midoro Palace: Stairway Statue"])
        set_rule(world.get_location("Midoro Palace: Item Room Statue"), midoro_logic["Midoro Palace: Item Room Statue"])
        set_rule(world.get_location("Midoro Palace: Block Stairs Hidden Item"), midoro_logic["Midoro Palace: Block Stairs Hidden Item"])
# ----------------------------
# ISLAND PALACE
    island_logic["Island Palace: Left Buried Item"] = HasAll("Downward Thrust", "Handy Glove")
    island_logic["Island Palace: Right Buried Item"] = HasAll("Downward Thrust", "Handy Glove")
    island_logic["Island Palace: Block Mountain First Block"] &= Has("Handy Glove")
    island_logic["Island Palace: Block Mountain Far"] &= Has("Handy Glove")
    island_logic["Island Palace: Lava Pits Central"] &= Has("Handy Glove")
    island_logic["Island Palace: Pedestal Item"] &= Has("Handy Glove")
    island_logic["Island Palace: Basement Columns"] &= can_get_high_item
    island_logic["Island Palace: Knuckle Enclosure"] &= Has("Handy Glove")
    island_logic["Island Palace: Rebonack Drop"] &= Has("Downward Thrust")

    set_rule(world.get_location("Island Palace: Left Buried Item"), island_logic["Island Palace: Left Buried Item"])
    set_rule(world.get_location("Island Palace: Right Buried Item"), island_logic["Island Palace: Right Buried Item"])
    set_rule(world.get_location("Island Palace: Block Mountain Far"), island_logic["Island Palace: Block Mountain Far"])
    set_rule(world.get_location("Island Palace: Pedestal Item"), island_logic["Island Palace: Pedestal Item"])
    set_rule(world.get_location("Island Palace: Lava Pits Central"), island_logic["Island Palace: Lava Pits Central"])
    set_rule(world.get_location("Island Palace: Knuckle Enclosure"), island_logic["Island Palace: Knuckle Enclosure"])
    set_rule(world.get_location("Island Palace: Basement Columns"), island_logic["Island Palace: Basement Columns"])
    set_rule(world.get_location("Island Palace: Rebonack Drop"), island_logic["Island Palace: Rebonack Drop"])
    set_rule(world.get_location("Island Palace: Crystal Shrine"), island_logic["Island Palace: Crystal Shrine"])

    if world.options.shuffle_hidden_bottles:
        set_rule(world.get_location("Island Palace: Block Mountain First Block"), island_logic["Island Palace: Block Mountain First Block"])
# ----------------------------
# MAZE PALACE
    maze_logic["Maze Palace: Enclosed Alcove"] &= HasAll("Jump Thrust", "Handy Glove") & can_get_high_item
    maze_logic["Maze Palace: Upper Block Mountain Center Hole"] &= Has("Handy Glove")
    maze_logic["Maze Palace: Upper Block Mountain Left Hole"] &= Has("Handy Glove")
    maze_logic["Maze Palace: On Columns"] &= can_get_high_item
    maze_logic["Maze Palace: Basement Blocks"] = Has("Handy Glove")
    maze_logic["Maze Palace: Basement Blocks First Block"] = Has("Handy Glove")
    maze_logic["Maze Palace: Carock Drop"] &= Has("Reflect Spell")

    set_rule(world.get_location("Maze Palace: Enclosed Alcove"), maze_logic["Maze Palace: Enclosed Alcove"])
    set_rule(world.get_location("Maze Palace: Upper Block Mountain Center Hole"), maze_logic["Maze Palace: Upper Block Mountain Center Hole"])
    set_rule(world.get_location("Maze Palace: Upper Block Mountain Left Hole"), maze_logic["Maze Palace: Upper Block Mountain Left Hole"])
    set_rule(world.get_location("Maze Palace: Unicorn Head Flame Chamber"), maze_logic["Maze Palace: Unicorn Head Flame Chamber"])
    set_rule(world.get_location("Maze Palace: On Columns"), maze_logic["Maze Palace: On Columns"])
    set_rule(world.get_location("Maze Palace: Pedestal Item"), maze_logic["Maze Palace: Pedestal Item"])
    set_rule(world.get_location("Maze Palace: Basement Blocks"), maze_logic["Maze Palace: Basement Blocks"])
    set_rule(world.get_location("Maze Palace: Carock Drop"), maze_logic["Maze Palace: Carock Drop"])
    set_rule(world.get_location("Maze Palace: Crystal Shrine"), maze_logic["Maze Palace: Crystal Shrine"])

    if world.options.shuffle_hidden_bottles:
        set_rule(world.get_location("Maze Palace: Basement Blocks First Block"),
                 maze_logic["Maze Palace: Basement Blocks First Block"])
        set_rule(world.get_location("Maze Palace: Unicorn Flame Chamber Center Block"),
                 maze_logic["Maze Palace: Unicorn Flame Chamber Center Block"])
        set_rule(world.get_location("Maze Palace: Upper Flame Chamber Center Block"),
                 maze_logic["Maze Palace: Upper Flame Chamber Center Block"])
# ----------------------------
# OCEAN PALACE
    ocean_logic["Palace on the Sea: Entrance Ledge"] = can_fly
    ocean_logic["Palace on the Sea: Crumbling Bridge"] = can_fly
    ocean_logic["Palace on the Sea: Gooma Drop"] &= can_fly
    ocean_logic["Palace on the Sea: Crumbling Blocks Ledge"] &= can_fly
    ocean_logic["Palace on the Sea: Orange Knuckle Stairway Statue"] &= can_fly
    ocean_logic["Palace on the Sea: Above Elevator"] &= can_fly & can_get_high_item
    ocean_logic["Palace on the Sea: Boss Elevator Central Wall Behind Statue"] &= can_fly
    ocean_logic["Palace on the Sea: Knuckle Blocks"] &= can_fly & HasAll("Downward Thrust", "Jump Thrust", "Handy Glove")
    ocean_logic["Palace on the Sea: Past Triple Stalfos"] &= can_fly
    ocean_logic["Palace on the Sea: Statue Near Teaser"] &= can_fly
    ocean_logic["Palace on the Sea: Block Ledge"] &= can_fly & (can_get_high_item | Has("Handy Glove"))
    ocean_logic["Palace on the Sea: Blue Knuckle Alcove"] &= can_fly
    ocean_logic["Palace on the Sea: Bubble Secluded Item"] &= can_fly & HasAll("Downward Thrust", "Jump Thrust", "Handy Glove")
    ocean_logic["Palace on the Sea: Knuckle Ledge"] &= can_fly & can_get_high_item
    ocean_logic["Palace on the Sea: Below Triple Stalfos Fourth Block Line"] &= can_fly
    ocean_logic["Palace on the Sea: Dead End Alcove In Block"] &= can_fly & can_only_jump & Has("Handy Glove")
    ocean_logic["Palace on the Sea: Item Room Statue"] &= can_fly & can_only_jump
    ocean_logic["Palace on the Sea: Pedestal Item"] &= can_fly

    set_rule(world.get_location("Palace on the Sea: Entrance Ledge"), ocean_logic["Palace on the Sea: Entrance Ledge"])
    set_rule(world.get_location("Palace on the Sea: Crumbling Bridge"),
             ocean_logic["Palace on the Sea: Crumbling Bridge"])
    set_rule(world.get_location("Palace on the Sea: Gooma Drop"), ocean_logic["Palace on the Sea: Gooma Drop"])
    set_rule(world.get_location("Palace on the Sea: Crumbling Blocks Ledge"),
             ocean_logic["Palace on the Sea: Crumbling Blocks Ledge"])
    set_rule(world.get_location("Palace on the Sea: Above Elevator"), ocean_logic["Palace on the Sea: Above Elevator"])
    set_rule(world.get_location("Palace on the Sea: Knuckle Blocks"), ocean_logic["Palace on the Sea: Knuckle Blocks"])
    set_rule(world.get_location("Palace on the Sea: Past Triple Stalfos"),
             ocean_logic["Palace on the Sea: Past Triple Stalfos"])
    set_rule(world.get_location("Palace on the Sea: Block Ledge"), ocean_logic["Palace on the Sea: Block Ledge"])
    set_rule(world.get_location("Palace on the Sea: Blue Knuckle Alcove"),
             ocean_logic["Palace on the Sea: Blue Knuckle Alcove"])
    set_rule(world.get_location("Palace on the Sea: Bubble Secluded Item"),
             ocean_logic["Palace on the Sea: Bubble Secluded Item"])
    set_rule(world.get_location("Palace on the Sea: Knuckle Ledge"), ocean_logic["Palace on the Sea: Knuckle Ledge"])
    set_rule(world.get_location("Palace on the Sea: Pedestal Item"), ocean_logic["Palace on the Sea: Pedestal Item"])
    set_rule(world.get_location("Palace on the Sea: Crystal Shrine"), ocean_logic["Palace on the Sea: Crystal Shrine"])

    if world.options.shuffle_hidden_bottles:
        set_rule(world.get_location("Palace on the Sea: Orange Knuckle Stairway Statue"),
                 ocean_logic["Palace on the Sea: Orange Knuckle Stairway Statue"])

        set_rule(world.get_location("Palace on the Sea: Statue Near Teaser"),
                 ocean_logic["Palace on the Sea: Statue Near Teaser"])

        set_rule(world.get_location("Palace on the Sea: Dead End Alcove In Block"),
                 ocean_logic["Palace on the Sea: Dead End Alcove In Block"])

        set_rule(world.get_location("Palace on the Sea: Boss Elevator Central Wall Behind Statue"),
                 ocean_logic["Palace on the Sea: Boss Elevator Central Wall Behind Statue"])

        set_rule(world.get_location("Palace on the Sea: Below Triple Stalfos Fourth Block Line"),
                 ocean_logic["Palace on the Sea: Below Triple Stalfos Fourth Block Line"])

        set_rule(world.get_location("Palace on the Sea: Item Room Statue"),
                 ocean_logic["Palace on the Sea: Item Room Statue"])
# ----------------------------
# HIDDEN PALACE
    three_logic["Three-Eye Rock Palace: Block Mountain"] = Has("Handy Glove")
    three_logic["Three-Eye Rock Palace: Bubble Block Ledge"] = HasAll("Jump Thrust", "Handy Glove") & can_get_high_item
    three_logic["Three-Eye Rock Palace: Knuckle Block Stairs"] &= Has("Handy Glove")
    three_logic["Three-Eye Rock Palace: Pedestal Item"] &= Has("Downward Thrust")
    three_logic["Three-Eye Rock Palace: Upper Rebonack Drop"] &= Has("Downward Thrust")
    three_logic["Three-Eye Rock Palace: Invisible Pit Dead End"] &= Has("Handy Glove")
    three_logic["Three-Eye Rock Palace: Lower Rebonack Drop"] &= HasAll("Handy Glove", "Downward Thrust") & can_fly
    three_logic["Three-Eye Rock Palace: Pre-Boss Pit"] &= HasAll("Handy Glove", "Downward Thrust") & can_fly
    three_logic["Three-Eye Rock Palace: Basement Blocks"] &= Has("Handy Glove") & can_fly
    three_logic["Three-Eye Rock Palace: Basement Blocks Far Left"] &= Has("Handy Glove") & can_fly
    three_logic["Three-Eye Rock Palace: Barba Drop"] &= HasAll("Handy Glove", "Downward Thrust") & can_fly
    three_logic["Three-Eye Rock Palace: Basement Bridge"] &= HasAll("Handy Glove", "Downward Thrust") & can_fly
    three_logic["Three-Eye Rock Palace: Crystal Shrine"] &= HasAll("Handy Glove", "Downward Thrust") & can_fly

    set_rule(world.get_location("Three-Eye Rock Palace: Block Mountain"),
             three_logic["Three-Eye Rock Palace: Block Mountain"])
    set_rule(world.get_location("Three-Eye Rock Palace: Bubble Block Ledge"),
             three_logic["Three-Eye Rock Palace: Bubble Block Ledge"])
    set_rule(world.get_location("Three-Eye Rock Palace: Knuckle Block Stairs"),
             three_logic["Three-Eye Rock Palace: Knuckle Block Stairs"])
    set_rule(world.get_location("Three-Eye Rock Palace: Second Pit"),
             three_logic["Three-Eye Rock Palace: Second Pit"])
    set_rule(world.get_location("Three-Eye Rock Palace: Pedestal Item"),
             three_logic["Three-Eye Rock Palace: Pedestal Item"])
    set_rule(world.get_location("Three-Eye Rock Palace: Upper Rebonack Drop"),
             three_logic["Three-Eye Rock Palace: Upper Rebonack Drop"])
    set_rule(world.get_location("Three-Eye Rock Palace: Invisible Pit Dead End"),
             three_logic["Three-Eye Rock Palace: Invisible Pit Dead End"])
    set_rule(world.get_location("Three-Eye Rock Palace: Lower Rebonack Drop"),
             three_logic["Three-Eye Rock Palace: Lower Rebonack Drop"])
    set_rule(world.get_location("Three-Eye Rock Palace: Fourth Pit"),
             three_logic["Three-Eye Rock Palace: Fourth Pit"])
    set_rule(world.get_location("Three-Eye Rock Palace: Pre-Boss Pit"),
             three_logic["Three-Eye Rock Palace: Pre-Boss Pit"])
    set_rule(world.get_location("Three-Eye Rock Palace: Basement Blocks"),
             three_logic["Three-Eye Rock Palace: Basement Blocks"])
    set_rule(world.get_location("Three-Eye Rock Palace: Barba Drop"),
             three_logic["Three-Eye Rock Palace: Barba Drop"])
    set_rule(world.get_location("Three-Eye Rock Palace: Crystal Shrine"),
             three_logic["Three-Eye Rock Palace: Crystal Shrine"])

    if world.options.shuffle_hidden_bottles:
        set_rule(world.get_location("Three-Eye Rock Palace: Basement Bridge"),
                 three_logic["Three-Eye Rock Palace: Basement Bridge"])
        set_rule(world.get_location("Three-Eye Rock Palace: Statue After Hidden Pit"),
                 three_logic["Three-Eye Rock Palace: Statue After Hidden Pit"])
        set_rule(world.get_location("Three-Eye Rock Palace: Pits Statue"),
                 three_logic["Three-Eye Rock Palace: Pits Statue"])
        set_rule(world.get_location("Three-Eye Rock Palace: Basement Blocks Far Left"),
                 three_logic["Three-Eye Rock Palace: Basement Blocks Far Left"])
# ----------------------------
# GREAT PALACE
    great_palace_logic = {
        "Great Palace: Statues Hall Left Before Elevator": Has("Handy Glove") & can_only_jump,
        "Great Palace: West Wing Elevator Secret Statue": Has("Handy Glove") & can_only_jump,
        "Great Palace: West Wing Elevator Secret #2": Has("Handy Glove"),
        "Great Palace: Double Crumble Corner": Has("Handy Glove"),
        "Great Palace: Lower West Wing Right Block Pile": Has("Handy Glove"),
        "Great Palace: East Wing Elevator Secret Statue": HasAll("Handy Glove", "Downward Thrust") & can_only_jump,
        "Great Palace: Lower Left Elevator Before Pit Secret Statue": HasAll("Handy Glove", "Downward Thrust") & can_only_jump,
        "Great Palace: Lower Elevator Secret Statue": HasAll("Handy Glove", "Downward Thrust") & can_only_jump,
        "Great Palace: Unicorn Hallway Statue": HasAll("Handy Glove", "Downward Thrust") & can_only_jump,
        "Great Palace: Past Lava Pits": HasAll("Handy Glove", "Downward Thrust"),
        "Great Palace: Lava Blocks": HasAll("Handy Glove", "Downward Thrust"),
        "Great Palace: Double Bubble Item": Has("Handy Glove"),
        "Great Palace: Final Drop Right Column": Has("Handy Glove"),
        "Great Palace: Final Drop Left Column": Has("Handy Glove"),
        "Great Palace: Thunderbird Drop": HasAll("Handy Glove", "Thunder Spell"),
        "Great Palace: Dark Link": CanReachLocation("Great Palace: Thunderbird Drop") & Has("Crystal Set", count=FromOption(LinkCrystals))
    }

    if not world.options.faster_great_palace:
        great_palace_logic["Great Palace: Final Drop Right Column"] &= Has("Downward Thrust")
        great_palace_logic["Great Palace: Final Drop Left Column"] &= Has("Downward Thrust")
        great_palace_logic["Great Palace: Thunderbird Drop"] &= Has("Downward Thrust")
        great_palace_logic["Great Palace: Double Bubble Item"] &= Has("Downward Thrust")

    set_rule(world.get_location("Great Palace: Thunderbird Drop"), great_palace_logic["Great Palace: Thunderbird Drop"])
    set_rule(world.get_location("Great Palace: Dark Link"), great_palace_logic["Great Palace: Dark Link"])
    if world.options.shuffle_hidden_bottles:
        set_rule(world.get_location("Great Palace: Final Drop Left Column"), great_palace_logic["Great Palace: Final Drop Left Column"])
        set_rule(world.get_location("Great Palace: Final Drop Right Column"), great_palace_logic["Great Palace: Final Drop Right Column"])

    if world.options.shuffle_static_fairies:
        set_rule(world.get_location("Great Palace: Lava Blocks"), great_palace_logic["Great Palace: Lava Blocks"])
        set_rule(world.get_location("Great Palace: Double Bubble Item"), great_palace_logic["Great Palace: Double Bubble Item"])

    if not world.options.faster_great_palace:
        set_rule(world.get_location("Great Palace: Past Lava Pits"), great_palace_logic["Great Palace: Past Lava Pits"])
        if world.options.shuffle_hidden_bottles:
            set_rule(world.get_location("Great Palace: Statues Hall Left Before Elevator"), great_palace_logic["Great Palace: Statues Hall Left Before Elevator"])
            set_rule(world.get_location("Great Palace: West Wing Elevator Secret Statue"), great_palace_logic["Great Palace: West Wing Elevator Secret Statue"])
            set_rule(world.get_location("Great Palace: Double Crumble Corner"), great_palace_logic["Great Palace: Double Crumble Corne"])
            set_rule(world.get_location("Great Palace: Lower West Wing Right Block Pile"), great_palace_logic["Great Palace: Lower West Wing Right Block Pile"])
            set_rule(world.get_location("Great Palace: East Wing Elevator Secret Statue"), great_palace_logic["Great Palace: East Wing Elevator Secret Statue"])
            set_rule(world.get_location("Great Palace: Lower Left Elevator Before Pit Secret Statue"), great_palace_logic["Great Palace: Lower Left Elevator Before Pit Secret Statue"])
            set_rule(world.get_location("Great Palace: Lower Elevator Secret Statue"), great_palace_logic["Great Palace: Lower Elevator Secret Statue"])
            set_rule(world.get_location("Great Palace: Unicorn Hallway Statue"), great_palace_logic["Great Palace: Unicorn Hallway Statue"])

        if world.options.shuffle_static_fairies:
            set_rule(world.get_location("Great Palace: West Wing Elevator Secret #2"), great_palace_logic["Great Palace: West Wing Elevator Secret #2"])
