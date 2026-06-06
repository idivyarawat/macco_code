MINIMAL_IR = """; Minimal IR for pass pipeline validation
define i32 @main() {
entry:
  ret i32 0
}
"""


def minimal_ir_text() -> str:
    return MINIMAL_IR
