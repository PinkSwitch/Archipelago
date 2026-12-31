def expand_rom(rom):
    #  Expands the original ROM, giving us more bank space to work with
    rom.write_bytes(0x40010, rom.read_bytes(0x20010, 0x20000))
    rom.write_bytes(0x3C010, rom.read_bytes(0x1C010, 0x4000))
    rom.write_bytes(0x1C010, bytes(0x20000))
    rom.write_bytes(0x2000A, rom.read_bytes(0x4000A, 6))
    rom.write_bytes(0x2400A, rom.read_bytes(0x4000A, 6))
    rom.write_bytes(0x2800A, rom.read_bytes(0x4000A, 6))
    rom.write_bytes(0x2C00A, rom.read_bytes(0x4000A, 6))
    rom.write_bytes(0x3000A, rom.read_bytes(0x4000A, 6))
    rom.write_bytes(0x3400A, rom.read_bytes(0x4000A, 6))
    rom.write_bytes(0x3800A, rom.read_bytes(0x4000A, 6))


def copy_gfx(rom):
    #  Copies GFX from their original place to elsewhere in ROM
    #  In order for this patch to work, the entire game was converted to CHR-RAM (so I can allocate dynamic graphics).
    #  As part of this, ALL original graphics need to be copied into PRG ROM so they can be set in memory.
    #  Do that here

    # Bank 7------------------------------------
    rom.write_bytes(0x1C010, rom.read_bytes(0x40010, 0x600))  # Link
    rom.write_bytes(0x1C610, rom.read_bytes(0x40D10, 0xAC0))  # Title Screen
    rom.write_bytes(0x1D0D0, rom.read_bytes(0x43BB0, 0x460))  # HUD/menu graphics
    rom.write_bytes(0x1D530, rom.read_bytes(0x42610, 0x700))  # Common objects
    rom.write_bytes(0x1DC30, rom.read_bytes(0x51010, 0xA00))  # Overworld
    # Bank 8------------------------------------
    rom.write_bytes(0x20010, rom.read_bytes(0x42D10, 0xEA0))  # West Hyrule
    rom.write_bytes(0x20EB0, rom.read_bytes(0x44D10, 0xEA0))  # East Hyrule
    rom.write_bytes(0x21D50, rom.read_bytes(0x46BB0, 0x1000))  # Town graphics
    rom.write_bytes(0x22D50, rom.read_bytes(0x46630, 0x40))  # Wise man anim frame 1
    rom.write_bytes(0x22D90, rom.read_bytes(0x46750, 0x40))  # Wise man anim frame 2
    rom.write_bytes(0x22DD0, rom.read_bytes(0x46B10, 0x20))  # Child NPC sprite
    rom.write_bytes(0x22DF0, rom.read_bytes(0x4ED10, 0xEA0))  # Ending
    # Bank 9------------------------------------
    rom.write_bytes(0x24010, rom.read_bytes(0x48C70, 0x420) + rom.read_bytes(0x49310, 0x2C0))  # Palace set A enemies
    rom.write_bytes(0x246F0, rom.read_bytes(0x54C70, 0x420) + rom.read_bytes(0x59310, 0x2C0))  # Palace set B enemies