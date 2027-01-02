from typing import NamedTuple


class PalaceGraphics(NamedTuple):
    tile_source: int  # Where this Palace's graphics are originally located in the ROM
    tile_destination: int  # Where the graphics need to get copied to in PRG-ROM


class PalacePalettes(NamedTuple):
    outdoors_palette: int  # Pointer to the outdoor palette (Primary, Secondary)
    indoors_palette: int  # Pointer to standard indoor palette (Tertiary, Primary, Secondary)
    window_palette: int  # Palette used for extra tiles (Tertiary, unless T is black, then use Primary instead)
    block_palette: int = 0  # Sprite palette used for falling blocks ( Same as indoors


tile_addresses = {  # ROM pointers to palace GFX
    "Parapa": PalaceGraphics(0x495D0, 0x24DD0),
    "Midoro": PalaceGraphics(0x4B5D0, 0x253B0),
    "Island": PalaceGraphics(0x535D0, 0x25990),
    "Maze": PalaceGraphics(0x555D0, 0x25F70),
    "Ocean": PalaceGraphics(0x575D0, 0x26550),
    "Hidden": PalaceGraphics(0x595D0, 0x26B30)
}

banned_dark_palaces = {"Parapa", "Midoro"}  # Palaces which can't have black as their Tertiary color

palette_addresses = {
    "Parapa": PalacePalettes(0x10486, 0x13F15, 0x13F19, 0x104E9),
    "Midoro": PalacePalettes(0x10496, 0x13F25, 0x13F29, 0x104ED),
    "Island": PalacePalettes(0x104A6, 0x13F35, 0x13F39, 0x104F1),
    "Maze": PalacePalettes(0x104B6, 0x13F45, 0x13F49),
    "Ocean": PalacePalettes(0x104C6, 0x13F55, 0x13F59, 0x104F9),
    "Hidden": PalacePalettes(0x104D6, 0x13F65, 0x13F69)
}


def set_tunic_colors(world, rom) -> None:
    if world.options.randomize_tunic_color:
        valid_tunic_colors = [i for i in range(0x10, 0x3E) if i not in [0x1E, 0x1F, 0x2E, 0x2F, 0x30]]
        tunic_color = world.random.choice(valid_tunic_colors)
        valid_tunic_colors.remove(tunic_color)
        shield_color = world.random.choice(valid_tunic_colors)
    else:
        tunic_color = 0x2A
        shield_color = 0x16

    rom.write_bytes(0x3C47E, bytearray([tunic_color]))  # Overworld
    rom.write_bytes(0x2A16, bytearray([tunic_color]))  # Spell flash
    rom.write_bytes(0x10EA, bytearray([tunic_color]))  # Also part of flash anim
    rom.write_bytes(0x285C, bytearray([tunic_color]))  # Hole fall cutscene
    rom.write_bytes(0x3C466, bytearray([tunic_color]))  # Lives screen
    rom.write_bytes(0x17C1B, bytearray([tunic_color]))  # File select

    for i in range(5):  # Sidescroll palettes (across all the different banks)
        rom.write_bytes(0x40B1 + (0x4000 * i), bytearray([tunic_color]))
        rom.write_bytes(0x40C1 + (0x4000 * i), bytearray([tunic_color]))
        rom.write_bytes(0x40D1 + (0x4000 * i), bytearray([tunic_color]))
        rom.write_bytes(0x40E1 + (0x4000 * i), bytearray([tunic_color]))
    rom.write_bytes(0xE9E, bytearray([shield_color]))  # Set the color used by the Shield spell


def randomize_palace_tiles(world, rom) -> None:
    tilesets = list(world.palace_tilesets)
    world.random.shuffle(tilesets)
    for index, dungeon in enumerate(world.palace_tilesets):
        new_tileset = tilesets[index]
        world.palace_tilesets[dungeon] = new_tileset
        rom.copy_bytes(tile_addresses[new_tileset].tile_source, 0x5E0, tile_addresses[dungeon].tile_destination)


def randomize_palace_palettes(world, rom) -> None:
    used_primaries = set()
    for dungeon in world.palace_tilesets:
        primary_color = None
        secondary_color_mods = None  # Placeholders to shutup pycharm. these will always be set before use
        tertiary_color_mods = None
        roll_primary = True
        write_table = palette_addresses[dungeon]

        while roll_primary:
            primary_color_mods = [-0x10, 0x00, 0x10]
            secondary_color_mods = [0x10, 0x20]
            tertiary_color_mods = [-0x10, -0x20]
            if world.palace_tilesets[dungeon] in ["Parapa", "Midoro"]:
                primary_color_mods.remove(-0x10)  # These tilesets can't have dark colors as the primary
            primary_color = world.random.randint(0x10, 0x1C)
            if primary_color == 0x10:
                primary_color_mods.remove(0x10)  # 0x20 and 0x30 are identical whites, don't allow that combination

            primary_color += world.random.choice(primary_color_mods)  # Add a random offset to the base color
            if primary_color in used_primaries:
                roll_primary = True
            else:
                used_primaries.add(primary_color)  # Add this to the list of used colors
                roll_primary = False

        if primary_color >= 0x20:
            secondary_color_mods.remove(0x20)  # Clamp so it can't go above 0x30

        secondary_color_mod = world.random.choice(secondary_color_mods)
        secondary_color = primary_color + secondary_color_mod
        if primary_color < 0x20:
            tertiary_color_mods.remove(-0x20)  # Don't let this go out of range

        if primary_color < 0x10:
            tertiary_color = 0x0F  # Tertiary should be black if the primary is already a dark color
        else:
            tertiary_color = primary_color + world.random.choice(tertiary_color_mods)
        rom.write_bytes(write_table.outdoors_palette, bytearray([primary_color, secondary_color]))
        rom.write_bytes(write_table.indoors_palette, bytearray([tertiary_color, primary_color, secondary_color]))
        if tertiary_color == 0x0F:
            #  Use the Primary color if the Tertiary color is black
            rom.write_bytes(write_table.window_palette, bytearray([primary_color]))
        else:
            rom.write_bytes(write_table.window_palette, bytearray([tertiary_color]))

        if write_table.block_palette:
            rom.write_bytes(write_table.block_palette, bytearray([tertiary_color, primary_color, secondary_color]))
