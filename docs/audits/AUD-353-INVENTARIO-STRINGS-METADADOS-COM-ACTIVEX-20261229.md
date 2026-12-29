# AUD-353 — Inventário de metadados COM/ActiveX embutidos e limites de identificação — 2026-12-29

## 1. Escopo e integridade

Inspeção estática de strings ASCII imprimíveis no binário `main:Sorteio/Sorteio.exe`, blob SHA `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`, sem executar o programa. A busca foi orientada a nomes de DLL/OCX, interfaces, bibliotecas de tipos, CLSID/IID e identificadores de controles. `main` não foi modificada.

## 2. Strings identificadas no arquivo

A varredura encontrou, entre outras, as seguintes strings imprimíveis (offsets de arquivo):

| Offset | String |
|---:|---|
| 0x238 | `MSVBVM60.DLL` |
| 0x13270 | `Sorteio` |
| 0x13470 | `C:\Arquivos de programas\Arquivos comuns\Designer\MSDERUN.DLL` |
| 0x13611 | `tidate6.ocx` |
| 0x13842 | `titime6.ocx` |
| 0x13B16 | `tinumb6.ocx` |
| 0x13E56 | `ssa3d30.ocx` |
| 0x14204 | `ctrlPainel.ocx` |
| 0x14593 | `ssdw3bo.ocx` |
| 0x1459F | `SSDataWidgets_B_OLEDB.SSOleDBCombo` |
| 0x15063 | `todg6.ocx` |
| 0x1506D | `TrueOleDBGrid60.TDBGrid` |
| 0x151D8 | `ctrlCartela15.ocx` |
| 0x182B4 | `DataEnvironmentTypeLib` |
| 0x18E84 | `SSDataWidgets_B_OLEDB` |
| 0x1C658 | `TrueOleDBGrid60` |
| 0x2BCB4 | `MAPI32.DLL` |
| 0xDBD34 | `EVENT_SINK_QueryInterface` |

Os offsets são posições brutas no arquivo, não endereços virtuais. Os nomes de componentes indicam dependências/identificadores embutidos no projeto VB6; a presença de uma string, por si só, não demonstra que o componente esteja carregado em toda execução nem fornece o contrato binário de um objeto específico do frame auditado.

## 3. Valor probatório

- `MSVBVM60.DLL` corrobora o runtime VB6 já identificado pela IAT.
- Os nomes `.ocx` e ProgIDs `SSDataWidgets_B_OLEDB.SSOleDBCombo` e `TrueOleDBGrid60.TDBGrid` são pistas concretas para dependências ActiveX/COM do executável.
- `DataEnvironmentTypeLib` é uma string de identificação relevante, mas não constitui, isoladamente, um registro typelib parseado nem associa IID/CLSID a slots vtable específicos.
- `EVENT_SINK_QueryInterface` indica infraestrutura relacionada a event sink/QueryInterface; não identifica a interface do receptor observado nos slots +40/+50/+54/+5C.
- A busca textual não produziu um mapeamento confiável IID → interface → método → offset de vtable para os objetos usados em `Proc_15_38_4D0750`.

## 4. Limitações e próximos passos

A varredura de strings ASCII não substitui a análise estruturada de recursos PE, tabelas de importação, typelib binária, metadados de projeto VB6 ou registro de interfaces. Não se atribuem CLSID/IID inventados e não se assume que os componentes de UI encontrados sejam os objetos retornados pelos slots examinados.

AUD-354 deve examinar a estrutura de recursos PE e os blocos de metadados VB6/COM, identificar GUIDs em formato binário e textual, e correlacioná-los com os nomes de controles/ProgIDs somente quando houver vínculo verificável. Em paralelo, manter o rastreamento dos temporários `[EBP-0xF8]`, `[EBP-0x100]`, `[EBP-0x110]`, `[EBP-0xCC]` e `[EBP-0xC0]` estritamente baseado em instruções de transferência explícitas.

## 5. Segurança

Nenhuma OCX foi registrada/carregada, nenhum componente COM instanciado, nenhuma chave de registry consultada ou alterada, e nenhum binário executado. A branch de auditoria permanece documental; `main` continua sendo a referência imutável.
