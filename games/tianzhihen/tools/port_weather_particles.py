"""Use named particle arrays in the rain and snow renderers."""

import re

from layout_ir import COMMENT
from port_events import replace_instructions
from port_scalar_globals import COMPARE_IMMEDIATE
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


WEATHER_PARTICLE_BINDINGS = {
    0xe0bf8: ("Rain", "swd_rain_particles", 0x400, (0xc8e20, 0xcea20)),
    0xe0c04: ("Snow", "swd_snow_particles", 0x600, (0xc921c,)),
}

RAIN_FIELDS = {
    -12: "x_subpixel", -10: "y", -8: "horizontal_step", -6: "fall_step",
    -4: "streak_length", -2: "lifetime", 0: "phase", 2: "active",
}
SNOW_FIELDS = {
    -6: "x_subpixel", -4: "y", -2: "horizontal_step", 0: "fall_step",
    2: "motion_mode", 4: "distance_remaining", 6: "phase", 8: "active",
}


def particle_fields(source, array, cursor, members):
    # The renderer's original record cursor survives calls in a saved register.
    # Keep the particle index in that register so it also survives reentry.
    operand = rf"\({cursor} ([+-]) (0x[0-9a-f]+)u\)"

    def field(sign, displacement):
        offset = int(displacement, 16) * (-1 if sign == "-" else 1)
        return f"{array}[{cursor}].{members[offset]}"

    def load(match):
        sign, direction, displacement = match.groups()
        member = field(direction, displacement)
        return f"(uint32_t)(int32_t)(int16_t){member}" if sign else f"(uint32_t){member}"

    source = re.sub(rf"LD(S?)16\({operand}\)", load, source)
    return re.sub(rf"ST16\({operand}, (r\d+)\)",
                  lambda m: f"{field(m[1], m[2])} = (uint16_t){m[3]}", source)


def port_weather_particles(lifted, module, got):
    regions = set()
    old_addresses = set()
    for slot, (symbol, _, size, pools) in WEATHER_PARTICLE_BINDINGS.items():
        entry = got[slot]
        if entry.symbol != symbol or entry.size != size or read_word(module.initial, entry.target, size):
            raise ValueError(f"Unexpected weather particle storage for {symbol}")
        aliases = {address for address in module.initial
                   if entry.target <= read_word(module.initial, address, 4) - module.base < entry.target + size}
        if aliases != {slot}:
            raise ValueError(f"Unexpected static weather particle references for {symbol}: {sorted(aliases)}")
        regions.update(((slot, 4), (entry.target, size)))
        displacement = (slot - SWD_GOT_BASE) & 0xffffffff
        old_addresses.update((slot, entry.target, displacement))
        for pool in pools:
            if read_word(module.initial, pool, 4) != displacement:
                raise ValueError(f"Unexpected weather particle literal at {pool:#x}")
            regions.add((pool, 4))

    path = lifted / "swd_funcs_029.c"
    source = path.read_text(encoding="utf-8")
    rain_start = source.index("/* _Z10RainScreenv */")
    snow_start = source.index("/* _Z10SnowScreenv */")
    end = source.index("/* _Z12DrawSpotViewv */")
    rain = replace_instructions(source[rain_start:snow_start], {
        **dict.fromkeys((0xc8bfe, 0xc8c0a, 0xc8c22, 0xc8c2a), ""),
        0xc8c1a: "r6 = 0;",
        0xc8c3c: "r1 = SWD_RAIN_PARTICLE_COUNT;",
        0xc8c3e: "r6 += 1u;",
    })
    snow = replace_instructions(source[snow_start:end], {
        **dict.fromkeys((0xc8e98, 0xc8eac, 0xc8ed0, 0xc8ed4), ""),
        0xc8ec8: "r11 = 0;",
        0xc8eee: "r6 = SWD_SNOW_PARTICLE_COUNT;",
        0xc8ef0: "r11 += 1u;",
    })
    rain = particle_fields(rain, "swd_rain_particles", "r6", RAIN_FIELDS)
    snow = particle_fields(snow, "swd_snow_particles", "r11", SNOW_FIELDS)
    if re.search(r"\b(?:LD\w*|ST\w*)\(\(r6 [+-]", rain) or re.search(r"\b(?:LD\w*|ST\w*)\(\(r11 [+-]", snow):
        raise ValueError("Unconverted weather particle field")
    definitions = ("SwdRainParticle swd_rain_particles[SWD_RAIN_PARTICLE_COUNT];\n"
                   "SwdSnowParticle swd_snow_particles[SWD_SNOW_PARTICLE_COUNT];\n\n")
    updated = source[:rain_start] + definitions + rain + snow + source[end:]
    write_changed(path, updated.encode("utf-8"))

    path = lifted / "swd_funcs_030.c"
    source = path.read_text(encoding="utf-8")
    # Both fills in the map initializer target the first 48 rain records.
    fill = "memset(swd_rain_particles, 0, 48 * sizeof(swd_rain_particles[0]));"
    updated = replace_instructions(source, {
        **dict.fromkeys((0xce04c, 0xce050, 0xce052, 0xce05e, 0xce060, 0xce070, 0xce072, 0xce074), ""),
        0xce062: f"r14 = B + 0xce067u; {fill}",
        0xce088: f"r14 = B + 0xce08du; {fill}",
    })
    write_changed(path, updated.encode("utf-8"))

    old = "|".join(f"{address:x}" for address in sorted(old_addresses))
    for path in lifted.glob("swd_funcs_*.c"):
        code = COMPARE_IMMEDIATE.sub("", COMMENT.sub("", path.read_text(encoding="utf-8")))
        if re.search(rf"\b0x0*(?:{old})u\b", code):
            raise ValueError(f"Old weather particle address in {path.name}")
    return regions
