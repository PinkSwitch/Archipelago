def patch_fairies(rom) -> None:
    #  Change the static Fairy objects into item spawners
    rom.write_bytes(0x4A28, bytearray([0x6D]))  # NW Cave exit
    rom.write_bytes(0x4A2A, bytearray([0xEE]))  # Isolated beach forest
    rom.write_bytes(0x8A3C, bytearray([0x6F]))  # East hyrule lake

    rom.write_bytes(0x108E1, bytearray([0xC1]))  # Parapa elevator, 7030
    rom.write_bytes(0x14921, bytearray([0x41]))  # G Palace elevator 2, 7071
    rom.write_bytes(0x1499C, bytearray([0xC1]))  # G Palace blocks, 70EC
    rom.write_bytes(0x149CA, bytearray([0xC1]))  # G Palace double bubble, 711A