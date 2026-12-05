"""Make debug message call sites pass native printf arguments."""

import re


POPUP_ENTRY = 0x31020
# Signatures checked against the image literals and both StringDB locales.
# The caller supplies each word in r2, r3 or the outgoing stack arguments.
SIGNATURES = {
    "": (0x6a716, 0xba37c, 0xba512, 0xbcc68, 0xbe18e, 0xc1dcc, 0xc20c2,
         0xc220c, 0xc2f2c, 0xcceae, 0xcd462, 0xcd472, 0xce8d0),
    "d": (0x7c080, 0x987a4, 0xa2c94, 0xa3530, 0xb646a, 0xb660c, 0xb9948,
          0xbacac, 0xbb5a6, 0xbe08c, 0xbe78a, 0xc1df0, 0xc1e2c, 0xc1ef0,
          0xc1f1e, 0xc1f4e, 0xc20a2, 0xc20e0, 0xc2be2, 0xc2cbe, 0xcb28a,
          0xcbb04, 0xce320, 0xce846, 0xce8b6, 0xce94a),
    "dd": (0x98410, 0xb128e, 0xc1456, 0xc2128),
    "ddd": (0x49d20, 0x9f980, 0x9fa26, 0x9face, 0xa077c, 0xa079e, 0xa5318,
            0xa537a, 0xa53ca, 0xb26ba, 0xc6c60, 0xc6fd6, 0xc7170, 0xcb620,
            0xcb63e, 0xcd094, 0xcd166),
    "dddd": (0x53ea2, 0x5474a, 0x54aa2, 0x54b32, 0x97f52, 0x98260, 0x98322,
             0x9837e, 0x98456, 0x985d4, 0x98cba, 0xbbfda, 0xbc24c, 0xbc28e,
             0xbd312, 0xbdb94, 0xbfa1e, 0xc1d76, 0xc1e66, 0xc1e90, 0xc1ec0,
             0xc21ec, 0xc296a, 0xc2b20, 0xc2b8e, 0xc2c1e, 0xc2c80, 0xc3074,
             0xc309a, 0xc4ff8, 0xc5158, 0xc5226, 0xc6e3e, 0xc9c56, 0xc9d8e,
             0xca290, 0xcce92, 0xccece, 0xcceee, 0xcd540, 0xcd9de),
    "ddddd": (0xbcaae,),
    "ds": (0xc303a,),
    "dxdx": (0xbf86c,),
    "s": (0xc1f96,),
    "sd": (0x84210, 0x86fe0, 0x8b17e, 0x91528),
}
POPUP_CALLS = {pc: signature for signature, sites in SIGNATURES.items() for pc in sites}
CALL = re.compile(
    r"^  /\*([0-9a-f]+)\*/ (?:r14 = B \+ (0x[0-9a-f]+)u; "
    r"CALL\(swd_f_00031020, B \+ 0x31021u, B \+ \2u\);|EXIT\(\(B \+ 0x31021u\)\);)$",
    re.M,
)


def port_popup_source(source, resumes, remaining):
    def replace(match):
        pc = int(match[1], 16)
        remaining.remove(pc)
        signature = POPUP_CALLS[pc]
        arguments = ["r1", f'"{signature}"']
        for value, kind in zip(("r2", "r3", "LD32(r13)", "LD32(r13 + 4u)", "LD32(r13 + 8u)"), signature):
            if kind == "s":
                arguments.append(f"swd_format_string({value})")
            else:
                cast = "int" if kind == "d" else "unsigned"
                arguments.append(f"({cast}){value}")
        body = f"swd_log_popup({', '.join(arguments)}); r0 = 0;"
        if match[2]:
            resumes.add(int(match[2], 16))
            body = f"r14 = B + {match[2]}u; {body}"
        else:
            body += " EXIT(r14);"
        return f"  /*{pc:x}*/ {{ {body} }}"

    return CALL.sub(replace, source)
