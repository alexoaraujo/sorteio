# AUD-354 — Recursos PE, VERSIONINFO e limites da identificação COM

**Data:** 2026-12-29  
**Repositório:** `alexoaraujo/sorteio`  
**Branch de auditoria:** `docs/aud-242-form-descriptor-20261228`  
**Referência do binário:** `main:Sorteio/Sorteio.exe`  
**SHA-1 do blob do binário (Git):** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Escopo:** inspeção estática de cabeçalhos PE, diretório de recursos e strings estruturadas; nenhuma execução do programa ou de componentes externos.

## 1. Resultado executivo

A árvore de recursos do executável contém somente três tipos numéricos: **3 (RT_CURSOR)**, **14 (RT_GROUP_ICON)** e **16 (RT_VERSION)**. Não há, na árvore examinada, recurso do tipo typelib (TYPELIB não é um tipo padrão de recurso PE) nem recurso REGISTRY. O recurso de versão identifica o produto como **Sorteio**, versão **2.04**, com CompanyName **Meta** e OriginalFilename **Sorteio.exe**.

A inspeção não estabeleceu nenhum vínculo GUID → CLSID/IID → coclass/interface → ProgID → slot de vtable. Portanto, os slots COM analisados em relatórios anteriores permanecem sem nome semântico. A ausência de um recurso de typelib na árvore PE não prova que nenhuma typelib externa seja usada; os nomes de OCX e ProgIDs já inventariados podem corresponder a dependências externas, mas não permitem inferir contratos ou índices de vtable.

## 2. Identidade e mapeamento PE conferidos

- Tamanho do arquivo: **909.312 bytes**.
- PE signature offset: `0xB8`.
- Optional Header: PE32 (`0x10B`).
- `.text`: RVA `0x1000`, VirtualSize `895816`, RawSize `897024`, PointerToRawData `0x1000`.
- `.data`: RVA `0xDC000`, VirtualSize `19812`, RawSize `4096`, PointerToRawData `0xDC000`.
- `.rsrc`: **RVA `0xE1000`**, VirtualSize `2244`, RawSize `4096`, PointerToRawData `0xDD000`.
- Diretório de recursos: RVA `0xE1000`, tamanho declarado `2244`, mapeado para offset bruto `0xDD000`.

**Correção de anotação anterior:** o RVA da seção `.rsrc` é `0xE1000`, não `0x168000`. O valor decimal 921600 corresponde a `0xE1000`; o mapeamento físico para `0xDD000` foi confirmado pelo cabeçalho da seção. Esta correção não altera os offsets de código ou as conclusões dos relatórios de fluxo anteriores.

## 3. Árvore de recursos

| Tipo | ID do recurso | Idioma | RVA dos dados | Offset bruto | Tamanho | Interpretação |
|---|---:|---:|---:|---:|---:|---|
| 3 | 30001 | 0 | `0xE16D4` | `0xDD5D4` | 304 | Cursor |
| 3 | 30002 | 0 | `0xE13EC` | `0xDD2EC` | 744 | Cursor |
| 3 | 30003 | 0 | `0xE12C4` | `0xDD1C4` | 296 | Cursor |
| 14 | 1 | 0 | `0xE1294` | `0xDD194` | 48 | Grupo de ícones |
| 16 | 1 | 1033 | `0xE10B0` | `0xDD0B0` | 516 | VERSIONINFO, inglês (EUA) |

A árvore foi percorrida a partir do Resource Directory, resolvendo entradas de diretório e entradas de dados por RVA. Os payloads de tipo 3 têm cabeçalhos compatíveis com imagens de cursor; o tipo 14 contém a estrutura de grupo de ícones. Nenhum deles fornece metadados de interface COM.

## 4. VERSIONINFO

O recurso `16/1/1033` contém `VS_VERSION_INFO`, `VarFileInfo`, `Translation` e `StringFileInfo/040904B0`. Strings identificadas:

| Campo | Valor |
|---|---|
| CompanyName | `Meta` |
| ProductName | `Sorteio` |
| FileVersion | `2.04` |
| ProductVersion | `2.04` |
| InternalName | `Sorteio` |
| OriginalFilename | `Sorteio.exe` |

Esses campos são metadados de versão do executável. **CompanyName = Meta** não identifica, por si só, o fornecedor de qualquer OCX listada nos relatórios anteriores, nem prova autoria ou propriedade de bibliotecas externas.

## 5. Busca por identificadores COM e interpretação

A inspeção textual direcionada procurou `CLSID`, `IID`, `TypeLib`, `TYPELIB`, `ProgID`, `DataEnvironmentTypeLib`, `EVENT_SINK`, `MSVBVM60` e `Sorteio`. Nesta busca, a única ocorrência ASCII isolada de `IID` foi localizada em `0x71C3C`; sem contexto estrutural ou referência cruzada, não é evidência suficiente de um IID.

A busca binária exploratória por padrões de 16 bytes em toda a imagem produz muitas coincidências em bytes de código e dados. Uma sequência de 16 bytes que possa ser formatada como GUID não é, isoladamente, um GUID COM: é necessário demonstrar contexto de estrutura, alinhamento/campo, referência e papel do identificador. Por esse motivo, candidatos provenientes de varredura cega não foram promovidos a GUIDs, CLSIDs ou IIDs no inventário.

As strings já observadas em AUD-353 — incluindo `tidate6.ocx`, `titime6.ocx`, `tinumb6.ocx`, `ssa3d30.ocx`, `ctrlPainel.ocx`, `ssdw3bo.ocx`, `todg6.ocx`, `ctrlCartela15.ocx`, `SSDataWidgets_B_OLEDB.SSOleDBCombo`, `TrueOleDBGrid60.TDBGrid` e `DataEnvironmentTypeLib` — continuam sendo nomes de módulos/servidores, ProgIDs ou identificadores textuais. Não foi demonstrado, nesta sequência, que esses textos apontem para descritores de typelib incorporados ao PE.

## 6. Consequências para a reconstrução COM

1. Não atribuir nomes de métodos aos slots `+0x40`, `+0x50`, `+0x54`, `+0x5C` ou `+0x328` apenas com base nos nomes das OCX ou em `EVENT_SINK_QueryInterface`.
2. Não interpretar `DataEnvironmentTypeLib` como typelib efetivamente analisada; é somente uma string.
3. Não converter a presença de um ProgID em prova de que a coclass correspondente é o receptor observado nos call sites.
4. A próxima evidência necessária é um contrato independente e verificável: typelib/IDL correspondente, registro/manifesto de interface obtido de fonte confiável ou documentação de interface que permita correlacionar IID, métodos e ordem de vtable. A coleta de tal evidência não deve envolver registro/execução de OCX neste projeto.
5. A inspeção de recursos não altera as conclusões de AUD-351/AUD-352 sobre os locais `[EBP-44]`, `[EBP-40]`, `[EBP-3C]` e os receptores/temporários COM.

## 7. Limites e segurança

- Análise estática do arquivo versionado em `main`; o executável não foi iniciado.
- Nenhuma OCX/ActiveX foi carregada ou registrada.
- Nenhuma chave de registry foi consultada ou modificada.
- Nenhuma conexão com banco, consulta SQL, DML, build, deploy, merge ou promoção de `main`.
- Não foram inferidos contratos COM a partir de slots sem IID/interface comprovados.
- Os resultados negativos são limitados à árvore de recursos e às buscas textuais descritas; não provam ausência de dependências COM externas ou de metadados codificados em outra estrutura.

## 8. Próxima sequência prioritária

Prosseguir com rastreamento estático dos produtores e consumidores de `[EBP-F8]`, `[EBP-100]`, `[EBP-110]`, `[EBP-CC]` e `[EBP-C0]` no frame `004D0750–004D1A90`, registrando instruções e arestas de controle antes de atribuir semântica. Manter os slots COM sem nome até obter contrato verificável.

---
**Conclusão:** a árvore PE examinada documenta recursos visuais e versão do produto, mas não fornece uma typelib nem um mapeamento COM utilizável. O limite probatório permanece explícito; não houve alteração do binário de referência ou do branch `main`.
