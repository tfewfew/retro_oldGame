"""Regression cases for offset tracing across generated C control flow."""
import unittest

from layout_ir import apply_instruction, instructions, trace
from port_execution import port_stack


def accesses(source):
    code, labels = instructions(enumerate(source.splitlines(), 1))
    result = []
    for head, (end, state) in trace(code, labels, {}).items():
        if state is None:
            continue
        for step in code[head:end]:
            def emit(kind, op, operands, _):
                if kind == "memory":
                    address = operands[4]
                    result.append((step.pc, op, address.text() if address is not None else None))

            state = apply_instruction(step, state, {}, emit)
    return result


class LayoutTraceTest(unittest.TestCase):
    def test_native_stack_operands_and_escaped_address(self):
        original = """
L_10: RC_BLOCK(0x10u);
  /*10*/ { uint32_t a_ = (r13 - 8u); uint32_t w_ = (r13 - 8u); ST32(a_, r0); r13 = w_; }
  /*12*/ ST32((r13 + 4u), r1);
  /*14*/ r4 = r13 + 4u;
  /*16*/ r1 = LD32(r4);
  /*18*/ r13 = r13 + 8u;
  /*1a*/ EXIT(r14);
"""
        ported = "".join(port_stack(line) for line in original.splitlines(keepends=True))
        self.assertIn("uint8_t *a_ = (sp - 8u)", ported)
        self.assertIn("ST32((sp + 4u), r1)", ported)
        self.assertIn("r4 = rc_memory_offset(s, sp) + 4u", ported)
        self.assertEqual(accesses(ported), [
            (0x10, "ST32", "sp + -0x8"),
            (0x12, "ST32", "sp + -0x4"),
            (0x16, "LD32", "sp + -0x4"),
        ])

    def test_stack_spill_writeback_and_dereference(self):
        self.assertEqual(accesses("""
L_10: RC_BLOCK(0x10u);
  /*10*/ { uint32_t a_ = r13 - 4u; uint32_t w_ = r13 - 4u; ST32(a_, r0); r13 = w_; }
  /*12*/ { uint32_t a_ = r13; uint32_t w_ = r13 + 4u; uint32_t v_ = LD32(a_); r13 = w_; r4 = v_; }
  /*14*/ r4 = LD32((r4 + 0x10u));
  /*16*/ r1 = LD16((r4 + 0x2u));
  /*18*/ EXIT(r14);
"""), [(0x10, "ST32", "sp + -0x4"), (0x12, "LD32", "sp + -0x4"),
        (0x14, "LD32", "arg0 + 0x10"), (0x16, "LD16", "load[arg0 + 0x10] + 0x2")])

    def test_native_load_and_store_address_operand(self):
        self.assertEqual(accesses("""
L_10: RC_BLOCK(0x10u);
  /*10*/ r1 = rc_ld32(r0 + 4u);
  /*14*/ rc_st32(r0 + 8u, r1);
  /*18*/ EXIT(r14);
"""), [(0x10, "rc_ld32", "arg0 + 0x4"), (0x14, "rc_st32", "arg0 + 0x8")])

    def test_branch_join_drops_conflicting_base(self):
        self.assertEqual(accesses("""
L_10: RC_BLOCK(0x10u);
  /*10*/ r4 = r0 + 0x10u;
  if (r2 == 0) goto L_18;
  /*14*/ r4 = r1 + 0x10u;
L_18: RC_BLOCK(0x18u);
  /*18*/ r0 = LD32((r4 + 0x4u));
  /*1c*/ EXIT(r14);
"""), [(0x18, "LD32", None)])


if __name__ == "__main__":
    unittest.main()
