#include "frame_4d0750_dispatch.h"

/*
 * Evidência: disassembly dirigido do PE original, image base 0x00400000.
 * 0x004D1845: CMP dword ptr [EBP-0x19C], 3
 * 0x004D184C: JZ  0x004D1872
 * 0x004D184E: CMP dword ptr [EBP-0x19C], 4
 * 0x004D1855: JZ  0x004D19D6
 * 0x004D185B: CMP dword ptr [EBP-0x19C], 5
 * 0x004D1862: JZ  0x004D19E7
 * 0x004D1868: JMP 0x004D19F6
 *
 * O parâmetro é int32_t porque o operando observado é um DWORD.
 * A origem semântica do valor e o significado dos quatro destinos
 * continuam desconhecidos.
 */
frame_4d0750_branch
frame_4d0750_classify_control_value(int32_t value)
{
    if (value == 3) {
        return FRAME_4D0750_BRANCH_TARGET_004D1872;
    }
    if (value == 4) {
        return FRAME_4D0750_BRANCH_TARGET_004D19D6;
    }
    if (value == 5) {
        return FRAME_4D0750_BRANCH_TARGET_004D19E7;
    }
    return FRAME_4D0750_BRANCH_TARGET_004D19F6;
}
