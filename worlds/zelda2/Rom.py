import hashlib
import os
import Utils
from worlds.Files import APProcedurePatch, APTokenMixin, APTokenTypes, APPatchExtension
import struct
import typing
from .modules.rom_prep import copy_gfx, expand_rom

world_version = "2.0"
hash_us = "88C0493FB1146834836C0FF4F3E06E45"  # Headerless hash
header = bytes.fromhex("4E 45 53 1A 10 00 12 00 00 00 00 00 00 00 00 00")  # The header that needs to be inserted


def patch_rom(world, rom):
    rom.name = f"{world.player}_{world.auth_id}"
    patch_name = bytearray(rom.name, "utf8")[:0x13]

    # rom.write_bytes(0xDD20, patch_name)  # Write in the player's name
    # rom.write_bytes(0xDD10, world_version.encode("ascii"))  # Write the patch version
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
        #("check_patch_version", [])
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
        version_check = rom.read_bytes(0xDD10, 0x10)
        version = version_check.rstrip(b"\xFF")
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
