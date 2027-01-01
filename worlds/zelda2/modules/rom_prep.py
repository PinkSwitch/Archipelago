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
    rom.write_bytes(0x24DD0, rom.read_bytes(0x495D0, 0x5E0))  # Palace 1
    rom.write_bytes(0x253B0, rom.read_bytes(0x4B5D0, 0x5E0))  # Palace 2
    rom.write_bytes(0x25990, rom.read_bytes(0x535D0, 0x5E0))  # Palace 3
    rom.write_bytes(0x25F70, rom.read_bytes(0x555D0, 0x5E0))  # Palace 4
    rom.write_bytes(0x26550, rom.read_bytes(0x575D0, 0x5E0))  # Palace 5
    rom.write_bytes(0x26B30, rom.read_bytes(0x595D0, 0x5E0))  # Palace 6
    # Bank A------------------------------------
    rom.write_bytes(0x28010, rom.read_bytes(0x4CE10, 0x7C0))  # Great Palace enemies
    rom.write_bytes(0x287D0, rom.read_bytes(0x4D5D0, 0x5E0))  # Great Palace tiles
    rom.write_bytes(0x28DB0, rom.read_bytes(0x49090, 0x280) + rom.read_bytes(0x1DC10, 0x20))  # Horsehead/Helmethead
    rom.write_bytes(0x29050, rom.read_bytes(0x59090, 0x280))  # Rebonack/Barba

    rom.write_bytes(0x292D0, rom.read_bytes(0x55090, 0x280) + rom.read_bytes(0x24850, 0x20))  # Carock
    rom.write_bytes(0x29570, rom.read_bytes(0x57090, 0x280) + rom.read_bytes(0x56BB0, 0x60) +
                    rom.read_bytes(0x564F0, 0x40) + rom.read_bytes(0x56630, 0x40) +
                    rom.read_bytes(0x567D0, 0x80))  # Gooma
    # Bank B------------------------------------
    rom.write_bytes(0x2C010, rom.read_bytes(0x20B10, 0x40))  # Heart/Magic containers
    rom.write_bytes(0x2C050, rom.read_bytes(0x205F0, 0x40))  # Water of Life/Trophy
    rom.write_bytes(0x2C090, rom.read_bytes(0x214B0, 0x20))  # Child
