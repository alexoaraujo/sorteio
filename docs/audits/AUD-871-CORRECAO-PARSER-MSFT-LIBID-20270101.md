# AUD-871 — Correção do parser MSFT TypeLib e recuperação de LIBIDs — 2027-01-01

## Objetivo e segurança
Corrigir uma rejeição indevida de TypeInfos válidos sem funções/variáveis e expor o LIBID da TypeLib MSFT. Validar o parser com fixtures sintéticas e OCXs/DLLs preservadas. Análise bytes-only: nenhum módulo foi carregado, registrado ou executado; nenhum VBP foi alterado; nenhum binário foi copiado para o repositório.

## 1. Defeito reproduzido
A análise de `RICHTX32.OCX` (TypeLib MSFT de 38.968 bytes) falhava no primeiro TypeInfo sem funções/variáveis, com erro `bloco de funções/variáveis: intervalo fora do arquivo (off=4560, size=4294967299)`. O TypeInfo tinha `nfunc=0` e `nvars=0`, mas o campo `mem` apontava para um valor sentinela cujo primeiro DWORD era `0xFFFFFFFF`. O parser dereferenciava esse campo mesmo quando não havia membros declarados.

## 2. Correção
Em `tools/vb6_typelib_inventory.py`, o parser só lê o bloco de funções/variáveis quando `nfunc` ou `nvars` é diferente de zero. Para TypeInfos sem membros, ele mantém listas vazias e não dereferencia o ponteiro sentinela.

A mesma função agora retorna `library_guid`, extraído da primeira entrada da tabela GUID do recurso MSFT. O fixture sintético separa explicitamente LIBID `49CBFCC0-1337-11D2-9BBF-00A024695830` do IID do TypeInfo `49CBFCC1-1337-11D2-9BBF-00A024695830`, evitando confundir biblioteca, interface e coclass.

## 3. Testes
`python -B -m unittest tools.tests.test_vb6_typelib_inventory -v`:
- 15 testes executados.
- 15 aprovados.
- Inclui regressão para TypeInfo vazio com ponteiro sentinela e validação de LIBID separado do IID.

## 4. TypeLibs MSFT recuperadas
Todas as contagens abaixo foram comparadas com as quantidades declaradas por TypeInfo: zero divergências em cada binário.

| Binário | LIBID | TypeInfos | Funções | Variáveis |
|---|---|---:|---:|---:|
| `tinumb6.ocx` | `49CBFCC0-1337-11D2-9BBF-00A024695830` | 40 | 205 | 86 |
| `titime6.ocx` | `66A5AC41-25A9-11D2-9BBF-00A024695830` | 41 | 197 | 110 |
| `tidate6.ocx` | `A49CE0E0-C0F9-11D2-B0EA-00A024695830` | 50 | 262 | 139 |
| `arviewer.ocx` | `698E14D0-8B82-11D1-8B57-00A0C98CD92B` | 40 | 254 | 66 |
| `RICHTX32.OCX` | `3B7C8863-D78F-101B-B9B5-04021C009402` | 27 | 143 | 83 |
| `ActRpt.dll` | `82282823-C017-11D0-A87C-00A0C90F29FC` | 122 | 931 | 241 |

`gtmask32.ocx` permanece fora desta tabela: sua TypeLib é SLTG, 18.868 bytes. Não foi executada decodificação SLTG nesta estação, pois `winedump` não está instalado.

## 5. Reconciliação com VBP Gerencial

### RichText
A entrada VBP `Object={3B7C8863-D78F-101B-B9B5-04021C009402}#1.2` coincide com o LIBID extraído. A TypeLib distingue:
- coclass `RichTextBox`: CLSID `3B7C8860-D78F-101B-B9B5-04021C009402`;
- interface `IRichText11`: IID `3B7C8861-D78F-101B-B9B5-04021C009402`;
- eventos `DRichTextEvents`: IID `3B7C8862-D78F-101B-B9B5-04021C009402`;
- interface `IRichText`: IID `E9A5593C-CAB0-11D1-8C0B-0000F8754DA1`.

A coincidência LIBID/VBP resolve a identidade da TypeLib; não significa que o LIBID seja o CLSID da coclass.

### ActiveReports Viewer
`arviewer.ocx` contém LIBID `698E14D0-8B82-11D1-8B57-00A0C98CD92B`, interface `IARViewer` IID `00C7C2A1-8B82-11D1-8B57-00A0C98CD92B` e coclass `ARViewer` CLSID `00C7C2A0-8B82-11D1-8B57-00A0C98CD92B`. A entrada VBP estava com GUID nulo; o LIBID está recuperado estaticamente. A versão TypeLib permanece não confirmada; o FileVersion `1,2,0,1057` não foi convertido em versão TypeLib.

### ActiveReports DLL
`ActRpt.dll` contém LIBID `82282823-C017-11D0-A87C-00A0C90F29FC`. A Reference do VBP estava com GUID nulo. A versão TypeLib permanece não confirmada; não inferir a partir do FileVersion.

### GTMask
`gtmask32.ocx` continua pendente: recurso TypeLib SLTG; VBP sem GUID/versão. Nenhum GUID foi inferido a partir de strings soltas.

## 6. Varredura de todos os binarios do repositorio

A varredura do workflow GitHub, reproduzida localmente nos 31 candidatos PE/OCX/DLL passou a encontrar 17 recursos MSFT em 16 containers, 15 binarios sem recurso TypeLib e dois recursos SLTG. Nenhum recurso MSFT permaneceu em `unsupported_msft_resources`. A segunda TypeLib de `MSVBVM60.DLL` foi agora decodificada: LIBID `000204EF-0000-0000-C000-000000000046`, 29 TypeInfos, 243 funcoes e 128 variaveis, sem divergencias de contagem.

A primeira TypeLib de `MSVBVM60.DLL` (LIBID `EA544A21-C82D-11D1-A3E4-00A0C90AEA82`) contem um TypeInfo inicial com contagens declaradas `65535/65535`, claramente implausiveis. O parser agora preserva esse TypeInfo com `parse_error` explicito, em vez de o tratar como uma estrutura normal. Os outros 95 TypeInfos dessa biblioteca permanecem parseados; nao se afirma recuperacao integral dessa TypeLib. O workflow valida explicitamente este estado: segundo recurso integral, primeiro recurso com um unico TypeInfo invalido, sem recursos MSFT ignorados.

## 7. Integridade e reprodutibilidade
Saidas locais, nao versionadas:
- `D:\VALIDACAO_TYPLIB_GERENCIAL_FINAL_20270101\typelib-inventory.json` - SHA-256 `9f38a690384abdb59fa45c4a7375c387293f5e4fba457a6bd8269d62b5eeb876`.
- `D:\VALIDACAO_TYPLIB_GERENCIAL_FINAL_20270101\typelib-members.csv` - SHA-256 `771968b609e9af7fa02f46fefaed7571fd659265a9ec2ea9f85ac27c2deeb4fa`.
- `D:\VALIDACAO_TYPLIB_REPO_SCAN_FINAL_20270101\typelib-inventory.json` - SHA-256 `159f46492c458a77915e27a0f24773406df5675da59dcdbff3be879ddd127126`.
- `D:\VALIDACAO_TYPLIB_REPO_SCAN_FINAL_20270101\typelib-members.csv` - SHA-256 `050c559df45ac59cdb64927be7d84d16ab054babc6999eb09edca190b0f1453c`.

Nenhum dos seis binarios Gerencial foi adicionado ao Git. Nenhuma alteracao foi feita em `Project.vbp`; a auditoria registra LIBIDs recuperados e mantem a revisao do VBP como etapa separada. `gtmask32` continua pendente.
