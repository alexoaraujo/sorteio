# AUD-255 — Expansão da tabela nominal: qryBINGO, basCONST, basSORTEIO e Rotinas

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Tamanho:** 909.312 bytes  
**SHA-256:** `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`

## 1. Objetivo

Dar continuidade à leitura dos registros adjacentes à região `00417F24`, identificando os descriptors que aparecem em registros próprios e os segmentos correspondentes no pool de nomes ANSI.

A análise não assume que todos os registros adjacentes tenham o mesmo formato. Para os quatro casos abaixo, a associação foi feita por referência direta do registro ao descriptor, pelo campo +0x18 do descriptor apontando para o registro e pela leitura do segmento nominal apontado no registro.

## 2. Novas associações nominais

| Nome no pool ANSI | Registro | Descriptor | Sub-bloco (+0x18) |
|---|---:|---:|---:|
| `qryBINGO` | `00417F84` | `0040CD48` | `00417F84` |
| `basCONST` | `00417FB4` | `0040CD80` | `00417FB4` |
| `basSORTEIO` | `00417FE4` | `0040CD10` | `00417FE4` |
| `Rotinas` | `00418014` | `0040CCA0` | `00418014` |

### 2.1 qryBINGO — 0040CD48

Descriptor:
- +0x00 `000B0001`;
- +0x04 `00417D20`;
- +0x18 `00417F84`;
- +0x1C `004DC12C`;
- +0x24 `07C9DF78`.

Registro em `00417F84`:
- +0x00 `0040CD48`;
- +0x08 `0041C278`;
- +0x0C `0041F2A4`;
- +0x10 `004DC134`;
- +0x14 `004DC1BC`;
- +0x18 `00418350`;
- +0x1C `00000021`;
- +0x28 `00000004`.

O pool em `00418350` inicia com o nome ANSI `qryBINGO`.

### 2.2 basCONST — 0040CD80

Descriptor:
- +0x00 `000C0001`;
- +0x04 `00417D20`;
- +0x18 `00417FB4`;
- +0x1C `004DC070`;
- +0x24 `05188420`.

Registro em `00417FB4`:
- +0x00 `0040CD80`;
- +0x08 `0041891C`;
- +0x10 `004DC078`;
- +0x18 `0041835C`;
- +0x1C `00000001`.

O pool em `0041835C` inicia com o nome ANSI `basCONST`.

### 2.3 basSORTEIO — 0040CD10

Descriptor:
- +0x00 `000D0001`;
- +0x04 `00417D20`;
- +0x18 `00417FE4`;
- +0x1C `004DC274`;
- +0x24 `00200EE0`.

Registro em `00417FE4`:
- +0x00 `0040CD10`;
- +0x08 `0041F368`;
- +0x10 `004DC27C`;
- +0x18 `00418368`;
- +0x1C `00000002`.

O pool em `00418368` inicia com o nome ANSI `basSORTEIO`.

### 2.4 Rotinas — 0040CCA0

Descriptor:
- +0x00 `000E0001`;
- +0x04 `00417D20`;
- +0x18 `00418014`;
- +0x1C `004DC11C`;
- +0x24 `002192F0`.

Registro em `00418014`:
- +0x00 `0040CCA0`;
- +0x08 `0041891C`;
- +0x10 `004DC124`;
- +0x18 `00418374`;
- +0x1C `0000002B`.

O pool em `00418374` inicia com o nome ANSI `Rotinas`.

## 3. Estrutura adjacente e limite da inferência

A região contém registros alinhados em endereços próximos, mas com campos que variam. A linha iniciada em `00417F54`, por exemplo, começa com `00411288`, e não com um dos descriptors acima. Seu campo +0x18 aponta para `00418340`, cujo texto inicia com `frmProgramacao`.

Não foi atribuída associação de descriptor a `frmProgramacao` nesta etapa: o primeiro DWORD `00411288` não foi decodificado como descriptor e a semelhança de formato com os registros vizinhos não basta para fazê-lo. O caso fica explicitamente pendente.

Os quatro casos desta auditoria têm referência direta de ida e volta entre descriptor e registro. Isso sustenta a associação nominal do descriptor ao segmento de nome, mas não prova por si só o papel funcional do módulo, a instância em runtime ou a ligação dos nomes de procedures aos endereços de handlers.

## 4. Atualização da matriz acumulada

Combinando as associações já documentadas:
- `frmConfigGeralRodada` → `0040CCD8`;
- `frmFundo` → `0040D350`;
- `basRotinasBingo` → `0040CC68`;
- `frmImgBola` → `0040CF40`;
- `basSenhaMes` → `0040CDB8`;
- `frmSenhaMes` → `0040D5F0`;
- `qryBINGO` → `0040CD48`;
- `basCONST` → `0040CD80`;
- `basSORTEIO` → `0040CD10`;
- `Rotinas` → `0040CCA0`.

Essas associações são de metadata nominal de módulo. Não equivalem à reconstrução da tabela de eventos nem à prova de ligação entre qualquer nome de procedure e um VA executável.

## 5. Próxima sequência prioritária

1. Investigar a linha `00417F54` / pool `00418340` sem assumir que `00411288` seja descriptor.
2. Avançar nos registros posteriores a `00418014`, respeitando cada ponteiro de nome, descriptor e sub-bloco.
3. Reconciliar os nomes de módulo restantes com os descriptors e pools sem inferir semântica a partir de contiguidade.
4. Depois da matriz nominal, retornar aos registros de procedures/eventos e testar as ligações com os VAs de handlers usando evidência de instrução e campos decodificados.

## 6. Segurança

Análise estática somente leitura do binário versionado e de identidade validada. Nenhuma execução de `Sorteio.exe`, operação de banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment, modificação do executável ou promoção para `main` foi realizada.
