def patch_overworld_modifications(world, rom) -> None:
    if world.options.better_boots:
        #  Change all of the water tiles in West Hyrule to be boots-walkable tiles
        rom.write_bytes(0x052F0, bytearray([0x7D]))
        rom.write_bytes(0x052FE, bytearray([0xFD]))
        rom.write_bytes(0x052F3, bytearray([0xFD]))
        rom.write_bytes(0x052E4, bytearray([0x7D]))
        rom.write_bytes(0x052F4, bytearray([0x0D]))
        rom.write_bytes(0x052FF, bytearray([0xBD]))
        rom.write_bytes(0x05309, bytearray([0x3D]))
        rom.write_bytes(0x0530B, bytearray([0xFD]))
        rom.write_bytes(0x05315, bytearray([0xBD]))
        rom.write_bytes(0x0531E, bytearray([0xAD]))
        rom.write_bytes(0x05327, bytearray([0xAD]))
        rom.write_bytes(0x05330, bytearray([0x9D]))
        rom.write_bytes(0x0533B, bytearray([0x8D]))
        rom.write_bytes(0x052CB, bytearray([0x1D]))
        rom.write_bytes(0x05277, bytearray([0x2D]))
        rom.write_bytes(0x05281, bytearray([0x1D]))
        rom.write_bytes(0x0528B, bytearray([0x1D]))
        rom.write_bytes(0x05294, bytearray([0x2D]))
        rom.write_bytes(0x0529E, bytearray([0x9D]))
        rom.write_bytes(0x052A0, bytearray([0x0D]))
        rom.write_bytes(0x052B5, bytearray([0x3D]))
        rom.write_bytes(0x052AA, bytearray([0x3D]))
        rom.write_bytes(0x052C0, bytearray([0x2D]))
    ########################################
    if world.options.move_river_devil:
        rom.write_bytes(0x91F1, bytearray([0xCB, 0x39]))  # Extend the pathway below devil
        rom.write_bytes(0x91E4, bytearray([0x2D]))  # Change the river next to it to be Boots walkable
    ########################################
    if world.options.remove_early_boulder:
        rom.write_bytes(0x05199, bytearray([0x09]))  # Remove the boulder blocking the central part of W.Hyrule

    if world.options.death_mountain_shortcut:
        rom.write_bytes(0x531C, bytearray([0x29]))  # Add a path that cuts through DM