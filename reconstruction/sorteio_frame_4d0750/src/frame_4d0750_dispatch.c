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
 * DWORD é modelado como uint32_t. A origem semântica do valor e os efeitos
 * dos quatro destinos permanecem desconhecidos e não são simulados aqui.
 */
frame_4d0750_branch
frame_4d0750_classify_control_value(uint32_t value)
{
    if (value == UINT32_C(3)) {
        return FRAME_4D0750_BRANCH_TARGET_004D1872;
    }
    if (value == UINT32_C(4)) {
        return FRAME_4D0750_BRANCH_TARGET_004D19D6;
    }
    if (value == UINT32_C(5)) {
        return FRAME_4D0750_BRANCH_TARGET_004D19E7;
    }
    return FRAME_4D0750_BRANCH_TARGET_004D19F6;
}
