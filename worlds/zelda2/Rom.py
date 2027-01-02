import hashlib
import os
import Utils
from worlds.Files import APProcedurePatch, APTokenMixin, APTokenTypes, APPatchExtension
import typing
from .modules.rom_prep import copy_gfx, expand_rom
from .modules.patch_gfx import set_tunic_colors, randomize_palace_tiles, randomize_palace_palettes
from .modules.patch_ow import patch_overworld_modifications
from .modules.patch_locations import patch_fairies

world_version = "2.0"
hash_us = "88C0493FB1146834836C0FF4F3E06E45"  # Headerless hash
header = bytes.fromhex("4E 45 53 1A 10 00 12 00 00 00 00 00 00 00 00 00")  # The header that needs to be inserted


def patch_rom(world, rom):
    rom.name = f"{world.player}_{world.auth_id}"
    patch_name = bytearray(rom.name, "utf8")[:0x13]
    rom.write_bytes(0x3BF10, patch_name)  # Write in the player's name
    rom.write_bytes(0x3BF20, world_version.encode("ascii"))  # Write the patch version
    #  Options handling
    set_tunic_colors(world, rom)
    patch_overworld_modifications(world, rom)
    if world.options.faster_swamp_movement:
        rom.write_bytes(0x6BF, bytearray([0xA9, 0x00, 0xEA]))  # NOP out the slow swamp check

    rom.write_bytes(0x17AF3, bytearray([world.options.starting_attack.value,  # Write the starting stat values
                                        world.options.starting_magic.value,  # to file initialization
                                        world.options.starting_life.value]))

    rom.write_bytes(0x3D3B0, bytearray([world.options.starting_lives.value]))
    rom.write_bytes(0x3D3B1, bytearray([world.options.keep_exp_on_game_over.value]))
    rom.write_bytes(0x3D3B2, bytearray([world.options.better_respawn.value]))

    # These use the number of crystals to be SET. [6 - 6 required = set 0 crystals]
    rom.write_bytes(0x3D3B3, bytearray([6 - world.options.great_palace_crystals.value]))
    rom.write_bytes(0x3D3B4, bytearray([6 - world.options.dark_link_crystals.value]))

    rom.write_bytes(0x3D3B5, bytearray([world.options.shuffle_hidden_bottles.value]))
    rom.write_bytes(0x3D3B6, bytearray([world.options.add_boss_keys.value]))
    rom.write_bytes(0x3D3B7, bytearray([world.options.get_items_as_fairy.value]))

    if world.options.disable_lives:
        rom.write_bytes(0x1C2B, bytearray([0xCB, 0xCB]))  # Lives icon in the menu
        rom.write_bytes(0x2CDE, bytearray([0xA9, 0xFC, 0xEA]))  # Display line border instead of lives count

        rom.write_bytes(0x29A1, bytearray([0xF4]))  # X on the lives screen
        rom.write_bytes(0x3C3E4, bytearray([0xA9, 0x24, 0xEA, 0xEA]))  # Remove the lives screen counter
        rom.write_bytes(0x3CA54, bytearray([0xA9, 0x01, 0xEA]))  # Prevent the game from checking lives on death
    ######################################
    #  Set the Life spell to heal a random amount of life
    if world.options.randomize_life_spell_healing:
        healing_factor = world.random.randint(0x01, 0x0F) * 0x10
        rom.write_bytes(0xE7A, bytearray([healing_factor]))  # Set how much is restored by the Life spell
    #######################################
    #  Change the first elevator in Great Palace to connect to the one in the lava pits room
    if world.options.faster_great_palace:
        rom.write_bytes(0x1472C, bytearray([0xAA]))  # Entrance
        rom.write_bytes(0x147D5, bytearray([0x03]))  # And the return
    #######################################
    if world.options.shuffle_static_fairies:
        patch_fairies(rom)
    ######################################
    if world.options.randomize_palace_tiles:
        randomize_palace_tiles(world, rom)

    if world.options.randomize_palace_palettes:
        randomize_palace_palettes(world, rom)

    if world.options.disable_low_health_beep:
        rom.write_bytes(0x3D4E1, bytearray([0x4C, 0xF3, 0xD4]))  # Skip the code that plays this sound

    if world.options.no_exp_drain:
        rom.write_bytes(0x3D487, bytearray([0xA9, 0x00, 0xEA]))  # Always read the drained EXP count as 0

    rom.write_file("token_patch.bin", rom.get_token_binary())


class LocalRom(object):
    def __init__(self, file: bytes, name: typing.Optional[str] = None) -> None:
        self.file = bytearray(file)
        self.name = name

    def read_bytes(self, offset: int, length: int) -> bytes:
        return self.file[offset:offset + length]

    def write_bytes(self, offset: int, values) -> None:
        self.file[offset:offset + len(values)] = values

    def get_bytes(self) -> bytes:
        return bytes(self.file)


class Z2ProcPatch(APProcedurePatch, APTokenMixin):
    hash = hash_us
    game = "Zelda II: The Adventure of Link"
    patch_file_ending = ".apz2"
    result_file_ending = ".nes"
    name: bytearray
    procedure = [
        ("expand_rom_patch", []),
        ("apply_bsdiff4", ["z2_base.bsdiff4"]),
        ("copy_gfx_patch", []),
        ("apply_tokens", ["token_patch.bin"]),
        ("check_patch_version", [])
    ]

    @classmethod
    def get_source_data(cls) -> bytes:
        return get_base_rom_bytes()

    def write_bytes(self, offset: int, value: bytearray) -> None:
        self.write_token(APTokenTypes.WRITE, offset, bytes(value))

    def copy_bytes(self, source: int, amount: int, destination: int) -> None:
        self.write_token(APTokenTypes.COPY, destination, (amount, source))


class Z2PatchExtensions(APPatchExtension):
    game = "Zelda II: The Adventure of Link"

    @staticmethod
    def check_patch_version(caller: APProcedurePatch, rom: bytes) -> bytes:
        rom = LocalRom(rom)
        version_check = rom.read_bytes(0x3BF20, 0x20)
        version = version_check.rstrip(b"\x00")
        version = version.decode("ascii")
        if version != world_version:  # Installed world is different from generated world
            raise Exception(
                f"Error! this patch was generated on Zelda II APworld version: {version}, but installed APworld is version: {world_version}. " +
                f"Please use APWorld version {version} to patch your game.")
        return rom.get_bytes()

    @staticmethod
    def expand_rom_patch(caller: APProcedurePatch, rom: bytes) -> bytes:
        rom = LocalRom(rom)
        expand_rom(rom)
        return rom.get_bytes()

    @staticmethod
    def copy_gfx_patch(caller: APProcedurePatch, rom: bytes) -> bytes:
        rom = LocalRom(rom)
        copy_gfx(rom)
        return rom.get_bytes()


def read_headerless_nes_rom(rom: bytes) -> bytes:
    if rom[:4] == b"NES\x1A":
        return rom[16:]
    else:
        return rom


def get_base_rom_bytes(file_name: str = "") -> bytes:
    base_rom_bytes = getattr(get_base_rom_bytes, "base_rom_bytes", None)
    if not base_rom_bytes:
        file_name = get_base_rom_path(file_name)
        base_rom_bytes = read_headerless_nes_rom(bytes(open(file_name, "rb").read()))

        basemd5 = hashlib.md5()
        basemd5.update(base_rom_bytes)
        if hash_us != basemd5.hexdigest().upper():
            raise Exception('Supplied Base Rom does not match known MD5 for US release. '
                            'Get the correct game and version, then dump it')

        headered_rom = bytearray(base_rom_bytes)
        headered_rom = header + headered_rom
        setattr(get_base_rom_bytes, "base_rom_bytes", bytes(headered_rom))
        return bytes(headered_rom)

    return base_rom_bytes


def get_base_rom_path(file_name: str = "") -> str:
    from . import Z2World
    if not file_name:
        file_name = Z2World.settings.rom_file
    if not os.path.exists(file_name):
        file_name = Utils.user_path(file_name)
    return file_name
