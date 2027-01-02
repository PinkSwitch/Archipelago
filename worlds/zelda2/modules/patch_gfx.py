from typing import NamedTuple


class PalaceGraphics(NamedTuple):
    tile_source: int  # Where this Palace's graphics are originally located in the ROM
    tile_destination: int  # Where the graphics need to get copied to in PRG-ROM


tile_addresses = {
    "Parapa": PalaceGraphics(0x495D0, 0x24DD0),
    "Midoro": PalaceGraphics(0x4B5D0, 0x253B0),
    "Island": PalaceGraphics(0x535D0, 0x25990),
    "Maze": PalaceGraphics(0x555D0, 0x25F70),
    "Ocean": PalaceGraphics(0x575D0, 0x26550),
    "Hidden": PalaceGraphics(0x595D0, 0x26B30)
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