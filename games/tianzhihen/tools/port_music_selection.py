"""Access the map and script music selection as native state."""

from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


MUSIC_SELECTION_SLOT = 0xe0b1c
MUSIC_SELECTION_BINDING = "swd_music_selection"
MUSIC_SELECTION_POOLS = (0xbfc04, 0xc1548, 0xc2e30, 0xc65e8, 0xcb974, 0xccf5c, 0xcebf0)


def port_music_selection(lifted, module, got):
    record = got[MUSIC_SELECTION_SLOT]
    if (record.symbol != "MusicFile" or record.size != 24
            or read_word(module.initial, record.target, record.size)):
        raise ValueError("Unexpected MusicFile storage")
    aliases = {address for address in module.initial
               if record.target <= read_word(module.initial, address, 4) - module.base < record.target + record.size}
    if aliases != {MUSIC_SELECTION_SLOT}:
        raise ValueError(f"Unexpected MusicFile aliases: {sorted(map(hex, aliases))}")
    for pool in MUSIC_SELECTION_POOLS:
        if read_word(module.initial, pool, 4) != (MUSIC_SELECTION_SLOT - SWD_GOT_BASE) & 0xffffffff:
            raise ValueError(f"Unexpected MusicFile displacement at {pool:#x}")

    changes = {
        "swd_funcs_027.c": {
            **dict.fromkeys((0xbf530, 0xbf53e, 0xc10ac, 0xc10b8, 0xc2562, 0xc2568), ""),
            0xbf54a: "r2 = swd_music_selection.map_mix_mode;",
            0xbf566: "swd_music_selection.script_mix_mode = r2;",
            0xbf568: "swd_music_selection.script_tracks[0] = r2;",
            0xbf56a: "swd_music_selection.script_tracks[1] = r2;",
            0xc10be: "swd_music_selection.script_tracks[0] = r3;",
            0xc10c2: "swd_music_selection.script_tracks[1] = r3;",
            0xc10dc: "r2 = swd_music_selection.script_tracks[0];",
            0xc10ea: "r0 = swd_music_selection.script_tracks[1];",
            0xc10f8: "r2 = swd_music_selection.script_tracks[1];",
            0xc1136: "swd_music_selection.script_mix_mode = r3;",
            0xc1148: "if (fn) { swd_music_selection.script_mix_mode = r3; }",
            0xc256c: "swd_music_selection.map_tracks[0] = r2;",
            0xc2570: "swd_music_selection.map_tracks[1] = r2;",
            0xc2574: "swd_music_selection.map_mix_mode = r2;",
        },
        "swd_funcs_028.c": {
            0xc64a4: "", 0xc64aa: "",
            0xc64b0: "r0 = swd_music_selection.script_tracks[0];",
            0xc64b2: "r2 = swd_music_selection.map_tracks[0];",
            0xc64be: "r2 = swd_music_selection.map_tracks[1];",
            0xc64c4: "r1 = swd_music_selection.script_tracks[1];",
        },
        "swd_funcs_029.c": {
            **dict.fromkeys((0xcb868, 0xcb872, 0xcb880, 0xcb8fe, 0xcb904, 0xcc74c,
                             0xcc766, 0xcc76a, 0xcc770, 0xcc772, 0xcc774, 0xcc778,
                             0xcc77c, 0xcc780), ""),
            0xcb876: "r1 = swd_music_selection.map_tracks[0];",
            0xcb88c: "swd_music_selection.map_tracks[0] = r3;",
            0xcb890: "swd_music_selection.map_tracks[1] = r2;",
            0xcb894: "swd_music_selection.map_mix_mode = r7;",
            # The original three-entry loop reads the script mode after the two track IDs.
            0xcb8a0: "r0 = r5 < 2 ? swd_music_selection.map_tracks[r5] : swd_music_selection.script_mix_mode;",
            0xcb8b0: "r2 = r5 < 2 ? swd_music_selection.map_tracks[r5] : swd_music_selection.script_mix_mode;",
            0xcb8da: "r1 = swd_music_selection.script_mix_mode;",
            0xcb8f0: "swd_music_selection.script_mix_mode = r5;",
            0xcb8f4: "swd_music_selection.script_tracks[0] = r5;",
            0xcb8f8: "swd_music_selection.script_tracks[1] = r5;",
            0xcb906: "swd_music_selection.map_tracks[0] = r2;",
            0xcb908: "swd_music_selection.map_tracks[1] = r2;",
            0xcb930: "r1 = swd_music_selection.map_tracks[1];",
            0xcb946: "r1 = swd_music_selection.script_mix_mode;",
            0xcb95e: "swd_music_selection.script_mix_mode = r3;",
            0xcb962: "swd_music_selection.script_tracks[0] = r3;",
            0xcb966: "swd_music_selection.script_tracks[1] = r3;",
            0xcc76c: "swd_music_selection = (SwdMusicSelection){0};",
        },
        "swd_funcs_030.c": {
            **dict.fromkeys((0xceb6c, 0xceb90, 0xceb96, 0xceb98, 0xceb9a, 0xceb9c, 0xceb9e), ""),
            0xceb94: "swd_music_selection = (SwdMusicSelection){0};",
        },
    }
    for file, edits in changes.items():
        path = lifted / file
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        if '#include "swd_media.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n#include "swd_media.h"\n', 1)
        write_changed(path, source.encode("utf-8"))
    return {(MUSIC_SELECTION_SLOT, 4), (record.target, record.size), *((pool, 4) for pool in MUSIC_SELECTION_POOLS)}
