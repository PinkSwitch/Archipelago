from dataclasses import dataclass
from Options import (Toggle, PerGameCommonOptions, OptionGroup, Range, StartInventoryPool, DefaultOnToggle, Choice)


#TODO! Implement
class RandomTunic(Toggle):
    """Randomize the color of Link's tunic and the color of the Shield spell."""
    display_name = "Randomize Tunic Color"


#TODO! Implement
class CrossLogic(DefaultOnToggle):
    """If enabled, you will be expected to have the Cross to enter any areas with invivisible enemies."""
    display_name = "Cross Logic"


#TODO! Implement
class CandleLogic(Choice):
    """Sets the logical expectation for having the Candle before entering caves.
       The cave leading to Parapa is always in logic, regardless of this setting

       None: You will be expected to traverse all dark caves without having the Candle.
       Long: You will be expected to have the Candle only for caves longer than one screen.
       All: You will be expected to have the Candle before traversing all caves."""
    display_name = "Candle Logic"
    option_none = 0
    option_long = 1
    option_all = 2
    default = 2


class EarlyCandle(Toggle):
    """If enabled, you'll be guaranteed to find the Candle early within your own world."""
    display_name = "Early Candle"


#TODO! Implement
class FastSwamp(Toggle):
    """Disables the slow movement speed when walking through swamp tiles on the overworld."""
    display_name = "Fast Swamp"


#TODO! Implement
class StartingLife(Range):
    """The starting value of the Life stat."""
    display_name = "Starting Life"
    range_start = 1
    range_end = 8
    default = 2


#TODO! Implement
class StartingMagic(Range):
    """The starting value of the Magic stat."""
    display_name = "Starting Magic"
    range_start = 1
    range_end = 8
    default = 2


#TODO! Implement
class StartingAttack(Range):
    """The starting value of the Attack stat."""
    display_name = "Starting Attack"
    range_start = 1
    range_end = 8
    default = 2


#TODO! Implement
class StartingLives(Range):
    """How many Lives you start with. Your starting amount can be increased by finding 1-Up Dolls."""
    display_name = "Starting Lives"
    range_start = 1
    range_end = 9
    default = 3


#TODO! Implement
class ShuffleQuestItems(Toggle):
    """Adds Bagu's Letter, the Mirror, and Water into the item pool."""
    display_name = "Shuffle Quest Items"


#TODO! Implement
class KeepEXP(Toggle):
    """Always retain your current EXP when getting a Game Over.
       Manually continuing from the pause menu will always retain EXP regardless of this setting"""
    display_name = "Keep EXP"


#TODO! Implement
class SpellLocations(Choice):
    """Determines where Spells can be found.

       Normal: Spells will always be found at their original location.
       Shuffled: Spells will always be found on the Town sages.
       Anywhere: Spells can be found anywhere in the item pool."""
    display_name = "Spell Locations"
    option_normal = 0
    option_shuffled = 1
    option_anywhere = 2
    default = 0


#TODO! Implement
class PalaceCrystals(Range):
    """How many Crystals need to be set into palaces to enter the Great Palace"""
    display_name = "Great Palace Crystals"
    range_start = 0
    range_end = 6
    default = 6


#TODO! Implement
class KeyLocations(Choice):
    """Determines where Keys can be found.

       Normal: Keys will always be found at their original location.
       Shuffled: Keys will be shuffled in the palace they belong to.
       Keysanity: Keys can be found anywhere in the item pool."""
    display_name = "Key Locations"
    option_normal = 0
    option_shuffled = 1
    option_keysanity = 2
    default = 0


#TODO! Implement
class RemoveMagicalKey(Toggle):
    """Removes the Magical Key from the item pool.
       This will place extra keys to Three-Eye Rock if Key Locations are set to shuffled or keysanity,
       but this option will be forcibly disabled if Key Locations is set to normal."""
    display_name = "Remove Magical Key"


#TODO! Implement
class DisableLives(Toggle):
    """Disables lives, making it so that you can never get a Game Over."""
    display_name = "DisableLives"


#TODO! Implement
class BetterBoots(Toggle):
    """Allows the water in Western Hyrule to be traversible with the Boots"""
    display_name = "Better Boots"


#TODO! Implement
class MoveDevil(Toggle):
    """Moves the River Devil, allowing him to be bypassed with either the Flute as normal or the Boots."""
    display_name = "Move River Devil"


#TODO! Implement
class RandomLifeSpell(Toggle):
    """Randomizes how much health you recover with the Life spell."""
    display_name = "Random Life Recovery"


#TODO! Implement
class RemoveEarlyBoulder(Toggle):
    """Removes the boulder leading to the southern part of west Hyrule"""
    display_name = "Remove Early Boulder"


#TODO! Implement
class DeathMountainShortcut(Toggle):
    """Adds a shortcut connecting the entrance and exit of Death Mountain."""
    display_name = "Death Mountain Shortcut"


#TODO! Implement
class FastGreatPalace(Toggle):
    """Greatly removes the number of rooms in the Great Palace."""
    display_name = "Fast Great Palace"


#TODO! Implement
class BetterRespawn(Toggle):
    """If enabled, you'll respawn at the last Town or Palace you visited when getting a Game Over.
       Manually pulling up the Continue menu always behaves this way, regardless of this setting."""
    display_name = "Better Respawn"


#TODO! Implement
class ShuffleStaticFairies(Toggle):
    """Adds the static recovery Fairies into the location pool."""
    display_name = "Shuffle Static Fairies"


#TODO! Implement
class RandomizePalacePalettes(Toggle):
    """Randomizes Palace color schemes."""
    display_name = "Randomize Palace Palettes"


#TODO! Implement
class RandomizePalaceTiles(Toggle):
    """Shuffles the brick patterns used by each Palace."""
    display_name = "Randomize Palace Tiles"


#TODO! Implement
class ProgressiveJump(Toggle):
    """Replaces the Jump and Fairy spell with a Progressive Jump Spell that gives you Jump first, then Fairy."""
    display_name = "Progressive Jump"


#TODO! Implement
class SageRequirements(Choice):
    """How many Magic Containers you need to obtain the items from the Sages.

       None: You can get the item from all Sages with no extra Magic Containers.
       Normal: Zero containers in West Hyrule, 1-4 in East Hyrule
       Random Containers: A completely random amount of containers for each Sage on both continents"""
    display_name = "Sage Requirements"
    option_none = 0
    option_normal = 1
    option_random_containers = 2
    default = 0


#TODO! Implement
class AddBossKeys(Toggle):
    """If enabled, the locked door after every boss will be moved before the boss room instead of after it.
       This door will require that palace's Boss Key instead of a regular key, and cannot be opened
       with the Magical Key. Boss Keys will be added, and there will be one less Small Key per Palace."""
    display_name = "Add Boss Keys"


#TODO! Implement
class GetItemsAsFairy(DefaultOnToggle):
    """If disabled, you won't be able to collect any items in Fairy form.
       This means that Jump will be required over fairy for some items."""
    display_name = "Collect Items As Fairy"


#TODO! Implement
class LinkCrystals(Range):
    """How many Crystals need to be set into palaces to fight Dark Link."""
    display_name = "Dark Link Crystals"
    range_start = 0
    range_end = 6
    default = 0


#TODO! Implement
class ShuffleHiddenBottles(Toggle):
    """Randomizes the hidden Magic Bottles that can be found in Palaces.
       Note: Some Bottles will be moved so to not have overlapping flags."""
    display_name = "Shuffle Hidden Bottles"


#TODO! Implement
class DisableEXPDrain(Toggle):
    """If enabled, enemies will never drain your EXP on contact."""
    display_name = "Disable EXP Drain"


#TODO! Implement
class DisableLowHealthAlarm(Toggle):
    """Disables the beeping alarm when at low health."""
    display_name = "Disable Low Health Beep"


@dataclass
class Z2Options(PerGameCommonOptions):
    randomize_tunic_color: RandomTunic
    cross_logic: CrossLogic
    candle_logic: CandleLogic
    early_candle: EarlyCandle
    faster_swamp_movement: FastSwamp
    starting_life: StartingLife
    starting_magic: StartingMagic
    starting_attack: StartingAttack
    starting_lives: StartingLives
    shuffle_quest_items: ShuffleQuestItems
    keep_exp_on_game_over: KeepEXP
    spell_locations: SpellLocations
    great_palace_crystals: PalaceCrystals
    dark_link_crystals: LinkCrystals
    key_locations: KeyLocations
    remove_magical_key: RemoveMagicalKey
    disable_lives: DisableLives
    start_inventory_from_pool: StartInventoryPool
    better_boots: BetterBoots
    move_river_devil: MoveDevil
    randomize_life_spell_healing: RandomLifeSpell
    remove_early_boulder: RemoveEarlyBoulder
    death_mountain_shortcut: DeathMountainShortcut
    faster_great_palace: FastGreatPalace
    better_respawn: BetterRespawn
    shuffle_static_fairies: ShuffleStaticFairies
    randomize_palace_palettes: RandomizePalacePalettes
    randomize_palace_tiles: RandomizePalaceTiles
    progressive_jump: ProgressiveJump
    sage_magic_requirements: SageRequirements
    add_boss_keys: AddBossKeys
    get_items_as_fairy: GetItemsAsFairy
    shuffle_hidden_bottles: ShuffleHiddenBottles
    #encounter_rate: EncounterRate figure this one out, MAKE IT A PERCENT
    disable_low_health_beep: DisableLowHealthAlarm
    no_exp_drain: DisableEXPDrain


z2_option_groups = [
    OptionGroup("Goal Settings", [
        PalaceCrystals,
        LinkCrystals
    ]),

    OptionGroup("Starting Stats", [
        StartingLife,
        StartingMagic,
        StartingAttack,
        StartingLives,

    ]),

    OptionGroup("Logic Settings", [
        CrossLogic,
        CandleLogic
    ]),

    OptionGroup("Item Settings", [
        EarlyCandle,
        RemoveMagicalKey,
        ProgressiveJump
    ]),

    OptionGroup("World Settings", [
        BetterBoots,
        MoveDevil,
        RemoveEarlyBoulder,
        AddBossKeys
    ]),

    OptionGroup("Location Settings", [
        SpellLocations,
        KeyLocations,
        ShuffleQuestItems,
        ShuffleStaticFairies,
        ShuffleHiddenBottles
    ]),

    OptionGroup("Cosmetic Settings", [
        RandomTunic,
        RandomizePalaceTiles,
        RandomizePalacePalettes

    ]),

    OptionGroup("Convenience Settings", [
        FastSwamp,
        KeepEXP,
        BetterRespawn,
        FastGreatPalace,
        DeathMountainShortcut,
        DisableLives,
        DisableLowHealthAlarm,
        DisableEXPDrain

    ]),

    OptionGroup("Fun Settings", [
        RandomLifeSpell
    ])
]
