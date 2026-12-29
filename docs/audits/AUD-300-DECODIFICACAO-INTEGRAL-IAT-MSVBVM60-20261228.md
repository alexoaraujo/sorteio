# AUD-300 — Decodificação integral da IAT de MSVBVM60.DLL

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Resultado principal

A região `00401000–004013B4`, anteriormente tratada como uma tabela opaca de slots, é a **Import Address Table (IAT)** do executável. A tabela de importação contém uma única DLL: `MSVBVM60.DLL`.

O cabeçalho PE informa:
- PE32, ImageBase `00400000`;
- Import Directory RVA `0xDABD4`, tamanho `0x28`;
- IAT RVA `0x1000`, tamanho `0x3B8`;
- OriginalFirstThunk RVA `0xDABFC`;
- FirstThunk RVA `0x1000`;
- Timestamp e ForwarderChain do descriptor: `0xFFFFFFFF` e `0xFFFFFFFF`.

O tamanho `0x3B8` corresponde a 238 DWORDs: 237 entradas importadas e um DWORD zero terminador em `004013B4`. A tabela de nomes (INT/OriginalFirstThunk) contém exatamente 237 entradas, pareadas por índice com as entradas da IAT.

## 2. Validação dos ponteiros

Foram decodificadas 237 entradas:
- 176 importações por nome;
- 61 importações por ordinal;
- menor endereço vinculado: `0x6600DE22`;
- maior endereço vinculado: `0x6610AEF3`.

Todos os endereços IAT estão dentro do intervalo de imagem de MSVBVM60 com base preferida `0x66000000` e tamanho de imagem `0x158000` (referência externa para a build 6.00.8268). Isso confirma que os valores `0x66xx` são ponteiros vinculados ao runtime, não offsets codificados ou endereços de código internos ao executável.

O slot `004012C8` contém `0x660247AD` e a tabela INT identifica o símbolo como `__vbaFreeStrList`. O mapeamento pelo INT é a evidência primária; o endereço absoluto vinculado é uma verificação adicional.

## 3. Slots relevantes já usados nas auditorias

| Slot IAT | Endereço vinculado | Símbolo |
|---|---:|---|
| 00401028 | 6610886E | `__vbaVarMove` |
| 00401040 | 6602530A | `__vbaStrVarMove` |
| 0040104C | 66100073 | `__vbaFreeVarList` |
| 00401084 | 66025324 | `__vbaStrCat` |
| 004010A8 | 66024ADE | `__vbaHresultCheckObj` |
| 00401268 | 660E5ACA | `__vbaStrVarVal` |
| 0040126C | 660EA219 | `__vbaVarCat` |
| 004012B8 | 660243F3 | `__vbaStrCopy` |
| 004012C8 | 660247AD | `__vbaFreeStrList` |
| 0040130C | 661006CA | `__vbaVarDup` |
| 00401358 | 6602465B | `__vbaStrMove` |
| 004013A8 | 660246FB | `__vbaFreeStr` |
| 004013AC | 66024FD4 | `__vbaFreeObj` |

## 4. Consequências para auditorias anteriores

### AUD-287

Os 237 DWORDs entre `00401000` e `004013B0` são as 237 entradas não nulas da IAT de `MSVBVM60.DLL`. A interpretação anterior como região compacta de slots com codificação não resolvida está revogada. O bloco estruturado iniciado em `004013B8` permanece separado da IAT; o DWORD zero terminador está em `004013B4`.

### AUD-291

As 123 ocorrências de CALL relativo para `004D89D0` que têm uma chamada indireta subsequente por `[004012C8]` são seguidas por `__vbaFreeStrList`. A chamada posterior é limpeza de lista de strings do runtime VB6, não uma chamada de negócio nem dispatch desconhecido. O papel exato de `modVBGuard.Proc_16_0` continua a exigir análise própria.

### AUD-293/AUD-294

Os slots compartilhados agora têm nomes:
- `00401040`: `__vbaStrVarMove`;
- `0040104C`: `__vbaFreeVarList`;
- `004012B8`: `__vbaStrCopy`;
- `004013A8`: `__vbaFreeStr`.

Os demais slots das tabelas de frequência também podem ser resolvidos diretamente pela tabela completa abaixo.

### AUD-299

A cadeia de fragmentos SQL-like em `frmConfigGeralRodada.cmdAtualizar` usa:
- `00401084 = __vbaStrCat` para concatenação de strings;
- `00401358 = __vbaStrMove` para movimentação de strings;
- `00401268 = __vbaStrVarVal` para conversão de Variant em string;
- `0040130C = __vbaVarDup` para duplicação de Variant;
- `0040126C = __vbaVarCat` para concatenação de Variant.

Isso confirma que o código constrói valores textuais/Variant com rotinas padrão do VB6. Não demonstra, por si só, que o UPDATE seja executado no banco.

### AUD-298

`004010A8` é `__vbaHresultCheckObj`. As duas chamadas observadas em `RotinasSQL.Proc_3_1` são verificações de HRESULT de chamadas a objetos, não uma API de criação de objetos identificada. O identificador de 16 bytes em `004188D4` continua sem nome de interface/CLSID.

## 5. Tabela integral da IAT

| Índice | Slot VA | Ponteiro vinculado | RVA em MSVBVM60 | Import |
|---:|---:|---:|---:|---|
| 0 | 0x401000 | 0x660D5904 | 0xD5904 | EVENT_SINK_GetIDsOfNames |
| 1 | 0x401004 | 0x6610AC00 | 0x10AC00 | __vbaVarTstGt |
| 2 | 0x401008 | 0x6610903E | 0x10903E | __vbaVarSub |
| 3 | 0x40100C | 0x660E4A9E | 0xE4A9E | __vbaStrI2 |
| 4 | 0x401010 | 0x660F8762 | 0xF8762 | #690 |
| 5 | 0x401014 | 0x66108B05 | 0x108B05 | __vbaVargParmRef |
| 6 | 0x401018 | 0x660FA36C | 0xFA36C | _CIcos |
| 7 | 0x40101C | 0x660F5B00 | 0xF5B00 | _adj_fptan |
| 8 | 0x401020 | 0x660DF7AE | 0xDF7AE | __vbaHresultCheck |
| 9 | 0x401024 | 0x660E4ACE | 0xE4ACE | __vbaStrI4 |
| 10 | 0x401028 | 0x6610886E | 0x10886E | __vbaVarMove |
| 11 | 0x40102C | 0x66108AE1 | 0x108AE1 | __vbaVarVargNofree |
| 12 | 0x401030 | 0x660D62B5 | 0xD62B5 | __vbaAryMove |
| 13 | 0x401034 | 0x6610009E | 0x10009E | __vbaFreeVar |
| 14 | 0x401038 | 0x6602D870 | 0x2D870 | __vbaLineInputStr |
| 15 | 0x40103C | 0x660248CB | 0x248CB | __vbaLenBstr |
| 16 | 0x401040 | 0x6602530A | 0x2530A | __vbaStrVarMove |
| 17 | 0x401044 | 0x6610A15C | 0x10A15C | __vbaLateIdCall |
| 18 | 0x401048 | 0x6602DAA2 | 0x2DAA2 | __vbaEnd |
| 19 | 0x40104C | 0x66100073 | 0x100073 | __vbaFreeVarList |
| 20 | 0x401050 | 0x660F53C1 | 0xF53C1 | _adj_fdiv_m64 |
| 21 | 0x401054 | 0x660D5922 | 0xD5922 | EVENT_SINK_Invoke |
| 22 | 0x401058 | 0x660265C6 | 0x265C6 | __vbaFreeObjList |
| 23 | 0x40105C | 0x660EA5DF | 0xEA5DF | #516 |
| 24 | 0x401060 | 0x660EAA91 | 0xEAA91 | #517 |
| 25 | 0x401064 | 0x660E5BE8 | 0xE5BE8 | __vbaStrErrVarCopy |
| 26 | 0x401068 | 0x660F5A48 | 0xF5A48 | _adj_fprem1 |
| 27 | 0x40106C | 0x660E0757 | 0xE0757 | __vbaRecAnsiToUni |
| 28 | 0x401070 | 0x660EAAC8 | 0xEAAC8 | #518 |
| 29 | 0x401074 | 0x66024677 | 0x24677 | #519 |
| 30 | 0x401078 | 0x6610AE89 | 0x10AE89 | __vbaVarTextCmpGt |
| 31 | 0x40107C | 0x660E8473 | 0xE8473 | __vbaResume |
| 32 | 0x401080 | 0x66100104 | 0x100104 | __vbaVarCmpNe |
| 33 | 0x401084 | 0x66025324 | 0x25324 | __vbaStrCat |
| 34 | 0x401088 | 0x6610AC4B | 0x10AC4B | __vbaVarTextTstEq |
| 35 | 0x40108C | 0x660DB161 | 0xDB161 | #553 |
| 36 | 0x401090 | 0x660ECB24 | 0xECB24 | __vbaCyInt |
| 37 | 0x401094 | 0x660F749B | 0xF749B | #660 |
| 38 | 0x401098 | 0x660E06C4 | 0xE06C4 | __vbaRecDestruct |
| 39 | 0x40109C | 0x660D63AB | 0xD63AB | __vbaSetSystemError |
| 40 | 0x4010A0 | 0x660DBBEA | 0xDBBEA | #661 |
| 41 | 0x4010A4 | 0x660DBE25 | 0xDBE25 | #662 |
| 42 | 0x4010A8 | 0x66024ADE | 0x24ADE | __vbaHresultCheckObj |
| 43 | 0x4010AC | 0x660E1771 | 0xE1771 | #557 |
| 44 | 0x4010B0 | 0x66108B94 | 0x108B94 | __vbaVargVarCopy |
| 45 | 0x4010B4 | 0x660EA312 | 0xEA312 | __vbaLenVar |
| 46 | 0x4010B8 | 0x660F5375 | 0xF5375 | _adj_fdiv_m32 |
| 47 | 0x4010BC | 0x660D5B70 | 0xD5B70 | Zombie_GetTypeInfo |
| 48 | 0x4010C0 | 0x6610AD16 | 0x10AD16 | __vbaVarCmpGe |
| 49 | 0x4010C4 | 0x660E10CB | 0xE10CB | __vbaAryDestruct |
| 50 | 0x4010C8 | 0x660E86D4 | 0xE86D4 | __vbaCyErrVar |
| 51 | 0x4010CC | 0x66100224 | 0x100224 | __vbaLateMemSt |
| 52 | 0x4010D0 | 0x660E1351 | 0xE1351 | __vbaVarIndexLoadRefLock |
| 53 | 0x4010D4 | 0x66029044 | 0x29044 | #592 |
| 54 | 0x4010D8 | 0x660E1BC5 | 0xE1BC5 | #593 |
| 55 | 0x4010DC | 0x66107FC9 | 0x107FC9 | __vbaForEachCollObj |
| 56 | 0x4010E0 | 0x660265A4 | 0x265A4 | __vbaExitProc |
| 57 | 0x4010E4 | 0x660F6ED7 | 0xF6ED7 | #300 |
| 58 | 0x4010E8 | 0x660E1BFA | 0xE1BFA | #594 |
| 59 | 0x4010EC | 0x660F6EEA | 0xF6EEA | #301 |
| 60 | 0x4010F0 | 0x660ECB95 | 0xECB95 | __vbaCyAdd |
| 61 | 0x4010F4 | 0x660E1FF2 | 0xE1FF2 | #595 |
| 62 | 0x4010F8 | 0x66024429 | 0x24429 | __vbaOnError |
| 63 | 0x4010FC | 0x660241E0 | 0x241E0 | __vbaObjSet |
| 64 | 0x401100 | 0x660F6EFB | 0xF6EFB | #302 |
| 65 | 0x401104 | 0x660F540D | 0xF540D | _adj_fdiv_m16i |
| 66 | 0x401108 | 0x66024495 | 0x24495 | __vbaObjSetAddref |
| 67 | 0x40110C | 0x660F550D | 0xF550D | _adj_fdivr_m16i |
| 68 | 0x401110 | 0x66027DDC | 0x27DDC | #598 |
| 69 | 0x401114 | 0x660E1308 | 0xE1308 | __vbaVarIndexLoad |
| 70 | 0x401118 | 0x660F7010 | 0xF7010 | #306 |
| 71 | 0x40111C | 0x660EAB29 | 0xEAB29 | #520 |
| 72 | 0x401120 | 0x660285FF | 0x285FF | __vbaBoolVar |
| 73 | 0x401124 | 0x660F7021 | 0xF7021 | #307 |
| 74 | 0x401128 | 0x660F7030 | 0xF7030 | #308 |
| 75 | 0x40112C | 0x660ECB83 | 0xECB83 | __vbaFPFix |
| 76 | 0x401130 | 0x660EC9D3 | 0xEC9D3 | __vbaStrTextCmp |
| 77 | 0x401134 | 0x660EACF9 | 0xEACF9 | #522 |
| 78 | 0x401138 | 0x6610AC32 | 0x10AC32 | __vbaVarTstLt |
| 79 | 0x40113C | 0x66100157 | 0x100157 | __vbaBoolVarNull |
| 80 | 0x401140 | 0x66108DEF | 0x108DEF | __vbaFpR8 |
| 81 | 0x401144 | 0x660E12E4 | 0xE12E4 | __vbaRefVarAry |
| 82 | 0x401148 | 0x660FA4D4 | 0xFA4D4 | _CIsin |
| 83 | 0x40114C | 0x660247DC | 0x247DC | #631 |
| 84 | 0x401150 | 0x660EAF0C | 0xEAF0C | #524 |
| 85 | 0x401154 | 0x660E0FCA | 0xE0FCA | __vbaErase |
| 86 | 0x401158 | 0x6610AD4B | 0x10AD4B | __vbaVarCmpGt |
| 87 | 0x40115C | 0x66108B84 | 0x108B84 | __vbaVargVarMove |
| 88 | 0x401160 | 0x66108021 | 0x108021 | __vbaNextEachCollObj |
| 89 | 0x401164 | 0x660EA557 | 0xEA557 | #632 |
| 90 | 0x401168 | 0x66108938 | 0x108938 | __vbaVarZero |
| 91 | 0x40116C | 0x660243AC | 0x243AC | __vbaChkstk |
| 92 | 0x401170 | 0x660EB249 | 0xEB249 | #526 |
| 93 | 0x401174 | 0x660262D2 | 0x262D2 | __vbaFileClose |
| 94 | 0x401178 | 0x660E86DB | 0xE86DB | __vbaCyVar |
| 95 | 0x40117C | 0x6601D357 | 0x1D357 | EVENT_SINK_AddRef |
| 96 | 0x401180 | 0x660EB3D8 | 0xEB3D8 | #527 |
| 97 | 0x401184 | 0x660EB3F8 | 0xEB3F8 | #528 |
| 98 | 0x401188 | 0x660E12DD | 0xE12DD | __vbaGenerateBoundsError |
| 99 | 0x40118C | 0x66024710 | 0x24710 | __vbaStrCmp |
| 100 | 0x401190 | 0x660E5B21 | 0xE5B21 | __vbaCyI2 |
| 101 | 0x401194 | 0x660E156E | 0xE156E | __vbaAryConstruct2 |
| 102 | 0x401198 | 0x6610ABCE | 0x10ABCE | __vbaVarTstEq |
| 103 | 0x40119C | 0x660E5BBC | 0xE5BBC | __vbaDateR8 |
| 104 | 0x4011A0 | 0x660E1874 | 0xE1874 | #560 |
| 105 | 0x4011A4 | 0x66029C8B | 0x29C8B | __vbaObjVar |
| 106 | 0x4011A8 | 0x660248DB | 0x248DB | __vbaI2I4 |
| 107 | 0x4011AC | 0x6601B258 | 0x1B258 | DllFunctionCall |
| 108 | 0x4011B0 | 0x660E19C5 | 0xE19C5 | #563 |
| 109 | 0x4011B4 | 0x6610AB2A | 0x10AB2A | __vbaVarOr |
| 110 | 0x4011B8 | 0x6610A368 | 0x10A368 | __vbaVarLateMemSt |
| 111 | 0x4011BC | 0x660E4791 | 0xE4791 | #564 |
| 112 | 0x4011C0 | 0x660ECBAA | 0xECBAA | __vbaCySub |
| 113 | 0x4011C4 | 0x660DF75B | 0xDF75B | __vbaCastObjVar |
| 114 | 0x4011C8 | 0x660E14E8 | 0xE14E8 | __vbaLbound |
| 115 | 0x4011CC | 0x660F5AFD | 0xF5AFD | _adj_fpatan |
| 116 | 0x4011D0 | 0x6610AEF3 | 0x10AEF3 | __vbaVarTextCmpLt |
| 117 | 0x4011D4 | 0x6610A10D | 0x10A10D | __vbaLateIdCallLd |
| 118 | 0x4011D8 | 0x660D5B78 | 0xD5B78 | Zombie_GetTypeInfoCount |
| 119 | 0x4011DC | 0x660E5B51 | 0xE5B51 | __vbaR8Cy |
| 120 | 0x4011E0 | 0x660E11D7 | 0xE11D7 | __vbaRedim |
| 121 | 0x4011E4 | 0x660E071D | 0xE071D | __vbaRecUniToAnsi |
| 122 | 0x4011E8 | 0x6602E277 | 0x2E277 | EVENT_SINK_Release |
| 123 | 0x4011EC | 0x6602450D | 0x2450D | __vbaNew |
| 124 | 0x4011F0 | 0x6610AC64 | 0x10AC64 | __vbaVarTextTstNe |
| 125 | 0x4011F4 | 0x660E5B5E | 0xE5B5E | __vbaUI1I2 |
| 126 | 0x4011F8 | 0x66107B73 | 0x107B73 | #601 |
| 127 | 0x4011FC | 0x660FA579 | 0xFA579 | _CIsqrt |
| 128 | 0x401200 | 0x66024468 | 0x24468 | __vbaObjIs |
| 129 | 0x401204 | 0x66100136 | 0x100136 | __vbaVarAnd |
| 130 | 0x401208 | 0x660D580D | 0xD580D | EVENT_SINK_QueryInterface |
| 131 | 0x40120C | 0x66107BA0 | 0x107BA0 | __vbaStr2Vec |
| 132 | 0x401210 | 0x6610ADEA | 0x10ADEA | __vbaVarTextCmpEq |
| 133 | 0x401214 | 0x66108E86 | 0x108E86 | __vbaFpCmpCy |
| 134 | 0x401218 | 0x66108EB4 | 0x108EB4 | __vbaVarMul |
| 135 | 0x40121C | 0x66024D58 | 0x24D58 | __vbaExceptHandler |
| 136 | 0x401220 | 0x660F8E4B | 0xF8E4B | #711 |
| 137 | 0x401224 | 0x66025F54 | 0x25F54 | __vbaPrintFile |
| 138 | 0x401228 | 0x660E15DE | 0xE15DE | #605 |
| 139 | 0x40122C | 0x660D5F8E | 0xD5F8E | __vbaStrToUnicode |
| 140 | 0x401230 | 0x660F9A34 | 0xF9A34 | #712 |
| 141 | 0x401234 | 0x660EB274 | 0xEB274 | #606 |
| 142 | 0x401238 | 0x660E5614 | 0xE5614 | __vbaDateStr |
| 143 | 0x40123C | 0x660F5790 | 0xF5790 | _adj_fprem |
| 144 | 0x401240 | 0x660F54C1 | 0xF54C1 | _adj_fdivr_m64 |
| 145 | 0x401244 | 0x660E5526 | 0xE5526 | __vbaI2Str |
| 146 | 0x401248 | 0x660EB39B | 0xEB39B | #607 |
| 147 | 0x40124C | 0x6610A18E | 0x10A18E | __vbaLateIdStAd |
| 148 | 0x401250 | 0x66108EDD | 0x108EDD | __vbaVarDiv |
| 149 | 0x401254 | 0x660E544F | 0xE544F | #608 |
| 150 | 0x401258 | 0x66028DD9 | 0x28DD9 | #716 |
| 151 | 0x40125C | 0x66108D67 | 0x108D67 | __vbaFPException |
| 152 | 0x401260 | 0x660EA8B5 | 0xEA8B5 | __vbaInStrVar |
| 153 | 0x401264 | 0x660E151A | 0xE151A | __vbaUbound |
| 154 | 0x401268 | 0x660E5ACA | 0xE5ACA | __vbaStrVarVal |
| 155 | 0x40126C | 0x660EA219 | 0xEA219 | __vbaVarCat |
| 156 | 0x401270 | 0x660E15D5 | 0xE15D5 | #534 |
| 157 | 0x401274 | 0x660244AC | 0x244AC | __vbaCheckType |
| 158 | 0x401278 | 0x660E5247 | 0xE5247 | __vbaDateVar |
| 159 | 0x40127C | 0x660E86BF | 0xE86BF | __vbaI2Var |
| 160 | 0x401280 | 0x660E53B7 | 0xE53B7 | #537 |
| 161 | 0x401284 | 0x660FA411 | 0xFA411 | _CIlog |
| 162 | 0x401288 | 0x660D8216 | 0xD8216 | __vbaErrorOverflow |
| 163 | 0x40128C | 0x6602577F | 0x2577F | __vbaFileOpen |
| 164 | 0x401290 | 0x66025696 | 0x25696 | #648 |
| 165 | 0x401294 | 0x660145B5 | 0x145B5 | __vbaInStr |
| 166 | 0x401298 | 0x660E55E3 | 0xE55E3 | __vbaR8Str |
| 167 | 0x40129C | 0x6601C28C | 0x1C28C | __vbaNew2 |
| 168 | 0x4012A0 | 0x6602D593 | 0x2D593 | #571 |
| 169 | 0x4012A4 | 0x660ECA9F | 0xECA9F | __vbaCyMulI2 |
| 170 | 0x4012A8 | 0x66108FF0 | 0x108FF0 | __vbaVarInt |
| 171 | 0x4012AC | 0x660F5441 | 0xF5441 | _adj_fdiv_m32i |
| 172 | 0x4012B0 | 0x660F5541 | 0xF5541 | _adj_fdivr_m32i |
| 173 | 0x4012B4 | 0x660E5789 | 0xE5789 | #573 |
| 174 | 0x4012B8 | 0x660243F3 | 0x243F3 | __vbaStrCopy |
| 175 | 0x4012BC | 0x660E5557 | 0xE5557 | __vbaI4Str |
| 176 | 0x4012C0 | 0x660E2967 | 0xE2967 | #681 |
| 177 | 0x4012C4 | 0x6610AB05 | 0x10AB05 | __vbaVarNot |
| 178 | 0x4012C8 | 0x660247AD | 0x247AD | __vbaFreeStrList |
| 179 | 0x4012CC | 0x6610AC96 | 0x10AC96 | __vbaVarTextTstGt |
| 180 | 0x4012D0 | 0x660F5475 | 0xF5475 | _adj_fdivr_m32 |
| 181 | 0x4012D4 | 0x660E86F7 | 0xE86F7 | __vbaR8Var |
| 182 | 0x4012D8 | 0x660F4EB0 | 0xF4EB0 | _adj_fdiv_r |
| 183 | 0x4012DC | 0x66025041 | 0x25041 | #685 |
| 184 | 0x4012E0 | 0x6600DE22 | 0xDE22 | #100 |
| 185 | 0x4012E4 | 0x660FFFFE | 0xFFFFE | __vbaVarTstNe |
| 186 | 0x4012E8 | 0x660E86CD | 0xE86CD | __vbaI4Var |
| 187 | 0x4012EC | 0x660F85AC | 0xF85AC | #689 |
| 188 | 0x4012F0 | 0x6610ACE1 | 0x10ACE1 | __vbaVarCmpEq |
| 189 | 0x4012F4 | 0x66108E03 | 0x108E03 | __vbaFpCy |
| 190 | 0x4012F8 | 0x660DB903 | 0xDB903 | #610 |
| 191 | 0x4012FC | 0x660E1599 | 0xE1599 | __vbaAryLock |
| 192 | 0x401300 | 0x661003A2 | 0x1003A2 | __vbaLateMemCall |
| 193 | 0x401304 | 0x66109015 | 0x109015 | __vbaVarAdd |
| 194 | 0x401308 | 0x6601B316 | 0x1B316 | __vbaStrToAnsi |
| 195 | 0x40130C | 0x661006CA | 0x1006CA | __vbaVarDup |
| 196 | 0x401310 | 0x66108789 | 0x108789 | __vbaFreeVarg |
| 197 | 0x401314 | 0x660E4E75 | 0xE4E75 | #613 |
| 198 | 0x401318 | 0x66108D38 | 0x108D38 | __vbaAryVarVarg |
| 199 | 0x40131C | 0x66108DAD | 0x108DAD | __vbaFpI2 |
| 200 | 0x401320 | 0x66108F2F | 0x108F2F | __vbaVarMod |
| 201 | 0x401324 | 0x66024750 | 0x24750 | #616 |
| 202 | 0x401328 | 0x66108DC4 | 0x108DC4 | __vbaFpI4 |
| 203 | 0x40132C | 0x6610A32D | 0x10A32D | __vbaVarLateMemCallLd |
| 204 | 0x401330 | 0x6610043C | 0x10043C | __vbaVarCopy |
| 205 | 0x401334 | 0x660E0791 | 0xE0791 | __vbaRecDestructAnsi |
| 206 | 0x401338 | 0x660DF629 | 0xDF629 | __vbaVarSetObjAddref |
| 207 | 0x40133C | 0x6610A235 | 0x10A235 | __vbaLateMemCallLd |
| 208 | 0x401340 | 0x660248EE | 0x248EE | #617 |
| 209 | 0x401344 | 0x660ECC5E | 0xECC5E | __vbaCyAbs |
| 210 | 0x401348 | 0x660ECC1E | 0xECC1E | __vbaR8IntI2 |
| 211 | 0x40134C | 0x660FA2A6 | 0xFA2A6 | _CIatan |
| 212 | 0x401350 | 0x660249DD | 0x249DD | #618 |
| 213 | 0x401354 | 0x660E86B8 | 0xE86B8 | __vbaI2ErrVar |
| 214 | 0x401358 | 0x6602465B | 0x2465B | __vbaStrMove |
| 215 | 0x40135C | 0x660FFFA1 | 0xFFFA1 | __vbaCastObj |
| 216 | 0x401360 | 0x66029065 | 0x29065 | __vbaStrVarCopy |
| 217 | 0x401364 | 0x660EA4C5 | 0xEA4C5 | #619 |
| 218 | 0x401368 | 0x66108E46 | 0x108E46 | __vbaI4Cy |
| 219 | 0x40136C | 0x660DB1E7 | 0xDB1E7 | #542 |
| 220 | 0x401370 | 0x66108F81 | 0x108F81 | __vbaVarNeg |
| 221 | 0x401374 | 0x660F73B8 | 0xF73B8 | #650 |
| 222 | 0x401378 | 0x660F1262 | 0xF1262 | _allmul |
| 223 | 0x40137C | 0x6610A12C | 0x10A12C | __vbaLateIdSt |
| 224 | 0x401380 | 0x660DB1A4 | 0xDB1A4 | #545 |
| 225 | 0x401384 | 0x6610AE1F | 0x10AE1F | __vbaVarTextCmpNe |
| 226 | 0x401388 | 0x660FA62A | 0xFA62A | _CItan |
| 227 | 0x40138C | 0x660DB363 | 0xDB363 | #546 |
| 228 | 0x401390 | 0x660DB320 | 0xDB320 | #547 |
| 229 | 0x401394 | 0x660ECC4C | 0xECC4C | __vbaFPInt |
| 230 | 0x401398 | 0x660E15BC | 0xE15BC | __vbaAryUnlock |
| 231 | 0x40139C | 0x660F00AD | 0xF00AD | _CIexp |
| 232 | 0x4013A0 | 0x660EB070 | 0xEB070 | __vbaMidStmtBstr |
| 233 | 0x4013A4 | 0x660E4BAA | 0xE4BAA | __vbaStrCy |
| 234 | 0x4013A8 | 0x660246FB | 0x246FB | __vbaFreeStr |
| 235 | 0x4013AC | 0x66024FD4 | 0x24FD4 | __vbaFreeObj |
| 236 | 0x4013B0 | 0x660DC7B1 | 0xDC7B1 | #581 |

## 6. Fontes externas para validação do runtime

- Sandsprite, *VB6 File Format Spec*: referência de símbolos de `MSVBVM60.DLL` v6.00.8268, ImageBase `0x66000000`, tamanho de imagem 1.409.024 bytes. https://sandsprite.com/vbdec/VB6_FileFormat_Spec.html
- Qiling issue #852: documenta que `MSVBVM60.DLL` usa endereços hard-coded baseados no ImageBase `0x66000000`. https://github.com/qilingframework/qiling/issues/852
- Arquivo histórico Winzheng: contém disassembly em `0x660247AD`, identificado como código de `MSVBVM60`. https://www.winzheng.com/archive/essay/a666

As fontes externas validam o endereço-base e a região do runtime; a associação dos nomes aos slots é obtida diretamente do INT/OriginalFirstThunk do executável.

## 7. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
