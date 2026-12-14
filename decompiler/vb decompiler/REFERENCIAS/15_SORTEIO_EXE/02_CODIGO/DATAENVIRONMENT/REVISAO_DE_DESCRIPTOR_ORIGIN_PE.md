# Origem do descritor de host DE e correlação do registro no PE

Base a38ef371bb141f3fd26a487ce8f25c1383ab7a30. Runtime 794c35890febf980e4d86402a72bb58d83139110; PE 5019e05de395fb5f3878bb2cc6ec959b7fc03f49. Leitura estática, recorte 66008D68 confrontado com objdump i386 (endereços finais conferidos pelos bytes originais). Nenhum binário executado.

## Origem EBX
66007C00 chama 66008D68. ESI=[EBP+8], ECX=[EBP+0Ch]; [ESI+2Ch] é copiado a [ECX+94h]. WORD [ESI+46h] e [ESI+50h] alimentam loop anterior. 66008DA2 testa WORD [ESI+44h]; 66008DA7 carrega EBX=[ESI+4Ch]; 66008DAA JA 6601F8C0. Nesse loop EBX aponta para descritor de comprimento prefixado, GUIDs +4/+14h e tipo nos quatro bits baixos de +28h. 6601F918 lê contagem, ADD EBX,[EBX], incrementa índice. Endereço ESI concreto ainda não provado.

## Registro DE no PE
Dez registros consecutivos de 50h bytes a partir de 0040D8AC. 0040D8FC possui +00h=50h, +04h=EE42864D-B17A-4963-A5C4-2B75BD3A2894, +14h=GUID zero, +24h=1, +28h=6 (tipo 6), +2Ch=0, +30h=CLSID 3D5C6BF2-69A3-11D0-B393-00A0C9055D8E (DataEnvironment conforme MSDERUN), +40h=3C9Dh, +44h=0, +48h=004283ECh, +4Ch=9Ch. O ponteiro +48h aponta para vizinhança da terceira cópia GUID e do recurso envJogoBingo; semântica dos campos finais ainda pendente. Registro seguinte 0040D94C. Layout e dois GUIDs identificam estruturalmente o registro do designer, mas ligação ESI+4Ch à tabela em runtime não demonstrada. Tipo 6 precisa ser seguido em 6606DAF0; slots públicos +6F8/+6FC não confirmados.

## Handler
660D64B3 reserva 928h bytes de stack, salva EBX/ESI/EDI. Lê [EBP+0Ch], testa bit zero do primeiro byte; se ZERO, segue caminho de retorno E_NOTIMPL (80004001) e RET 28h; se SETADO, salta para restante do corpo. ABI completa e demais caminhos pendentes. Não confundir dispatcher de eventos com comando.

## Estado
11/11 assinaturas, 9/9 checks. 23 DSX pendentes, 2 slots candidatos, 1470 avaliações previstas, zero executadas. Nenhum novo corpo ou site DSX promovido. Próximo: origem ESI, tipo 6, campos +48/+4Ch, QI delegado e handler.
