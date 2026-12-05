"""Recover standalone objects with nonescaping addresses and fixed-width accesses."""

from collections import defaultdict, deque
import re
import sqlite3
import struct

from layout_ir import COMMENT, OPERATION, PC, split_arguments
from port_scalar_aliases import address_aliases
from port_static_branches import read_word
from scan_layouts import SCHEMA, function_bodies, scan
from source_inputs import HERE, SWD_GOT_BASE, write_changed


# These symbols have only fixed-width accesses to the standalone object. The
# GOT definition supplies their original addresses, sizes, and initial bytes.
INTEGERS = frozenset("""
    protiscrk __lzo_init_done pxla gmask pxlb bmask rmask g_r_shift r_r_shift
    Mask5 iPicTop iPicLeft ColorSlot ShadowConst inEvent __DebugText __NC_View
    lastTime bCount PrevMagicType bWinMenu mItem_Flag Menu_Posx BgPosY bgmove
    fightcount bgtop objectstep zScroll BgPosZ FlashRate LuckAllCount DeathCount
    DeathCount1 Trainer TargetRole BgDark TargetRole1 MsgId isGetCommand1
    isGetCommand2 LockDown BgActive ShowGhit ShowGhit1 isHit2 isMove CanFlip
    rCount Read_Next pcc GhostTarget MaxMagicDelay MaxCountTime isMoveScreen
    sMove sMoveCount ScrollOn StartTime Wait2Command PreActRole GetHitMan
    isTrainSpell sx sy tx ty gig_random_pos_reg mousexz bmpDstIdx bmpOrgIdx
    bmpDstIdxa bmpOrgIdxa ScrIdxTemp psChoosable keyreg BMBASEdif BMBASEreg
    ghKeyreg ghlv2_show PvSort WordTypeSpeedLow HALT_INP WordsTypeSpeedLow
    SpotViewDestX GammaEffFrames PlayTerminate sDW1 performance Debugtrace
    gSSPtr RoleAmbientBaseB gStreamFadeTemp MechuAniFrame gWordSpeed lastFrameTick
    Phase2 ShadowPal b_r_shift difSrc iYSignVal iYOrgLine iPicRight iPicBottom
    rFix gFix RUNset hFiletoMapping fPTR DeathHitMan CacheMode
    g_NODE_POOL_num g_NODE_POOL_num_max g_NODE_POOL_num_max_count PrevTime mLayerInc gMapLayCycle
    ScrnLeft ScrnTop ScrnWidth ScrnHeight MapMusicMode tDelay gMapTransferFlag LimitTimeLimit2 gWordColor
    rres PackPal PackKey ShadowKey TransPal
""".split())
POINTERS = frozenset("""
    SCR_start parlePhasePtr8 DrawDestBottom g_NODE_POOL hFight ltObj
    MonsterBlendTable bmpOrg gSimScreen mlst SCR_end StockList
""".split())
FLOATS = frozenset({"CurePoint"})
CONSTANTS = {
    "fileIOMapPointer": ("swd_unmapped_file_io", 0xffffffff),
    "SysWidth": ("swd_system_width", 640),
    "SysHeight": ("swd_system_height", 480),
}
ARRAY_ELEMENTS = {
    "mcolor": 2,
    "LimitTime2": 4,
    "LimitTime": 4,
}
CLIP_RECT_FIELDS = {"ScrnLeft": "x", "ScrnTop": "y", "ScrnWidth": "width", "ScrnHeight": "height"}
SCALAR_GLOBALS = {
    **{symbol: "swd_" + symbol.lstrip("_") for symbol in INTEGERS | POINTERS | FLOATS | ARRAY_ELEMENTS.keys()},
    **{symbol: name for symbol, (name, _) in CONSTANTS.items()},
    **{symbol: f"swd_clip_rect.{field}" for symbol, field in CLIP_RECT_FIELDS.items()},
}

REGISTERS = {f"r{i}": 1 << i for i in range(15)}
ALL_REGISTERS = sum(REGISTERS.values())
REGISTER = re.compile(r"\br(?:1[0-4]|[0-9])\b")
DEFINITION = re.compile(r"\b(r(?:1[0-4]|[0-9])) =(?![=])")
JUMP = re.compile(r"\bgoto (L_[\da-f]+|L_exit)\b")
LABEL = re.compile(r"^\s*(L_[\da-f]+|L_exit):")
SETUP = re.compile(r"r\d+ = (?:\(B \+ (0x[\da-f]+)u\)\s*|(0x[\da-f]+)u);")
TRANSFER = re.compile(r"\b(?:CALLX?|EXIT|UNSUP|SVC|RC_SYNC_OUT)\(")
DIRECT_CALL = re.compile(
    r"r14 = B \+ 0x[0-9a-f]+u; CALL\((swd_f_[0-9a-f]+), B \+ (0x[0-9a-f]+)u, B \+ 0x[0-9a-f]+u\);")
STATE_CONTEXT = re.compile(r"\brc_(?:set_pc\(s, npc\)|memory_offset\(s, )")
OPAQUE_CONTROL = re.compile(r"\b(?:s|do|for|while|return|RC_SYNC_IN)\b|\b(?:if|switch)\b[^\n]*\{[ \t]*$")
CONDITIONAL = re.compile(r"\b(?:if|switch)\b")
PREDICATED_ASSIGN = re.compile(r"if \((.*)\) \{ (r\d+) = (r\d+|0x[0-9a-f]+u); \}")
COMPLEMENTARY_FLAGS = {
    frozenset(("fn==fv", "fn!=fv")),
    frozenset(("fz", "!fz")),
    frozenset(("fc", "!fc")),
    frozenset(("fn", "!fn")),
    frozenset(("!fz&&fn==fv", "fz||fn!=fv")),
    frozenset(("fc&&!fz", "!fc||fz")),
}
ARITHMETIC_OPERAND = re.compile(r"[rB0-9a-fx+() <>*u-]+")
COMPARE_IMMEDIATE = re.compile(r"^\s*\(void\)ADDS\(r\d+, 0x[0-9a-f]+u, 1\);$", re.M)

SCALAR_ADDRESS_SETUPS = {
    "swd_funcs_000.c": {
        # The archived cFILE mapping uses the original unmapped sentinel.
        0x2ea18: "r3 = 0xb0aa6u;",
        0x2ea1a: "r3 = r3 + (B + 0x2ea1eu);",
    },
    "swd_funcs_001.c": {
        0x2ecc8: "r3 = 0xb07f4u;",
        0x2eccc: "r3 = r3 + (B + 0x2ecd0u);",
        # The PC-relative pairs in the packed-image readers are overwritten
        # by the named key value. BlendIt has no register return value.
        0x318b6: "r4 = 0xadc76u;",
        0x318ba: "r4 = r4 + (B + 0x318beu);",
        0x31918: "r3 = 0xadc12u;",
        0x3191e: "r3 = r3 + (B + 0x31922u);",
        0x31a5c: "r3 = 0xadaceu;",
        0x31a62: "r3 = r3 + (B + 0x31a66u);",
        0x31bde: "r5 = (B + 0x109754u) ;",
        0x31be8: "ST32((sp + 0x4u), r5);",
        0x31bf4: "r0 = LD32((sp + 0x4u));",
        0x31c20: "r0 = 0xffffe89cu;",
        0x31c2e: "r3 = (B + 0x10977cu) ;",
        0x31ca2: "r3 = 0xad88au;",
        0x31ca6: "r3 = r3 + (B + 0x31caau);",
        0x31e1a: "r3 = 0xad712u;",
        0x31e1e: "r3 = r3 + (B + 0x31e22u);",
        # The palette initializer reuses SP+0xc for three addresses. Each
        # save and reload only feeds one of the stores replaced below.
        0x323d4: "r8 = 0xffffe8fcu;",
        0x323e6: "r8 = (B + 0x1097f0u) ;",
        0x32404: "r0 = r8;",
        0x3240a: "r3 = 0xffffe85cu;",
        0x3241c: "r3 = (B + 0x1097ecu) ;",
        0x32420: "r12 = 0xffffe868u;",
        0x3242c: "ST32((sp + 0xcu), r3);",
        0x32434: "r3 = LD32((sp + 0xcu));",
        0x32436: "r7 = 0xffffe900u;",
        0x32444: "r0 = (B + 0x1097e4u) ;",
        0x3244c: "ST32((sp + 0xcu), r0);",
        0x3244e: "r8 = LD32((sp + 0xcu));",
        0x3245c: "r7 = (B + 0x1097d8u) ;",
        0x3245e: "ST32((sp + 0xcu), r7);",
        0x32460: "r8 = LD32((sp + 0xcu));",
    },
    "swd_funcs_002.c": {
        # The early clip returns discard their address temporaries in the
        # volatile registers. The continuations use the loaded values.
        0x33c54: "r12 = 0xffffe99cu;",
        0x33ca2: "r2 = (B + 0x109f04u) ;",
        0x33cb6: "r12 = 0xffffe9b0u;",
        0x33cc0: "r2 = (B + 0x109f10u) ;",
        0x33cc8: "r2 = (B + 0x109f0cu) ;",
        0x33cd2: "r2 = (B + 0x10dbc4u) ;",
        0x344b2: "r2 = (B + 0x109f0cu) ;",
        0x344ba: "r2 = (B + 0x10dbc4u) ;",
        0x34d10: "r3 = 0xffffe9acu;",
        0x34d14: "r3 = (B + 0x10dbc4u) ;",
        # InitializeDrawKernel leaves its unused width displacement in r12.
        0x35502: "r12 = 0xffffead4u;",
        # These viewport setters return through r0 or return void.
        0x355e6: "r12 = 0xffffe9b8u;",
        0x355ec: "r1 = (B + 0x10dbc8u) ;",
        0x355f2: "r1 = (B + 0x10dbc4u) ;",
        0x355fc: "r3 = (B + 0x10dbc0u) ;",
        0x35650: "r12 = 0xffffe9b4u;",
        0x3566e: "r12 = 0xffffe9b8u;",
        0x35688: "r2 = (B + 0x10dbc0u) ;",
        0x3937e: "r2 = (B + 0x109f0cu) ;",
        0x3938a: "r2 = (B + 0x10dbc4u) ;",
    },
    "swd_funcs_006.c": {
        # The free-list operations keep the count addresses in registers
        # across allocation, release, and linked-list updates.
        0x4ebdc: "r5 = 0x90cc0u;",
        0x4ebec: "r5 = r5 + (B + 0x4ebf0u);",
        0x4ebee: "r5 = (B + 0x114a48u) ;",
        0x4ec18: "r2 = 0x90c90u;",
        0x4ec1c: "r3 = 0x90c8eu;",
        0x4ec20: "r2 = r2 + (B + 0x4ec24u);",
        0x4ec22: "r2 = (B + 0x114a44u) ;",
        0x4ec26: "r3 = r3 + (B + 0x4ec2au);",
        0x4ec28: "r3 = (B + 0x114a40u) ;",
        0x4ec48: "r1 = 0xffffebd8u;",
        0x4ec4c: "r4 = (B + 0x114a48u) ;",
        0x4ec9c: "r2 = 0xffffebd8u;",
        0x4eca0: "r3 = (B + 0x114a48u) ;",
        0x4ecce: "r0 = 0xffffebd8u;",
        0x4ecd0: "r1 = 0xffffebdcu;",
        0x4ecda: "r3 = (B + 0x114a48u) ;",
        0x4ece2: "r1 = (B + 0x114a44u) ;",
        0x4ed06: "r3 = 0x90ba0u;",
        0x4ed0c: "r3 = r3 + (B + 0x4ed10u);",
        0x4ed0e: "r3 = (B + 0x114a48u) ;",
    },
    "swd_funcs_007.c": {
        0x51f98: "r3 = 0x8d99au;",
        0x51f9a: "r3 = r3 + (B + 0x51f9eu);",
        0x51f9c: "r3 = (B + 0x1150ecu) ;",
        0x51fa8: "r3 = 0x8d98au;",
        0x51faa: "r3 = r3 + (B + 0x51faeu);",
        0x51fac: "r3 = (B + 0x1150ecu) ;",
    },
    "swd_funcs_011.c": {
        0x69a80: "r3 = 0xfffff48cu;",
        0x69a82: "r1 = 0xfffff490u;",
        0x69a86: "r3 = (B + 0x12cdf0u) ;",
        0x69a8a: "r3 = (B + 0x12cdf4u) ;",
    },
    "swd_funcs_014.c": {
        # The color packer neither uses r5 nor passes it to another call.
        # Message initialization restores r5 from its own frame before exit.
        0x79cb4: "r3 = 0xfffff558u;",
        0x79cba: "r5 = (B + 0x19129cu) ;",
        # The dialogue renderer reloads DT_PLTGOT from its frame at 79f18.
        0x79f16: "r3 = 0xfffff558u;",
        0x79f1a: "r3 = LD32((r4 + r3));",
        0x7a3fe: "r3 = 0x65e48u;",
        0x7a404: "r3 = r3 + (B + 0x7a408u);",
        0x7a406: "r3 = (B + 0xe6438u) ;",
        0x7a450: "r3 = 0x65dfau;",
        0x7a452: "r3 = r3 + (B + 0x7a456u);",
        0x7a454: "r3 = (B + 0xe6438u) ;",
    },
    "swd_funcs_015.c": {
        # The caller keeps the address of DeathHitMan in r6 across the random roll.
        0x7fb50: "r6 = 0x60792u;",
        0x7fb56: "r6 = r6 + (B + 0x7fb5au);",
        0x7fb58: "r6 = (B + 0x191494u) ;",
    },
    "swd_funcs_020.c": {
        # The flag editor keeps the address in r6. The draw path copies it
        # from r9 through r2 to r11 across its drawing calls.
        0x98d60: "r3 = 0xfffff680u;",
        0x98d62: "r6 = (B + 0x191b00u) ;",
        0x98e38: "r3 = 0xfffff680u;",
        0x98e3a: "r6 = (B + 0x191b00u) ;",
        0x98ea4: "r9 = 0x474a4u;",
        0x98eb0: "r9 = r9 + (B + 0x98eb4u);",
        0x98eb2: "r9 = (B + 0x191b00u) ;",
        0x98eec: "r2 = r9;",
        0x98f04: "r11 = r2;",
    },
    "swd_funcs_021.c": {
        # The conditional use of r3 is paired with its conditional overwrite.
        0x9faf4: "r3 = (B + 0x10dbccu) ;",
    },
    "swd_funcs_028.c": {
        # FlagON consumes r0 and uses r1-r3. The timer setup restores r5
        # before the tail call that sets the second flag.
        0xc3c70: "r5 = 0xfffffe94u;",
        0xc3c80: "r5 = (B + 0xebac0u) ;",
    },
    "swd_funcs_029.c": {
        0xc9e78: "r3 = 0xffffff34u;",
        0xc9e7c: "r3 = (B + 0x1945c0u) ;",
        0xc9e9c: "r0 = 0xffffff38u;",
        0xc9ea4: "r4 = (B + 0xe1a34u) ;",
    },
    "swd_funcs_030.c": {
        0xce150: "r3 = 0xffffff38u;",
        0xce15e: "r3 = (B + 0xe1a34u) ;",
        0xce2ae: "r3 = 0xffffff34u;",
        0xce2be: "r3 = (B + 0x1945c0u) ;",
    },
}
SCALAR_RETIRED_POOLS = {
    0x2eb2c: 0xb0aa6, 0x2ed88: 0xb07f4,
    0x3161c: 0xffffe85c, 0x31628: 0xffffe868, 0x318a0: 0xffffe85c, 0x318a8: 0xffffe868,
    0x31914: 0xadc76, 0x31a58: 0xadc12, 0x31ba4: 0xadace, 0x31c74: 0xffffe89c,
    0x31f98: 0xad88a, 0x31f9c: 0xad712,
    0x3292c: 0xffffe8fc, 0x32930: 0xffffe85c, 0x32934: 0xffffe868, 0x32938: 0xffffe900,
    0x34204: 0xffffe99c, 0x34218: 0xffffe9b0, 0x35090: 0xffffe9ac, 0x35628: 0xffffe9b8,
    0x356b4: 0xffffe9b4, 0x356bc: 0xffffe9b8,
    0x3555c: 0xffffead4, 0x35564: 0xffffead8, 0x35614: 0xffffead4, 0x35618: 0xffffead8,
    0x356ac: 0xffffead4, 0x356b0: 0xffffead8,
    0x4ec34: 0x90cc0, 0x4ec38: 0x90c90, 0x4ec3c: 0x90c8e, 0x4ec88: 0xffffebd8,
    0x4ecf8: 0xffffebd8, 0x4ecfc: 0xffffebdc, 0x4ed28: 0x90ba0,
    0x51fa4: 0x8d99a, 0x51fb4: 0x8d98a,
    0x69d34: 0xfffff48c, 0x69d38: 0xfffff490, 0x79d08: 0xfffff558, 0x7a1a0: 0xfffff558,
    0x7a448: 0x65e48, 0x7a45c: 0x65dfa,
    0x7fbcc: 0x60792, 0x98e94: 0xfffff680, 0x98fd4: 0x474a4, 0x9e5a0: 0xffffead8,
    0xbef24: 0xffffead8, 0xc08c8: 0xffffead8,
    0xc3ca8: 0xfffffe90, 0xc3cb0: 0xfffffe94, 0xc4980: 0xffffead4, 0xc4984: 0xffffead8,
    0xca0f4: 0xffffff34, 0xca0fc: 0xffffff38,
    0xcea44: 0xffffff38, 0xcea7c: 0xffffff34,
}
FLOAT_VALUE_EDITS = {
    0x7a408: ("{ uint32_t a_ = (r3 + 0x0u); s->ext[15] = LD32(a_ + 0u); }", "SFS(15, swd_CurePoint);"),
    0x7a456: ("ST32((r3 + 0x0u), r0);", "swd_CurePoint = swd_float_from_word(r0);"),
}
EXPLICIT_VALUE_EDITS = {
    0x32408: ("swd_convert_pixels(m + r0, r1);", "swd_convert_pixels(&swd_ShadowKey, r1);"),
    # The dialogue markup supplies an index parsed by swd_text_atoi. The
    # first color is the ordinary text color for an out-of-range index.
    0x79f1c: ("r3 = LD16((r3 + (r0 << 1)));", "r3 = swd_mcolor[r0 < 4u ? r0 : 0u];"),
}


def register_bits(names):
    bits = 0
    for name in names:
        bits |= REGISTERS[name]
    return bits


def live_registers(lines, setups, call_inputs):
    labels = {label[1]: i for i, line in enumerate(lines) if (label := LABEL.match(line))}
    predecessors = [[] for _ in lines]
    live_in = [0] * len(lines)
    steps = []
    statements = [COMMENT.sub("", line).strip() for line in lines]
    for i, statement in enumerate(statements):
        uses = register_bits(REGISTER.findall(DEFINITION.sub("", statement)))
        conditional = CONDITIONAL.search(statement)
        defines = 0 if conditional else register_bits(DEFINITION.findall(statement))
        if i + 1 < len(statements) and (first := PREDICATED_ASSIGN.fullmatch(statement)):
            second = PREDICATED_ASSIGN.fullmatch(statements[i + 1])
            if second and first[2] == second[2] and first[2] not in (first[3], second[3]):
                conditions = frozenset(re.sub(r"[()\s]", "", match[1]) for match in (first, second))
                if conditions in COMPLEMENTARY_FLAGS:
                    # The same flags govern both assignments, so every path
                    # through the pair overwrites the old register value.
                    defines |= REGISTERS[first[2]]
        if TRANSFER.search(statement):
            call = DIRECT_CALL.fullmatch(statement)
            inputs = call_inputs.get((call[1], int(call[2], 16)), ALL_REGISTERS) if call else ALL_REGISTERS
            uses |= inputs & ~defines
        edges = {labels[label] for label in JUMP.findall(statement) if label in labels}
        if i + 1 < len(lines) and (conditional or not (edges or "EXIT(" in statement or "return;" in statement)):
            edges.add(i + 1)
        for successor in edges:
            predecessors[successor].append(i)
        steps.append((uses, defines, edges))

    work = deque(reversed(range(len(lines))))
    while work:
        i = work.popleft()
        uses, defines, edges = steps[i]
        live_out = 0
        for successor in edges:
            live_out |= live_in[successor]
        required = uses | (live_out & ~defines)
        if i in setups and not live_out & defines:
            required = live_out
        if required != live_in[i]:
            live_in[i] = required
            work.extend(predecessors[i])
    return live_in, steps, labels


def dead_setups(lines, setups, call_inputs=None):
    """Check address definitions after their indexed consumers have been replaced."""
    live_in, steps, _ = live_registers(lines, setups, call_inputs or {})
    return {i for i in setups if all(not live_in[n] & steps[i][1] for n in steps[i][2])}


def bound_call_inputs(lifted):
    # Start at the function's direct entry, below its entry dispatch. A
    # register that remains observable at any exit stays live at that entry.
    # Only analyze the generated control flow the liveness pass recognizes.
    entries = {}
    for path in sorted(lifted.glob("swd_funcs_*.c")):
        source = path.read_text(encoding="utf-8")
        for name, entry, _, body in function_bodies(enumerate(source.splitlines(), 1)):
            start = next((i for i, (_, line) in enumerate(body) if line.startswith(f"L_{entry:x}:")), None)
            if start is None:
                continue
            lines = [line for _, line in body[start:]]
            text = STATE_CONTEXT.sub("", COMMENT.sub("", "\n".join(lines)))
            if not OPAQUE_CONTROL.search(text):
                entries[(name, entry | 1)] = lines
    inputs = {}
    # Use the first pass's explicit input bounds at nested direct calls. The
    # caller's own liveness still assumes it can observe post-call values.
    for _ in range(2):
        known = {}
        for (name, entry), lines in entries.items():
            live_in, _, labels = live_registers(lines, {}, inputs)
            start = labels.get(f"L_{entry & ~1:x}")
            if start is not None and live_in[start] != ALL_REGISTERS:
                known[name, entry] = live_in[start]
        inputs = known
    return inputs


def direct_access(line, accesses):
    masked = COMMENT.sub(lambda comment: " " * len(comment[0]), line)
    changes = []
    after = 0
    for op, raw, symbol, width, shift, object_width, index in accesses:
        match = next((match for match in OPERATION.finditer(masked, after)
                      if match[1] == op and split_arguments(masked, match.end())[0] == raw), None)
        if match is None:
            raise ValueError(f"Changed {symbol} access: {line.strip()}")
        args = split_arguments(masked, match.end())
        after = match.end()
        depth = 1
        while depth:
            depth += (masked[after] == "(") - (masked[after] == ")")
            after += 1
        name = SCALAR_GLOBALS[symbol]
        if index is not None:
            name = f"{name}[{index}]"
        if op.startswith("ST"):
            value = args[-1]
            if symbol in POINTERS:
                value = f"swd_game_pointer(m, {value})"
            text = f"{name} = {value}"
        elif symbol in POINTERS:
            text = f"({name} ? rc_memory_offset(s, {name}) : 0u)"
        else:
            text = f"({name} >> {shift}u)" if shift else name
            if op.startswith("LDS"):
                text = f"(uint32_t)(int32_t)(int{width * 8}_t){text}"
            elif width < 4:
                narrowed = f"(uint{width * 8}_t){text}" if width != object_width else text
                text = f"(uint32_t){narrowed}"
        changes.append((match.start(), after, text))
    for start, end, text in reversed(changes):
        line = line[:start] + text + line[end:]
    return line


def port_scalar_globals(lifted, image_path, module, got):
    objects = {record.symbol: (slot, record) for slot, record in got.items() if record.symbol in SCALAR_GLOBALS}
    if objects.keys() != SCALAR_GLOBALS.keys():
        raise ValueError(f"Missing scalar definitions: {sorted(SCALAR_GLOBALS.keys() - objects.keys())}")
    targets = {offset: name for name, (_, record) in objects.items()
               for offset in range(record.target, record.target + record.size)}
    literals = {(slot - SWD_GOT_BASE) & 0xffffffff: name for name, (slot, _) in objects.items()}
    regions = {(slot, 4) for slot, _ in objects.values()} | {(r.target, r.size) for _, r in objects.values()}
    for pool, value in SCALAR_RETIRED_POOLS.items():
        if read_word(module.initial, pool, 4) != value:
            raise ValueError(f"Changed scalar address literal at {pool:#x}")
        regions.add((pool, 4))
    old_addresses = targets.keys() | literals.keys() | {slot for slot, _ in objects.values()}
    address_literals = "|".join(f"{address:x}" for address in sorted(old_addresses))
    stale = re.compile(rf"\b0x0*(?:{address_literals})[uUlL]*\b", re.I)

    with sqlite3.connect(":memory:") as db:
        db.executescript(SCHEMA)
        scan(db, image_path, lifted, trace_got_frames=True)
        accesses = defaultdict(lambda: defaultdict(list))
        float_edits = defaultdict(dict)
        declarations = []
        definitions = []
        clip_rect = {}
        references = defaultdict(set)
        for address in module.initial:
            value = read_word(module.initial, address, 4) - module.base
            if symbol := targets.get(value):
                references[symbol].add(address)
        for symbol, (slot, record) in sorted(objects.items(), key=lambda item: item[1][0]):
            offset, width = record.target, record.size
            element = ARRAY_ELEMENTS.get(symbol, width)
            if (record.kind != "OBJECT" or element not in (1, 2, 4) or not width
                    or width % element or references[symbol] != {slot}):
                raise ValueError(f"Unexpected storage or alias of {symbol}")
            name = SCALAR_GLOBALS[symbol]
            init = read_word(module.initial, offset, width)
            if symbol in POINTERS and (init or width != 4):
                raise ValueError(f"Unexpected pointer initializer for {symbol}")
            if symbol in FLOATS:
                if width != 4:
                    raise ValueError(f"Unexpected float width for {symbol}")
                c_type = "float"
                value = struct.unpack("<f", init.to_bytes(4, "little"))[0].hex() + "f"
            elif symbol in POINTERS:
                c_type, value = "uint8_t*", "0"
            elif symbol in CONSTANTS:
                if width != 4 or init != CONSTANTS[symbol][1]:
                    raise ValueError(f"Unexpected constant initializer for {symbol}")
                c_type, value = "const uint32_t", f"{init:#x}u"
            elif symbol in ARRAY_ELEMENTS:
                c_type = f"uint{element * 8}_t"
                elements = [read_word(module.initial, offset + i, element) for i in range(0, width, element)]
                value = "{" + ", ".join(f"{item:#x}u" for item in elements) + "}" if any(elements) else "{0}"
                name += f"[{width // element}]"
            else:
                c_type, value = f"uint{width * 8}_t", f"{init:#x}u"
            if symbol in CLIP_RECT_FIELDS:
                clip_rect[CLIP_RECT_FIELDS[symbol]] = value
            else:
                declarations.append(f"extern {c_type} {name};")
                definitions.append(f"{c_type} {name} = {value};")
            rows = db.execute("""
                SELECT m.rowid,f.file,m.line,m.pc,m.offset,m.width,m.operation,m.raw_address
                FROM memory m JOIN functions f USING (function)
                WHERE m.origin = 'module' AND m.offset < ? AND m.offset + m.width > ?
                ORDER BY f.file,m.line,m.rowid
            """, (offset + width, offset)).fetchall()
            if not rows:
                raise ValueError(f"Missing scalar access to {symbol}")
            for order, file, line, pc, address, size, op, raw in rows:
                if symbol in CONSTANTS and op != "LD32":
                    raise ValueError(f"Unexpected use of immutable {symbol} at {pc:#x}")
                array = symbol in ARRAY_ELEMENTS
                relative = address - offset
                index = relative // element if array else None
                exact = (0 <= relative < width and relative % element == 0 and size == element
                         if array else relative == 0 and size == width)
                if symbol in FLOATS:
                    if not exact or pc not in FLOAT_VALUE_EDITS:
                        raise ValueError(f"Unexpected float access to {symbol} at {pc:#x}")
                    float_edits[file][line] = (pc, *FLOAT_VALUE_EDITS[pc])
                    continue
                narrow_read = (symbol in INTEGERS and op.startswith("LD") and offset <= address
                               and address + size <= offset + width)
                if (not (exact or narrow_read) or not re.fullmatch(r"(?:LDS?|ST)(?:8|16|32)", op)
                        or not ARITHMETIC_OPERAND.fullmatch(raw)):
                    raise ValueError(f"Unexpected {symbol} access at {pc:#x}")
                accesses[file][line].append((order, op, raw, symbol, size, 0 if array else relative * 8, element, index))

    entries_by_function = defaultdict(set)
    for address, (name, _) in module.entries.items():
        entries_by_function[name].add(address & ~1)
    call_inputs = bound_call_inputs(lifted)
    pending_value_edits = EXPLICIT_VALUE_EDITS.copy()
    for path in sorted(lifted.glob("swd_funcs_*.c")):
        source = path.read_text(encoding="utf-8")
        lines = source.splitlines(keepends=True)
        replacements = accesses.get(path.name, {})
        for line, operations in replacements.items():
            lines[line - 1] = direct_access(lines[line - 1], (item[1:] for item in sorted(operations)))
        for line, (pc, expected, replacement) in float_edits.get(path.name, {}).items():
            if lines[line - 1] != f"  /*{pc:x}*/ {expected}\n":
                raise ValueError(f"Changed scalar float access at {pc:#x}")
            lines[line - 1] = f"  /*{pc:x}*/ {replacement}\n"
        explicit_edits = 0
        for index, line in enumerate(lines):
            if (match := PC.match(line.lstrip())) and (pc := int(match[1], 16)) in pending_value_edits:
                expected, replacement = pending_value_edits.pop(pc)
                if COMMENT.sub("", line).strip() != expected:
                    raise ValueError(f"Changed explicit value access at {pc:#x}")
                lines[index] = f"  /*{pc:x}*/ {replacement}\n"
                explicit_edits += 1
        if known_setups := SCALAR_ADDRESS_SETUPS.get(path.name):
            pending = known_setups.copy()
            for index, line in enumerate(lines):
                if (match := PC.match(line.lstrip())) and (pc := int(match[1], 16)) in pending:
                    if COMMENT.sub("", line).strip() != pending.pop(pc):
                        raise ValueError(f"Changed scalar address instruction at {pc:#x}")
                    lines[index] = ""
            if pending:
                raise ValueError(f"Missing scalar address instructions: {sorted(map(hex, pending))}")
        numbered = ((i, line.rstrip("\n")) for i, line in enumerate(lines, 1))
        original = source.splitlines()
        for function, entry, _, body in function_bodies(numbered):
            setups = {}
            for i, (_, line) in enumerate(body):
                if match := SETUP.fullmatch(COMMENT.sub("", line).strip()):
                    symbol = (targets if match[1] else literals).get(int(match[1] or match[2], 16))
                    if symbol:
                        setups[i] = symbol
            if setups:
                text = [line for _, line in body]
                unused = dead_setups(text, setups, call_inputs)
                if setups.keys() != unused:
                    old_body = [(number, original[number - 1]) for number, _ in body]
                    copies, stores = address_aliases(module, entry, entries_by_function[function],
                                                    old_body, targets, literals)
                    for i, (number, _) in enumerate(body):
                        if number in copies:
                            setups[i] = copies[number]
                        if number in stores:
                            text[i] = ""
                            lines[number - 1] = ""
                    unused = dead_setups(text, setups, call_inputs)
                if setups.keys() != unused:
                    live = [f"{setups[i]} at {body[i][1].strip()}"
                            for i in sorted(setups.keys() - unused)]
                    raise ValueError(f"Remaining scalar addresses in {function}: {live}")
                for i in unused:
                    lines[body[i][0] - 1] = ""
        updated = "".join(lines)
        # A discarded ADDS result updates only flags. Its immediate cannot
        # contribute to a later address calculation.
        code = COMPARE_IMMEDIATE.sub("", COMMENT.sub("", updated))
        if match := stale.search(code):
            raise ValueError(f"Old scalar address {match[0]} remains in {path.name}")
        if replacements or explicit_edits or path.name in float_edits:
            includes = '#include "swd_scalar_globals.h"\n'
            if '#include "swd_runtime.h"' not in updated:
                includes += '#include "swd_runtime.h"\n'
            updated = updated.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + includes, 1)
        if updated != source:
            write_changed(path, updated.encode("utf-8"))

    if pending_value_edits:
        raise ValueError(f"Missing explicit value accesses: {sorted(map(hex, pending_value_edits))}")
    for path in (*HERE.glob("swd_*.cpp"), *HERE.glob("swd_*.h")):
        if match := stale.search(COMMENT.sub("", path.read_text(encoding="utf-8"))):
            raise ValueError(f"Old scalar address {match[0]} remains in {path.name}")
    banner = "// Generated by port_scalar_globals.py from the pinned release.\n"
    clip_fields = [f"    uint32_t {field};" for field in CLIP_RECT_FIELDS.values()]
    declarations += ["", "typedef struct {", *clip_fields, "} SwdClipRect;", "extern SwdClipRect swd_clip_rect;"]
    clip_values = [f"    .{field} = {clip_rect[field]}," for field in CLIP_RECT_FIELDS.values()]
    definitions += ["", "SwdClipRect swd_clip_rect = {", *clip_values, "};"]
    header = banner + "#pragma once\n\n#include <stdint.h>\n\n" + "\n".join(declarations) + "\n"
    source = banner + '#include "swd_scalar_globals.h"\n\n' + "\n".join(definitions) + "\n"
    write_changed(lifted / "swd_scalar_globals.h", header.encode("utf-8"))
    write_changed(lifted / "swd_scalar_globals.c", source.encode("utf-8"))
    values = sum(len(items) for file in accesses.values() for items in file.values())
    values += sum(len(file) for file in float_edits.values())
    values += len(EXPLICIT_VALUE_EDITS)
    print(f"{len(objects)} native globals, {values} direct value accesses")
    return regions
