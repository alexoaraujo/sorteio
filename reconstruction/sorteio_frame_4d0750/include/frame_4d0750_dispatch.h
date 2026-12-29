#ifndef SORTEIO_FRAME_4D0750_DISPATCH_H
#define SORTEIO_FRAME_4D0750_DISPATCH_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

/*
 * Classificação do valor de controle observado no frame VA 0x004D0750.
 * Os nomes são rótulos neutros; não representam estados de negócio conhecidos.
 */
typedef enum frame_4d0750_branch {
    FRAME_4D0750_BRANCH_TARGET_004D1872 = 0,
    FRAME_4D0750_BRANCH_TARGET_004D19D6,
    FRAME_4D0750_BRANCH_TARGET_004D19E7,
    FRAME_4D0750_BRANCH_TARGET_004D19F6
} frame_4d0750_branch;

/*
 * Reproduz exclusivamente as comparações CMP/Jcc em 0x004D1845–0x004D1868.
 * Não modela os efeitos dos blocos de destino.
 */
frame_4d0750_branch frame_4d0750_classify_control_value(int32_t value);

#ifdef __cplusplus
}
#endif

#endif
