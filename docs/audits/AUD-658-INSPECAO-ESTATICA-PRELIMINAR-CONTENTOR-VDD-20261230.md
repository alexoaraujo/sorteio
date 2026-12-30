# AUD-658 — Inspeção estática preliminar do contêiner VDD (2026-12-30)

## Fonte e integridade

- Arquivo: `Sorteio/decompile/Sorteio.vdd`
- Blob SHA: `106a6ccb43e27048530cf7dbfcd9096cf6715b0e`
- Tamanho decodificado: 1.382.096 bytes
- Cabeçalho hexadecimal (128 bytes iniciais):
  `56 44 44 08 03 0b 00 40 56 66 4f 1b 27 19 3e 3d 3c 63 00 00 00 00 a0 0e e6 40 32 06 48 45 33 0d 3b 09 08 00 00 4c 00 0a 05 0d 05 20 05 fc 88 1c 8c 18 a0 2c a4 2c a8 2c b4 14 b8 14 c0 0c c4 1c c8 1c cc 1c d0 24 d4 24 d8 24 dc 2c e0 24 e4 28 e8 28 ec 20 f4 15 04 21 08 1d ff f0 64 40 74 50 74 60 74 70 84 80 a4 90 84 c0 84 d0 74 e0 74 f0 65 00 85 20 75 30 65 40 75 50 95 60 85 70 a5 80`
- Assinatura inicial ASCII: `VDD`.
- Método: decodificação base64 da resposta GitHub e varredura de sequências ASCII imprimíveis de comprimento mínimo 5. Não houve execução do arquivo nem parser específico do formato.

## Strings identificadas e offsets

| Offset decimal | String observada |
|---:|---|
| 10.431 | `ngonet\Loto\Sorteio\Sorteio\Sorteio.exe` |
| 16.125 | `frmConfigGeralRodada` |
| 22.352 | `Vl_Cartela` |
| 23.617 | `Vl_Linha` |
| 24.353 | `qryCadConfigGeralRodada` |
| 279.812 | `Qt_BolaMaxima` |
| 301.980 | `cmdOK_UnknownEv...` |
| 303.796 | `004188E8: cmdOK_Click` |
| 327.230 | `txtVl_Linha_Unknown...` |
| 329.036 | `0041A01C: txtVl_Linha_KeyPress` |
| 332.694 | `183F8: frmConfigGeralRodada` |
| 344.406 | `frmConfigGeralRodada` |
| 599.326 | `00418510: frmProgramacao` |
| 603.534 | `D6A8: grd_HeadClick` |
| 611.596 | `Private Sub cmdAtualizar_UnknownEve...` |
| 801.909 | `0041857C: frmSorteioRandomico` |
| 938.249 | `004205A8: cmdConfRodada_Click` |
| 1.007.239 | `00420DA4: tmrSorteio_Timer` |
| 1.065.657 | `cmdProgramaDia_UnknownE...` |
| 1.080.078 | `tmrRelogio_Timer...` |
| 1.115.950 | `cmdVerVenda_UnknownEvent_9` |
| 1.121.072 | `Private Sub cmdDt_UnknownEvent_...` |
| 1.125.650 | `cmdPlay_UnknownEvent_9` |
| 1.134.973 | `Private Sub cmdConfRodada_UnknownEvent...` |
| 1.148.153 | `Public Sub AtuInfoRodada()` |

As strings são trechos ASCII encontrados no interior do contêiner. As strings truncadas na tabela foram limitadas pelo padrão de varredura ou pelo tamanho do trecho recuperado; não devem ser tratadas como nomes completos sem consultar bytes adjacentes.

## Inventário lexical preliminar

A varredura encontrou nomes/fragmentos associados aos formulários `frmConfigGeralRodada`, `frmProgramacao` e `frmSorteioRandomico`, além de controles/eventos:
- comandos: `cmdCancelar`, `cmdChecaInconsistencia`, `cmdConfRodada`, `cmdPause`, `cmdPlay`, `cmdProgramaDia`, `cmdVerVenda`, `cmdOK`, `cmdAtualizar`;
- campos/labels: `txtQt_BolaMaxima`, `txtVl_Bingo`, `txtVl_Linha`;
- timers: `tmrRelogio`, `tmrSorteio`;
- outros: `cboProgramacao`, `grd`, `qryCadConfigGeralRodada`.

A varredura é conservadora e não é inventário completo de controles. Nomes aparecem em contextos de listagem decompilada e não provam por si só a estrutura de designer, tipo de controle, propriedades, ordem de criação ou ligação de evento.

## Conclusões delimitadas

- **Alta:** o VDD contém assinatura textual inicial `VDD` e blocos ASCII com nomes de formulários, controles, eventos e procedimentos.
- **Alta:** há conteúdo textual que se sobrepõe lexicalmente à listagem `Sorteio.bas`, incluindo handlers e timers.
- **Média:** o contêiner parece armazenar dados mistos (bytes não textuais e blocos textuais); o formato e a semântica dos campos binários ainda não foram decodificados.
- **Não demonstrado:** versão/formato interno a partir dos bytes `08 03 0B 00`, limites de registros, offsets relativos, descritores de controles, propriedades, GUIDs, referências COM ou estrutura completa de designer.
- **Não demonstrado:** que o VDD substitua os arquivos FRM/FRX originais ou permita reconstruí-los sem perdas.

## Próxima etapa segura

1. Preservar o blob original e usar leitura binária somente.
2. Construir um scanner de strings com offsets e comprimentos, incluindo UTF-16LE, sem tentar desserializar registros desconhecidos.
3. Comparar ocorrências e trechos do VDD com `Sorteio.bas` e os inventários AUD-643/AUD-645.
4. Decodificar estruturas somente quando houver especificação independente do formato ou registros de referência conhecidos.
5. Não gerar FRM/FRX/VBP nem declarar controles/eventos completos com base em strings isoladas.

## Segurança

Nenhum executável, IDE, DLL, OCX, ActiveX ou typelibrary foi carregado; nenhuma chave Registry alterada; nenhum SQL/conexão/banco executado; nenhuma alteração de código-fonte; nenhum build ou teste dinâmico alegado.
